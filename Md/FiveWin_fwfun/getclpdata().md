**
****
**[](getclientrect().htm)[](introduction.htm)[](getcommerror().htm)
| GetClpData() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | GetClpData( <nFormat> ) --> cData |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | This function retrieves the containts of the ClipBoard. FiveWin, right now, only supports text manipulation through the Clipboard (though it is not a FiveWin limitation, just because we did not have the time yet! <g>) |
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

|  | <nFormat>The type of data to be retrieved: |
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

|  | <cData>The text placed at the clipboard. ( it is pending to support the other formats, or private new formats ). |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\ClpBrd.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | OpenClipboard() SetClpData() CloseClipboard() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |