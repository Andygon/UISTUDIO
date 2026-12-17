******
**[](sqlgetstmtoption().htm)[](introduction.htm)[](sqlindex().htm)
| SQLGetTextData() | PreviousTopNext |
| --- | --- |

**
**

|  |  |
| --- | --- |

|  | SQLGetTextData( <hStmt>, <nField>, <@cBuffer>, <@nLen> ) --> nRetCode |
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

|  | <cBuffer>The buffer in which to return the data. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nLen>Length of the returned data in bytes. |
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