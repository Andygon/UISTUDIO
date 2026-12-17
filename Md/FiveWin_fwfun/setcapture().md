**
****
**[](setbrushorg().htm)[](introduction.htm)[](setcaretpos().htm)
| SetCapture() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | SetCapture( <hWnd> ) --> hWndPrev |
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

|  | <hWnd>Identifies the handle of the window to receive all mouse messages. |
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

|  | <hWndPrev>The handle of the previous window that was receiving all mouse messages, if defined. It not, it returns 0. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | When the window no longer requires all mouse input, the application it should call ReleaseCapture(). |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SAMPLES\\NewHelp.prg |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\WMouse.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | GetCapture() ReleaseCapture() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |