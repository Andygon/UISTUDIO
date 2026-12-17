**
**[](abortdoc().htm)[](introduction.htm)[](accept().htm)
| aBrwPosRect() | PreviousTopNext |
| --- | --- |

**
****
****
**

|  | ABrwPosRect(<hWnd>, <nRow>, <aSizes>, <nFirstItem>, <nCol>, <hFont> ) --> aCoors |
| --- | --- |

|  |  |
| --- | --- |

|  | Function used in the class TWBrowse to determine the coordinates where the active cell will be edited. This function is used in the method: :EditCol (). |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
********

|  | <hWnd>Handle of the object TWBrowse. |
| --- | --- |

|  |  |
| --- | --- |

********

|  | <nRow>Active line of the TWBrowse. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nFirstItem>First column for the left of the TWBrowse. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <aSizes>Array with the sizes of the columns in pixels. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <hFont>Handle of the object font of the TWBrowse |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nCol>Active column. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
************

|  | <aCoors>Array of four numbers that represent the coordinates calculated of the cell of edition of the TWBrowse. nTop, nLeft, nBottom, nRight. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
****
****
|  |  |
| --- | --- |

******
****
|  |  |
| --- | --- |

****
|  |  |
| --- | --- |

**
****
****
****
****
****
|  |  |
| --- | --- |

******
****
|  |  |
| --- | --- |

****

|  | SOURCE\FUNCTION\WBRWLINE.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |