# RowSet in Batchmode
[](RowsetObject.htm)[![Parent](img/arrow_up.png)](RowsetObject.htm)[![Previous](img/arrow_left.png)](Transactionsupport1.htm)[![Next](img/arrow_right.png)](EditingjoinedTables.htm)

In batch mode,all appends, edits and deletions are only in memoryand do not make any changes to the underlying table in the database. We can use RowSet in Batchmode doing this:

oRs := oCn:RowSet( .......... )

oRs:SetBachMode( .t. )

You can know if a rowset is in batch mode or no throughlBatchMode.

? oRs:lBatchMode // --> .T. rowset is in batch mode.

Later when we want to save all the changes made, we need to do this:

oRs:SaveBatch()

or to ignore all changes made and restore the original table to the RowSet(), just do it:

oRs:CancelBatch()

Batch mode continues till we reset.

oRs:SetBatchMode( .f. )

IMPORTANT CAUTION:

Even in lBatchMode, METHOD Zap() really Zaps the table in the database. Please do not use it.

Created with the Personal Edition of HelpNDoc:[Full-featured multi-format Help generator](https://www.helpndoc.com/help-authoring-tool)