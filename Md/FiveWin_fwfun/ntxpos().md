**
****
**[](ntobin().htm)[](introduction.htm)[](ntxtlines().htm)
| NtxPos() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | NtxPos( <nIndexOrd>, <nRecNo> ) --> nRelativeRecNoPos |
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

|  | <nIndexOrd>It is the index order. By default 0. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nRecNo>It is the recno to get its relative NTX index position. |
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

|  | <nRelativeRecNoPos>It is a numeric value with the resulting relative record position. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\Function\\NtxPos.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | FiveWin provides this function to query a NTX file for a record relative position. It is needed for properly update a browse scrollbar after performing a seek: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | SEEK <Expression> |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | if Found() |
| --- | --- |

|  |  |
| --- | --- |

|  | <oBrowse>:oVScroll:SetPos( ; |
| --- | --- |

|  |  |
| --- | --- |

|  | NtxPos( IndexOrd(), RecNo() ) ) |
| --- | --- |

|  |  |
| --- | --- |

|  | endif |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | Class TScrollBar METHOD SetPos() |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |