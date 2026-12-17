******
**[](sqlgetd32().htm)[](introduction.htm)[](sqlgetdiagrec().htm)
| SQLGetData() | PreviousTopNext |
| --- | --- |

**
**

|  |  |
| --- | --- |

|  | SQLGetData( <hStmt>, <nField>, <nType>, <nLen>, <cData>, <lIsNull> ) --> nRetCode |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

******

|  | <hStmt>The statement handle. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nField>Number of the column for which to return data. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nType>The type identifier. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nLen>The size of the data. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cData>The buffer in which to return the data. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <lIsNull>.t. if the data is null. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**

************

|  | <nRetCode>The return code: SQL_SUCCESS, SQL_SUCCESS_WITH_INFO, SQL_NO_DATA, SQL_STILL_EXECUTING, SQL_ERROR, or SQL_INVALID_HANDLE. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
|  |  |
| --- | --- |

**
**
|  |  |
| --- | --- |

**
**
|  |  |
| --- | --- |

****
|  |  |
| --- | --- |

**
****
****
|  |  |
| --- | --- |

****

|  | SOURCE\WINAPI\ODBC.PRG |
| --- | --- |

|  |  |
| --- | --- |