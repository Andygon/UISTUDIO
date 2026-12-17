******
**[](sqlexecute().htm)[](introduction.htm)[](sqlfetch().htm)
| SQLExtendedFetch() | PreviousTopNext |
| --- | --- |

**
**

|  |  |
| --- | --- |

|  | SQLExtendedFetch( <hStmt>, <nFetchType>, <nRow>, <@nRows>, <aRowStatus> ) --> nRetCode |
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

|  | <nFetchType>Type of fetch: |
| --- | --- |

|  | SQL_FETCH_NEXT |
| --- | --- |

|  | SQL_FETCH_PRIOR |
| --- | --- |

|  | SQL_FETCH_FIRST |
| --- | --- |

|  | SQL_FETCH_LAST |
| --- | --- |

|  | SQL_FETCH_ABSOLUTE |
| --- | --- |

|  | SQL_FETCH_RELATIVE |
| --- | --- |

|  | SQL_FETCH_BOOKMARK |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nRow>Number of the row to fetch. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nRows>???. |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <aRowStatus>???. |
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