**
****
**[](cgetdir32().htm)[](introduction.htm)[](cgetfile().htm)
| cGetExpression() | PreviousTopNext |
| --- | --- |

**

**

****

|  | cGetExpression( <cInitialExpression>, <cTitle> ) --> cExpression |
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

|  | <cInitialExpression>The default expression that appears when invoking the cGetExpression() DialogBox. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cTitle>The title for the DialogBox. By default it shows "Expression builder". |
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

|  | <cExpression>The expression built by the user. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | This function is now only available from the IDE. If you want to use it in your application you have to copy the RC for the DialogBox from IDE.DLL to your application. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | ? cGetExpression( "Customer->Name",; "Select a expression to search for" ) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\FUNCTION\\MsgExpr.prg |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | The Index builder in the IDE |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |