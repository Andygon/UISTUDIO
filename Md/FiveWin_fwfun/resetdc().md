**
****
**[](report().htm)[](introduction.htm)[](resourcefree().htm)
| ResetDC() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | ResetDC( <hDC> ) --> lSuccess |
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

|  | <hDC>Device context |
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

|  | <lSuccess>This function retrive .t. if is success |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | When we call to the dialog printer box it is possible that we choose another device. In this case the device context it must be updated to the new one since its capacities and characteristics can be different. |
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

|  | SOURCE\WINAPI\PRINTDC.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |