[](introduction.htm)[](topic201.htm)[](pen.htm)
| Pages | TopPreviousNext |
| --- | --- |

| Creating a pages control from resourcesREDEFINE PAGES<oPag>;[ ID<nId>] ;[ OF<oWnd>] ;[ DIALOGS<DlgName,...>] ;[ OPTION<nOption>][ ON CHANGE<uChange>];[ FONT<oFont>]<oPag>A reference to the TPages object just created.<nId>The numeric resource identifier of the control.<oWnd>The container object of the TPages control.<DlgName,...>A list with the resources names of the DialogBoxes to manage. Important: These DialogBoxes must have the style STYLE WS_CHILD | WS_VISIBLE at the RC or DLL file.<nOption>An optional initial option to use different from 1.<uChange>An action to perform when a different page is selected on the same pages control.<oFont>An optional font object to be used for the pages control.CLAUSESON CHANGETo specify an action to perform when a different page is selected on the same pages control.FONTTo specify an optional font object to be used for the pages control. |
| --- |