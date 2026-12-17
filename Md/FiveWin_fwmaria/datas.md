# DATAs
[](ConnectionObject.htm)[![Parent](img/arrow_up.png)](ConnectionObject.htm)[![Previous](img/arrow_left.png)](ConnectingtoanEmbeddedServer.htm)[![Next](img/arrow_right.png)](METHODs.htm)

ReadOnly

| cClientInfo |  |
| --- | --- |
| cServerInfo |  |
| cServer | Address of the Server(e.g. localhost) |
| cUser | Name of the User |
| nPort | Port Number, default value is 3306 |
| nFlags |  |
| cDB | Name of the MySql Schema |
| nError | Last error ( 0 = no error) |
| cError | Last error in the selected language |
| cSqlInfo | Last sql execution information in selected language |
| lOpen | If connection is open or not. |
| OS | OS of the Server |
| lWindows | if the OS of the Server is Windows. |
| cSaveSQL | (RowSet object only) Last sql saving any data |
| aSql | Array of last 10 sql statements executed |
| cLastSQL | Last sql statement executed |
| IsMySql | .T. If the connected server is MySql |
| IsMariaDB | .T. If the connected server is MariaDb |
| lEmbedded | .T. for embedded and .F. otherwise |
| cDataFolder |  |
| cLangFolder |  |

ReadWrite

|  | DEBUGGING HELP |
| --- | --- |
| lLog | IF .T. logs every sql statement executed and result/error |
| lLogErr | IF .T. logs only failed sqls, Useful during development stage |
| cLogFile | default log file name can be changed by programmer |
| lShowErrors | IF .T. displays all error message for failed sqls |
| lShowMessages | IF .T. displays all message for every sql execution |
|  |  |
|  | ERROR THREATMENT |
| bOnLostServer | If this codeblock is specified, it is called when the application loses connection with the server. |
|  |  |
|  |  |
|  | OTHERS |
| bMeter |  |
| cargo |  |
| lUnicode |  |
| lThrowError | If set to .T., any failed DML (INSERT,UPDATE,REPLACE,DELETE) operation will raise a runtime error. |
|  |  |

Created with the Personal Edition of HelpNDoc:[Create iPhone web-based documentation](https://www.helpndoc.com/feature-tour/iphone-website-generation)