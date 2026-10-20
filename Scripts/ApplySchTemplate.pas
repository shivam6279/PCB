{ ApplySchTemplate.pas

  Applies a local .SchDot template to every schematic in every project that is
  currently open in the Projects panel.

  Usage:
    1. Open the projects you want to update (File » Open Project...).
    2. File » Run Script... » Browse to this file » pick ApplySchTemplate.
    3. Choose the .SchDot in the file dialog, confirm, wait.

  Per sheet it:
    - removes the old template graphics (the sheet's eTemplate containers),
    - copies the .SchDot's sheet size/border/zone settings,
    - copies the .SchDot's graphics into a new template container,
    - adds sheet parameters the template defines but the sheet lacks
      (existing parameter values are never changed),
    - points TemplateFileName at the local .SchDot, saves, and closes the
      sheet again if it wasn't open before.

  Sheets that are open with unsaved changes are skipped.
  Every sheet is written in place - commit to git first.
}

const
    DRY_RUN            = False;    // True = open and inspect only, write nothing
    ADD_MISSING_PARAMS = True;     // add template parameters missing from the sheet

var
    Log : TStringList;

{..............................................................................}
function PickTemplate(dummy : Boolean) : WideString;
var
    Dlg : TOpenDialog;
begin
    Result := '';
    Dlg := TOpenDialog.Create(nil);
    try
        Dlg.Title  := 'Choose schematic template';
        Dlg.Filter := 'Schematic templates (*.SchDot)|*.SchDot|All files (*.*)|*.*';
        if Dlg.Execute then
            Result := Dlg.FileName;
    finally
        Dlg.Free;
    end;
end;

{..............................................................................}
// Collects the full paths of all schematics in all open projects (no duplicates).
function CollectSheets(TemplatePath : WideString; Projects : TStringList) : TStringList;
var
    WS   : IWorkspace;
    Prj  : IProject;
    Doc  : IDocument;
    Path : WideString;
    i, j : Integer;
begin
    Result := TStringList.Create;
    WS := GetWorkspace;
    if WS = nil then exit;

    for i := 0 to WS.DM_ProjectCount - 1 do begin
        Prj := WS.DM_Projects(i);
        if Prj = WS.DM_FreeDocumentsProject then continue;
        Projects.Add(Prj.DM_ProjectFileName);

        for j := 0 to Prj.DM_LogicalDocumentCount - 1 do begin
            Doc := Prj.DM_LogicalDocuments(j);
            if UpperCase(Doc.DM_DocumentKind) <> 'SCH' then continue;
            Path := Doc.DM_FullPath;
            if SameText(Path, TemplatePath) then continue;
            if Result.IndexOf(Path) < 0 then
                Result.Add(Path);
        end;
    end;
end;

{..............................................................................}
// Opens (or finds) a schematic. WasOpen tells the caller whether to close it later.
function OpenSch(Path : WideString; var ServerDoc : IServerDocument; var WasOpen : Boolean) : ISch_Document;
begin
    Result := nil;
    ServerDoc := Client.GetDocumentByPath(Path);
    WasOpen := ServerDoc <> nil;
    if not WasOpen then
        ServerDoc := Client.OpenDocument('SCH', Path);
    if ServerDoc = nil then exit;

    Result := SchServer.GetSchDocumentByPath(Path);
    if Result = nil then begin
        // Some versions only register the document with SchServer once shown
        Client.ShowDocument(ServerDoc);
        Result := SchServer.GetSchDocumentByPath(Path);
    end;
end;

{..............................................................................}
// First-level objects of a document, split into parameters and everything else.
procedure SplitTemplateObjects(Src : ISch_Document; Graphics : TList; Params : TList);
var
    Iter : ISch_Iterator;
    Obj  : ISch_BasicContainer;
begin
    Iter := Src.SchIterator_Create;
    Iter.SetState_FilterAll;
    Iter.SetState_IterationDepth(eIterateFirstLevel);
    Obj := Iter.FirstSchObject;
    while Obj <> nil do begin
        if Obj.ObjectId = eParameter then
            Params.Add(Obj)
        else if Obj.ObjectId <> eTemplate then
            Graphics.Add(Obj);
        Obj := Iter.NextSchObject;
    end;
    Src.SchIterator_Destroy(Iter);
end;

{..............................................................................}
function FindFirstLevel(Sheet : ISch_Document; ObjId : Integer) : TList;
var
    Iter : ISch_Iterator;
    Obj  : ISch_BasicContainer;
begin
    Result := TList.Create;
    Iter := Sheet.SchIterator_Create;
    Iter.AddFilter_ObjectSet(MkSet(ObjId));
    Iter.SetState_IterationDepth(eIterateFirstLevel);
    Obj := Iter.FirstSchObject;
    while Obj <> nil do begin
        Result.Add(Obj);
        Obj := Iter.NextSchObject;
    end;
    Sheet.SchIterator_Destroy(Iter);
end;

{..............................................................................}
function SheetHasParameter(SheetParams : TList; Name : WideString) : Boolean;
var
    i : Integer;
begin
    Result := False;
    for i := 0 to SheetParams.Count - 1 do
        if SameText(SheetParams.Items(i).Name, Name) then begin
            Result := True;
            exit;
        end;
end;

{..............................................................................}
procedure CopySheetSettings(Src : ISch_Document; Dst : ISch_Document);
begin
    Dst.UseCustomSheet       := Src.UseCustomSheet;
    Dst.SheetStyle           := Src.SheetStyle;
    Dst.CustomX              := Src.CustomX;
    Dst.CustomY              := Src.CustomY;
    Dst.CustomXZones         := Src.CustomXZones;
    Dst.CustomYZones         := Src.CustomYZones;
    Dst.CustomMarginWidth    := Src.CustomMarginWidth;
    Dst.WorkspaceOrientation := Src.WorkspaceOrientation;
    Dst.BorderOn             := Src.BorderOn;
    Dst.TitleBlockOn         := Src.TitleBlockOn;
    Dst.ReferenceZonesOn     := Src.ReferenceZonesOn;
    Dst.DocumentBorderStyle  := Src.DocumentBorderStyle;
end;

{..............................................................................}
// Returns '' on success, otherwise a short reason.
function ApplyToSheet(Sheet : ISch_Document; TemplatePath : WideString;
                      Graphics : TList; Params : TList; Src : ISch_Document;
                      var Info : WideString) : WideString;
var
    OldTemplates : TList;
    SheetParams  : TList;
    Tmpl         : ISch_Template;
    NewObj       : ISch_BasicContainer;
    i, Added     : Integer;
begin
    Result := '';
    OldTemplates := FindFirstLevel(Sheet, eTemplate);
    SheetParams  := FindFirstLevel(Sheet, eParameter);
    Info := 'was ' + Sheet.TemplateFileName + ', ' + IntToStr(OldTemplates.Count) + ' old template(s)';

    if DRY_RUN then begin
        OldTemplates.Free;
        SheetParams.Free;
        exit;
    end;

    SchServer.ProcessControl.PreProcess(Sheet, '');

    for i := 0 to OldTemplates.Count - 1 do begin
        Tmpl := OldTemplates.Items(i);
        Tmpl.FreeAllContainedObjects;
        Sheet.RemoveSchObject(Tmpl);
        SchServer.DestroySchObject(Tmpl);
    end;

    CopySheetSettings(Src, Sheet);

    Tmpl := SchServer.SchObjectFactory(eTemplate, eCreate_GlobalCopy);
    Tmpl.FileName := TemplatePath;
    Sheet.AddSchObject(Tmpl);
    for i := 0 to Graphics.Count - 1 do begin
        NewObj := Graphics.Items(i).Replicate;
        Tmpl.AddSchObject(NewObj);
    end;

    Added := 0;
    if ADD_MISSING_PARAMS then
        for i := 0 to Params.Count - 1 do
            if not SheetHasParameter(SheetParams, Params.Items(i).Name) then begin
                NewObj := Params.Items(i).Replicate;
                Sheet.AddSchObject(NewObj);
                Inc(Added);
            end;
    if Added > 0 then
        Info := Info + ', added ' + IntToStr(Added) + ' parameter(s)';

    Sheet.TemplateFileName     := TemplatePath;
    Sheet.ShowTemplateGraphics := True;
    Sheet.UpdateDocumentProperties;

    SchServer.ProcessControl.PostProcess(Sheet, '');
    Sheet.GraphicallyInvalidate;

    OldTemplates.Free;
    SheetParams.Free;
end;

{..............................................................................}
procedure ApplySchTemplate;
var
    TemplatePath : WideString;
    LogPath      : WideString;
    Projects     : TStringList;
    Sheets       : TStringList;
    Graphics     : TList;
    Params       : TList;
    SrcServer    : IServerDocument;
    SrcWasOpen   : Boolean;
    Src          : ISch_Document;
    ServerDoc    : IServerDocument;
    WasOpen      : Boolean;
    Sheet        : ISch_Document;
    Path, Err    : WideString;
    Info         : WideString;
    i, NOk, NSkip, NFail : Integer;
begin
    if SchServer = nil then begin
        ShowMessage('Schematic server not running - open any schematic first.');
        exit;
    end;

    TemplatePath := PickTemplate(True);
    if TemplatePath = '' then exit;

    Projects := TStringList.Create;
    Sheets   := CollectSheets(TemplatePath, Projects);
    if Sheets.Count = 0 then begin
        ShowMessage('No schematics found. Open the projects you want to update first.');
        Projects.Free;
        Sheets.Free;
        exit;
    end;

    Info := 'Files are overwritten in place.';
    if DRY_RUN then
        Info := 'DRY RUN - nothing will be written.';
    if not ConfirmNoYes('Apply' + #13#10 + '  ' + TemplatePath + #13#10 +
                        'to ' + IntToStr(Sheets.Count) + ' schematic(s) in ' +
                        IntToStr(Projects.Count) + ' open project(s)?' + #13#10#13#10 +
                        Projects.Text + #13#10 + Info) then begin
        Projects.Free;
        Sheets.Free;
        exit;
    end;

    Log := TStringList.Create;
    Log.Add('Template: ' + TemplatePath);
    if DRY_RUN then Log.Add('DRY RUN - nothing written');

    SrcServer := nil;
    Src := OpenSch(TemplatePath, SrcServer, SrcWasOpen);
    if Src = nil then begin
        ShowMessage('Could not open template ' + TemplatePath);
        Log.Free;
        Projects.Free;
        Sheets.Free;
        exit;
    end;

    Graphics := TList.Create;
    Params   := TList.Create;
    SplitTemplateObjects(Src, Graphics, Params);
    Log.Add('Template has ' + IntToStr(Graphics.Count) + ' graphic(s), ' +
            IntToStr(Params.Count) + ' parameter(s)');
    Log.Add('');

    NOk := 0; NSkip := 0; NFail := 0;
    for i := 0 to Sheets.Count - 1 do begin
        Path := Sheets.Strings(i);
        ServerDoc := nil;
        Sheet := OpenSch(Path, ServerDoc, WasOpen);

        if Sheet = nil then begin
            Log.Add('FAIL  ' + Path + '  (could not open)');
            Inc(NFail);
            continue;
        end;

        if WasOpen and ServerDoc.Modified then begin
            Log.Add('SKIP  ' + Path + '  (open with unsaved changes)');
            Inc(NSkip);
            continue;
        end;

        Err := ApplyToSheet(Sheet, TemplatePath, Graphics, Params, Src, Info);
        if Err <> '' then begin
            Log.Add('FAIL  ' + Path + '  (' + Err + ')');
            Inc(NFail);
        end else begin
            if not DRY_RUN then
                ServerDoc.DoFileSave('');
            Log.Add('OK    ' + Path + '  (' + Info + ')');
            Inc(NOk);
        end;

        if not WasOpen then
            Client.CloseDocument(ServerDoc);
    end;

    if not SrcWasOpen then
        Client.CloseDocument(SrcServer);

    LogPath := ChangeFileExt(TemplatePath, '') + '_apply.log';
    Log.SaveToFile(LogPath);
    ShowMessage(IntToStr(NOk) + ' updated, ' + IntToStr(NSkip) + ' skipped, ' +
                IntToStr(NFail) + ' failed.' + #13#10 + 'Log: ' + LogPath);

    Graphics.Free;
    Params.Free;
    Log.Free;
    Projects.Free;
    Sheets.Free;
end;
