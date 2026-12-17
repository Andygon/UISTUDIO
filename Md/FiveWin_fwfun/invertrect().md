**
****
**[](invalidaterect().htm)[](introduction.htm)[](isansi().htm)
| InvertRect() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | InvertRect( <hDC>, <aRect> ) --> nil |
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

|  | <hDC>Identifies the window device context. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <aRect>Identifies the rectangle to be inverted:{ nTop, nLeft, nBottom, nRight } |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | nil. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | This function inverts the colors of a window rectangle. Basically if performs an xOR operation over the colors. Thus, inverting twice a region will restore the original region colors. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\Rects.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | FillRect() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |