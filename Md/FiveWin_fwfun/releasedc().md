**
****
**[](releasecapture().htm)[](introduction.htm)[](removefontresource().htm)
| ReleaseDC() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | ReleaseDC( <hWnd>, <hDC> ) --> lSuccess |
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

|  | <hWnd>Identifies the handle of the window whose DC is to be released. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <hDC>Identifies the device context to be released. |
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

|  | <lSuccess>A logical value indicating if the operation was completed sucessfully. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | An application must call ReleaseDC() for each GetDC() function call. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | FiveWin manages all these functions automatically through the TWindow class. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\Dc.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | GetDC() BeginPaint() EndPaint() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |