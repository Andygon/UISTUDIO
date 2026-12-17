**
****
**[](rddevent().htm)[](introduction.htm)[](readcomm().htm)
| ReadBitmap() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | ReadBitmap( [<hDC>], <cBmpFile> ) --> hBitmap |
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

|  | <hDC>Is the handle of the device context to be used with that bitmap. You should supply 0 is no hDC is available. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <cBmpFile>Is the name of the .BMP file in the disk. |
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

|  | <hBitmap>Is a bitmap handle. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | This function is very usefull to dynamically load bitmaps from disk. It lets the user of our application supply new BMPs with photos, drawings, etc... |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SAMPLES\\FwBrow.prg |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\BmpRead.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | LoadBitmap() PalBmpDraw() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |