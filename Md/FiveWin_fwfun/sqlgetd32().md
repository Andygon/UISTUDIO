******
**[](sqlgetcursorname().htm)[](introduction.htm)[](sqlgetdata().htm)
| SQLGetD32() | PreviousTopNext |
| --- | --- |

**
**

|  |  |
| --- | --- |

|  | SQLGetD32( <hStmt>, <nField>, <nType>, <@cBuffer>, <nSize>, <@nLen> ) --> nRetCode |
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

|  | <cBuffer>The buffer in which to return the data. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nSize>The size of cBuffer. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nLen>The length or indicator value. |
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

|  | SOURCE\WINAPI\ODBC32X.C |
| --- | --- |

|  |  |
| --- | --- |