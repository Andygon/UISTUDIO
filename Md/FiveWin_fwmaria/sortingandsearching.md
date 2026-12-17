# Sorting and Searching
[](RowsetObject.htm)[![Parent](img/arrow_up.png)](RowsetObject.htm)[![Previous](img/arrow_left.png)](Navigationmethodsanddatas.htm)[![Next](img/arrow_right.png)](FilteringRowSet.htm)

Sorting is done totally in the memory of the client PC, whether or not the connection is still alive. Toggling ascend and descend orders does not involve any physical sorting but only reverses the direction of navigation logic. This makes it instantaneous.

Other libs read the complete data again from the server altering the ORDER BY clause. This may have performance implications on slow and remote connections.

oRs:aSortSecs--> { nSecs, nOrder } // time taken for last sort.

METHODS:

OrdSetFocus( cFieldName/nFieldNo ) --> cOrder
OrdSetFocus( 0 ) --> "" // Restores natural order (RecNo() order)
SetOrder( cFieldName/nFieldNo, uIgnored, lDesc ) --> cOrder
OrdDescend( cFieldName/nFieldNo, uIgnored, lDesc ) --> lDesc
oRs:Sort:= <cFieldName> <ASC/DESC>

All these methods work similar to DBF and RecordSet.
If the value of a sorted field is changed, the record is repositioned in the sort order immediately, without the need for resorting.

oRs:Seek( uValue, [lSoft], [lWild] )- Works similar to DBF, except that if the value is not found the record pointer stays on curernt record and eof is not set

oRs:OrdWildSeek( cWild, lFromCurRec, lReverse )- Works similar to DBF

oRs:Locate( cExprn )-> lSuccess

Use DBF syntax for cExprn. if not found the record pointer is not changed.
oRs:Locate() without parameters finds next match if earlier call was successful. This is similar to executing CONTINUE in DBF after LOCATE succeeded.

Example:

oRs:Locate( "state = 'NY' .and. Age > 50" ) --> lFound
oRs:Locate() // locate next match

Created with the Personal Edition of HelpNDoc:[Free EPub producer](https://www.helpndoc.com/create-epub-ebooks)