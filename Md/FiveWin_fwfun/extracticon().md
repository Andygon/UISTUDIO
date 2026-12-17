**
****
**[](extfloodfill().htm)[](introduction.htm)[](extractline().htm)
| ExtractIcon() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | ExtractIcon( <cExeName>, <nIndex> ) --> hIcon |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | This function retrieves the handle of an icon from a specified executable file, dynamic-link library (DLL) or icon file. |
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

|  | <cExeName>The name of the EXE, DLL or ICO file. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nIndex>Specifies the index of the icon to be retrieved, from the total number of icons inside the module. If 0 is specified the first icon is returned. If -1 is specified the total number of icons is returned. |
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

|  | <hIcon>The handle of the icon. It is 0 if the operation was not successful. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | See IDE\\SOURCE\\Icons.prg |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\Icons.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | LoadIcon() DrawIcon() nIcons() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |