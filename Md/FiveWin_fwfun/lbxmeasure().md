**
****
**[](lbxgetselitems().htm)[](introduction.htm)[](lchdir().htm)
| LbxMeasure() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | LbxMeasure( <nPInfo>, <nBmpHeight> ) --> .t. |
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

|  | <nPInfo>Pointer to a structure of the MEASUREITEMSTRUCT type |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | typedef struct tagMEASUREITEMSTRUCT { UINT CtlType; UINT CtlID; UINT itemID; UINT itemWidth; UINT itemHeight; DWORD itemData; } MEASUREITEMSTRUCT; |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nBmpHeight>Height of the item that will be drawn. The function set the member of the structure itemHeight to this value. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | .t. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\CLASSES\LISTBOX.PRG |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\WINAPI\CTRLDRAW.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |