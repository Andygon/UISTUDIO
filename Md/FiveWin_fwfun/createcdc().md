**
****
**[](createcaret().htm)[](introduction.htm)[](createcompatibledc().htm)
| CreateCDC() | PreviousTopNext |
| --- | --- |

**

**

****

|  | CreateCDC( <hDC> ) --> hDCC |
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

|  | <hDC>Device context to create another compatible DC |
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

|  | <hDCC>Compatible Device Context |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | This example paints a bitmap directly with the API |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | Local hDC := oWnd:GetDC() |
| --- | --- |

|  |  |
| --- | --- |

|  | Local hdcMem |
| --- | --- |

|  |  |
| --- | --- |

|  | Local hbmp, hbmpOld; |
| --- | --- |

|  |  |
| --- | --- |

|  | Local nWidth, nHeight |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | hbmp = LoadBitmap(GetResources(), "MyBitmap"); |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | nWidth := pBmpWidth ( hBmp ) |
| --- | --- |

|  |  |
| --- | --- |

|  | nHeight := pBmpHeight( hBmp ) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | hdcMemory = CreateCDC( hDC ) |
| --- | --- |

|  |  |
| --- | --- |

|  | hbmpOld = SelectObject(hdcMem, hbmp ) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | BitBlt(hdc, 0, 0, nWidth, nHeight, hdcMem, 0, 0, SRCCOPY) |
| --- | --- |

|  |  |
| --- | --- |

|  | SelectObject(hdcMem, hbmpOld ) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | DeleteDC(hdcMem) |
| --- | --- |

|  |  |
| --- | --- |

|  | oWnd:ReleaseDC() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\WINAPI\DC.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |