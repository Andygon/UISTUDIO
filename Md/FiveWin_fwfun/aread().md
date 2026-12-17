**
****
**[](arc().htm)[](introduction.htm)[](arg().htm)
| ARead() | PreviousTopNext |
| --- | --- |

****

|  | ARead( <cInfo> )--> aArray |
| --- | --- |

|  |  |
| --- | --- |

|  | In the process of having saved of a window and their controls we use the function ASave () in case one of the data to save are an array. Logically when you recover the information there will be an equivalent function. This equivalent function is ARead () . |
| --- | --- |

|  |  |
| --- | --- |

**

********

|  | <cInfo>String coded previously by the function ASave |
| --- | --- |

|  |  |
| --- | --- |

**

********

|  | <aArray>Reconstructed Array |
| --- | --- |

|  |  |
| --- | --- |

****

|  | In the own function ARead () is carried out calls recursives for the case that one of the elements of the array it was an array in turn. |
| --- | --- |

|  |  |
| --- | --- |

**

**

|  | SOURCE\CLASSES\WINDOW.PRG |
| --- | --- |

|  |  |
| --- | --- |