**
****
**[](setfclipdata().htm)[](introduction.htm)[](setforegroundwindow().htm)
| SetFocus() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | SetFocus( <hWnd> ) --> hWndPrev |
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

|  | <hWnd>Identifies the window to receive the keyboard input. If this parameter is 0, keystrokes are ignored. |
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

|  | <hWndPrev>Identifies the window that previously had the focus. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | This function sends a WM_KILLFOCUS to the window that previously had the focus, and a WM_SETFOCUS to the window that recieves the focus. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\SetFocus.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | GetFocus() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |