**
****
**[](childwindowfrompoint().htm)[](introduction.htm)[](choosefont().htm)
| ChooseColor() | PreviousTopNext |
| --- | --- |

**

**

****

|  | ChooseColor( <nRGBDefaultColor>, <nFlags> ) --> nRGBColor |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | This function calls the Windows standard color selection DialogBox. |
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

|  | <nRGBDefaultColor>The color that will appear automatically when the DialogBox starts. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nFlags>An optional numeric value for some flags: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | #define CC_PREVENTFULLOPEN 4 |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | Disables the possibility of defining user defined colors. FiveWin by default allows user defined colors. |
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

|  | <nRGBColor>The RGB value of the color selected. If no selection is done, nRGBDefaultColor is returned. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | ? ChooseColor( CLR_CYAN ) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\ClrChoos.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |