# ReQuery(), Refresh() and ReSync()
[](RowsetObject.htm)[![Parent](img/arrow_up.png)](RowsetObject.htm)[![Previous](img/arrow_left.png)](FilteringRowSet.htm)[![Next](img/arrow_right.png)](Transactionsupport1.htm)

Requery( params ), Refresh() and Resync() are unique to RowSet.

ReQuery()

Reads the entire rowset again from the Server using the original SQL and replaces the previous data with new data. This method works exactly like ADO's Requery.

ReQuery( params )

In case the RowSet was originally created using parameterised query as explained above, we can use different parameters and read different results. New results replace the present data.

Refresh()

This method reads from the server only the modifications and insertions made after first read or previous Refresh() and updates the RowSet. Even on very large data this is very fast and definitely far better than ReQuery() to update the RowSet to sync with other net work users' changes.

Conditions for usage: (a) The rowset should have a primary key or unique key and (b) also a timestamp field that is updated with every modificaton.

This field can be created at the time of creation of table by using "=" as field type. Example:

oCn:CreateTable( "tablename", {{ "createdat", "@", 8, 0 }, ;
{ "changedat", "=", 8, 0 } }, .T. )

Limitations:Refresh() can not get data about records deleted by other users. We need different approach for that.

ReSync()

Reads from the server data of the current record only and refreshes data of current record. Works if the rowset contains primary/unique key or all other values together can uniquely identify a record on the server.

In case of simple to complex sql statements with multiple tables also, as long as the rowset object is able to detect the main table, Refresh() and Resync() work.

Resync() is the most used function internally. After every save, the saved record is Resynced.

When we arenavigating the browse, this will update the row from the server. Not all visible rows but the current row.

oRs:NetChanged( [RecNo], [@lDeleted] ) // -->lChanged

oBrw:bChange := { || If( oRs:NetChanged(), oBrw:RefreshCurrent(), nil ) }

Created with the Personal Edition of HelpNDoc:[Free Kindle producer](https://www.helpndoc.com/feature-tour/create-ebooks-for-amazon-kindle)