**
****
**[](deletemetafile().htm)[](introduction.htm)[](delinientry().htm)
| DeleteObject() | PreviousTopNext |
| --- | --- |

**

**

****

|  | DeleteObject( <hGDIObject> ) --> lSuccess |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | This function deletes a GDI object from memory, freeing all system storage associated (objects include pens, brushes, fonts, bitmaps, regions, and palettes). |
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

|  | <hGDIObject>The handle of the GDI object, obtained with its corresponding creating function. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****

****
****
|  |  |
| --- | --- |

******
****
|  |  |
| --- | --- |

**********

|  | <lSuccess>A logical value indicating if the operation was successful. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | FiveWin internally implements a resources control system in order to avoid and control the problems related with system resources losing. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\delobjec.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SelectObject() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |