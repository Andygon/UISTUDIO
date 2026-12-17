**
****
**[](clientip().htm)[](introduction.htm)[](closeclipboard().htm)
| ClientToScreen() | PreviousTopNext |
| --- | --- |

**

**

****

|  | ClientToScreen( <hWnd>, <aPoint>) --> nil |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | This function converts the client coordinates of a given point on the screen to screen coordinates. |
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

|  | <hWnd>The handle of the window whose client area is used for the conversion. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <aPoint>An array of two elements that holds the coordinates of the point. The two elements of this array are transformed accordingly with the new calculated values. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | Nothing. The result is placed inside the same array. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | local aPoint := { 100, 120 } |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | ClientToScreen( oWnd:hWnd, aPoint ) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | ? aPoint[ 1 ] |
| --- | --- |

|  |  |
| --- | --- |

|  | ? aPoint[ 2 ] |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\Clt2Scr.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | ScreenToClient() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |