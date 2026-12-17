# TABLE STRUCTURE MAINTENANCE
[](ConnectionObject.htm)[![Parent](img/arrow_up.png)](ConnectionObject.htm)[![Previous](img/arrow_left.png)](MYSQL_MaxPadLimitnNew.htm)[![Next](img/arrow_right.png)](RowsetObject.htm)

1) After opening a table as rowset, we can use oRs:aStructure, which is like DBSTRUCT() for a DBF

oRs := oCn:tablename

XBROWSER oRs:aStructure

2) Without opening a table we can use

oCn:ListColumns( cTable, [lShow] ) //--> array of columns with details

Then we can use the following methods to modify structure of a table.

oCn:AddColumn( cTable, aColSpec )

oCn:AlterColumn( cTable, aColSpec )

oCn:RenameColumn( cTable, cOldName, cNewName )

oCn:AddAutoInc( cTable, cCol )

oCn:MakePrimaryKey( cTable, cCol )

Created with the Personal Edition of HelpNDoc:[Free Kindle producer](https://www.helpndoc.com/feature-tour/create-ebooks-for-amazon-kindle)