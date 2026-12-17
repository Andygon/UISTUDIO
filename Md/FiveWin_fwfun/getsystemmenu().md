**
****
**[](getsysmetrics().htm)[](introduction.htm)[](gettasks().htm)
| GetSystemMenu() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | GetSystemMenu( <hWnd>, <lValue> ) --> hSysMenu |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
****

************

|  | <hWnd>Handle of the window that contains the menu If it is .f. the function returns the handle of the copy of the one system menu in use at the moment, if it is .t. in the event of that the menu of the system exists it is destroyed and the function it returnsa null value. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
****

********

|  | <hMenu>Handle of the menu of the system or null if the parameter lValue you initializes .t. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
****
******

|  | SOURCE\FUNCTION\MENUS.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |