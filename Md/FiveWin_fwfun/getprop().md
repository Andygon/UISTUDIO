**
****
**[](getpromptrect().htm)[](introduction.htm)[](getpvprofint().htm)
| GetProp() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | GetProp( <hWnd>, <cPropIdentifier> ) --> hData |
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

|  | <hWnd>Identifies the window whose property list is to be searched. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cPropIdentifier>A string identifies the data to be retrieved. |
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

|  | <hData>The data handle of the associated property of the window. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | FiveWin uses this API function for storing some extra values related to the windows, dialogs and controls.Basicly these functions let you assciate extra values to the windows, and later you can retrieve them. You can use this way, or you can use the :Cargo data of all windows. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\Prop.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SetProp() RemoveProp() EnumProps() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |