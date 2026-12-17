# Transaction support
[](RowsetObject.htm)[![Parent](img/arrow_up.png)](RowsetObject.htm)[![Previous](img/arrow_left.png)](ReQueryRefreshandReSync.htm)[![Next](img/arrow_right.png)](RowSetinBatchmode.htm)

Transactions must be used when you have a group of actions that must be atomic (either all succeed or none succeed) Wrapping these actions in a transaction allows you to rollback actions that have already succeeded when you encounter an error.

There are three methods that can be used to implement Mysql Transactions:

BeginTransaction()- Triggers the start of a transaction.

CommitTransaction()-Allows the changes made to the database to become permanent.

RollBack()- Allows you to undo the changes you have made to the database, therefore returning the database to its previous (last commit) state.

Bellow you have a sample code, to implement Mysql transaction.

lError := .F.
oCn:BeginTransaction()
oCn:lThrowError := .T.

TRY
oCn:Insert(....)
oCn:Update(...)
oCn:Execute( "INSERT ... " )
...
CATCH
lError := .T.
END

oCn:lThrowError := .F.
IF lError
oCn:RollBack()
ELSE
oCn:CommitTransaction()

ENDIF

Created with the Personal Edition of HelpNDoc:[Full-featured Documentation generator](https://www.helpndoc.com)