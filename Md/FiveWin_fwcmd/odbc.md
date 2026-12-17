[](introduction.htm)[](msgbar.htm)[](topic201.htm)
| ODBC | TopPreviousNext |
| --- | --- |

| Using a DataBase through ODBCDEFINE ODBC<oDbc>;[ NAME<cName>] ;[ USER<cUser>] ;[ PASSWORD<cPassword>]Executing a SQL statementODBC<oDbc>[ SQL | EXECUTE ]<cCommand><oDbc>A variable which holds the reference to the object ODBC.<cName>The name of the DataBase to use.<cUser>The name of the user who is going to manage the DataBase.<cPassword>An optional password required to use the DataBase.<cConnect>Some ODBC drivers require a connection string, which normally includes the <cName>, <cPassword>, and other extra required information.<cCommand>A character string which holds the ODBC statement to execute.CLAUSESFROM USERMeans that we want to select interactively the DataBase to use. |
| --- |