**
****
**[](getmdichlproc().htm)[](introduction.htm)[](getmenustate().htm)
| GetMeaItem() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | GetMeaItem( <pMeasureItemStruct> ) --> ItemId |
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

|  | <pMeasureItemStruct>MEASUREITEMSTRUCT structures of where we will obtain the identifier of the MenuItem. The structure MEASUREITEMSTRUCT this made up of the following members: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | typedef struct tagMEASUREITEMSTRUCT { /* mi */ UINT CtlType; UINT CtlID;UINT itemID; UINT itemWidth; UINT itemHeight; DWORD itemData; } MEASUREITEMSTRUCT; |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | itemID of the menuitem. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****

****
****

******

|  | SOURCE\FUNCTION\MENUS.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |