# Editing joined Tables
[](RowsetObject.htm)[![Parent](img/arrow_up.png)](RowsetObject.htm)[![Previous](img/arrow_left.png)](RowSetinBatchmode.htm)[![Next](img/arrow_right.png)](BackupandRestore.htm)

When a table (or joined tables) contain many fields, programmers often consider it expedient to read and browse only limited number of columns. But for the purpose of editing/appending all or more fields need to be edited in the dialog. There may be more than one dialog and these dialogs can be quite complex.

Rowset providesEditBaseRecord()method to handle such situations. With this method we can edit all or selected fields from the base table, though they are not included in the recordset. When saved, the edit / append automatically carried to the RowSet automatically.

Syntax:

oRs:EditBaseRecord( [cFieldsList], // defaults to all fields

[lAppend], // defaults to edit current record

[bEditDialog], // Programmer's own dialog. Optional

[oBrw] ) // In case the rowset is being browsed.

bEditDilog: { |oRec| MyEditDialog( oRec ) }

The following is a simple demonstration of this method. The principle can be extended to multiple dialogs and more complex cases.

#include "fivewin.ch"

#include "dbcombo.ch"

static aStates

//----------------------------------------------------------------------------//

function Main()

local oCn, oRs

local oDlg, oBrw

FWNumFormat( "A", .t. )

oCn := FW_DemoDB()

aStates := oCn:Execute( "SELECT CODE,NAME FROM states" )

oRs := oCn:RowSet( "SELECT ID,FIRST,CITY,SALARY FROM customer" )

DEFINE DIALOG oDlg SIZE 500,600 PIXEL TRUEPIXEL ;

TITLE "EditBaseRecord()"

@ 70,20 XBROWSE oBrw SIZE -20,-20 PIXEL OF oDlg ;

DATASOURCE oRs AUTOCOLS ;

COLSIZES -4, -20, -20 ;

CELL LINES NOBORDER FOOTERS

WITH OBJECT oBrw

:Salary:nFooterType := AGGR_SUM

:MakeTotals()

:CreateFromCode()

END

@ 20, 20 BTNBMP PROMPT "ADD" SIZE 100,30 PIXEL FLAT OF oDlg ;

ACTION oRs:EditBaseRecord( nil, .t., { |oRec| MyEditDlg( oRec ) }, oBrw )

@ 20,130 BTNBMP PROMPT "EDIT" SIZE 100,30 PIXEL FLAT OF oDlg ;

ACTION oRs:EditBaseRecord( nil, .f., { |oRec| MyEditDlg( oRec ) }, oBrw )

ACTIVATE DIALOG oDlg CENTERED

return nil

static function MyEditDlg( oRec )

local lNew := ( oRec:RecNo == 0 )

local oDlg, oFont

DEFINE FONT oFont NAME "TAHOMA" SIZE 0,-15

DEFINE DIALOG oDlg SIZE 400,470 PIXEL TRUEPIXEL FONT oFont ;

TITLE If( lNew, "ADD NEW ", "EDIT" ) + " RECORD"

@ 030,020 SAY "ID :" SIZE 80,20 PIXEL OF oDlg RIGHT

@ 060,020 SAY "First" SIZE 80,20 PIXEL OF oDlg RIGHT

@ 090,020 SAY "Last" SIZE 80,20 PIXEL OF oDlg RIGHT

@ 120,020 SAY "Street" SIZE 80,20 PIXEL OF oDlg RIGHT

@ 150,020 SAY "City" SIZE 80,20 PIXEL OF oDlg RIGHT

@ 180,020 SAY "State" SIZE 80,20 PIXEL OF oDlg RIGHT

@ 210,020 SAY "Zip" SIZE 80,20 PIXEL OF oDlg RIGHT

@ 240,020 SAY "HireDate" SIZE 80,20 PIXEL OF oDlg RIGHT

@ 270,020 SAY "Married" SIZE 80,20 PIXEL OF oDlg RIGHT

@ 300,020 SAY "Age" SIZE 80,20 PIXEL OF oDlg RIGHT

@ 330,020 SAY "Salary" SIZE 80,20 PIXEL OF oDlg RIGHT

@ 360,020 SAY "Notes" SIZE 80,20 PIXEL OF oDlg RIGHT

@ 030,120 GET oRec:ID SIZE 100,22 PIXEL OF oDlg READONLY RIGHT

@ 060,120 GET oRec:First SIZE 240,22 PIXEL OF oDlg VALID !Empty( oRec:First )

@ 090,120 GET oRec:Last SIZE 240,22 PIXEL OF oDlg VALID !Empty( oRec:Last )

@ 120,120 GET oRec:Street SIZE 240,22 PIXEL OF oDlg VALID !Empty( oRec:Street )

@ 150,120 GET oRec:City SIZE 240,22 PIXEL OF oDlg VALID !Empty( oRec:City )

@ 180,120 DBCOMBO oRec:State SIZE 240,300 PIXEL OF oDlg ;

ALIAS aStates ITEMFIELD "1" LISTFIELD "2"

@ 210,120 GET oRec:Zip SIZE 240,22 PIXEL OF oDlg VALID !Empty( oRec:Zip )

@ 240,120 GET oRec:HireDate SIZE 240,22 PIXEL OF oDlg VALID !Empty( oRec:HireDate )

@ 270,120 CHECKBOX oRec:Married PROMPT "" SIZE 22,22 PIXEL OF oDlg

@ 300,120 GET oRec:Age SIZE 240,22 PIXEL OF oDlg PICTURE "99" RIGHT VALID ( oRec:Age >= 20 )

@ 330,120 GET oRec:Salary SIZE 240,22 PIXEL OF oDlg PICTURE "99,999.99" RIGHT VALID (oRec:Salary>0)

@ 360,120 GET oRec:Notes SIZE 240,22 PIXEL OF oDlg

@ 420,020 BTNBMP PROMPT "Save" SIZE 150,30 PIXEL FLAT OF oDlg ;

ACTION ( If( oRec:Modified(), oRec:Save(), nil ), oDlg:End() )

@ 420,240 BTNBMP PROMPT "Cancel" SIZE 150,30 PIXEL FLAT OF oDlg ACTION oDlg:End()

ACTIVATE DIALOG oDlg CENTERED ;

ON PAINT oDlg:Box( 15, 10, 395, 390 )

return nil

Created with the Personal Edition of HelpNDoc:[Easily create CHM Help documents](https://www.helpndoc.com/feature-tour)