# Restore
[](BackupandRestore.htm)[![Parent](img/arrow_up.png)](BackupandRestore.htm)[![Previous](img/arrow_left.png)](Backup.htm)[![Next](img/arrow_right.png)](SilentAutomaticDailyBackups.htm)

METHOD Restore( cBackUpFile, [ aTables ], [bProgress], [cNewDB] )

cBackUpFile -Backup file name. This parameter is necessary. This file should be a valid backup file created by METHOD Backup.
If this file is a valid MySQLDump file, this method calls the method RestorefromSqlDump( cBackupFile, [bProgress] )

aTables(Optional) - One table name or an array of table names. Optional.

(a) If the second parameter is ommitted:
(i) If the backup file is for a full database, the entire database is created if does not exist on the server and all the tables are created/overwritten in that database.
(ii) If the backup file is for some tables only, all these tables are created/overwritten in the currently selected database on the server.
(b) If the second parameter is supplied:
All the tables specified, if exist in the backupfile, are created/overwritten in the currently selected database on the server.

bProgress(Optional) - If specified, this codeblock is evaluated with each table name.

cNewDB(Optional) - If specified for a full database backup, the backup will be restored with new database name : cNewDB. This parameter enables duplication of an existing database.

Explanation:

1) When cBackUpFile is Full Database Backup and 2nd and 4th parameters are omitted, full database and tables are restored to the same database from which the backup was made.
2) When cBackUpFile is Full Database Backup and 4th parameter is specified, new database cNewDB is created and all tables are restored to cNewDB.
3) If 2nd parameter is specified, table[s] named in the 2nd parameter are restored to the Currently logged in database, irrespective of the database from which the backup was made.

4) Restore returns.T.on success and.F.on failure.

This enables copying some table[s] from one database to other database.

oCn:SelectDB( "db1" )
oCn:BackUp( { "table1", "table2" }, "temp.sql" )
oCn:SelectDB( "db2" )
oCn:Restore( "temp.sql", { "table1" } )

In the above example, table1 of db1 is copied as table1 in db2.

METHOD RestoreFromSqlDump( cFile, bProgress )

This method enables restoring from a MySqlDump file.

Created with the Personal Edition of HelpNDoc:[Free iPhone documentation generator](https://www.helpndoc.com/feature-tour/iphone-website-generation)