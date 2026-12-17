**
****
**[](arg().htm)[](introduction.htm)[](asend().htm)
| ASave() | PreviousTopNext |
| --- | --- |

****

|  | ASave( <aArray> ) --> cInfo |
| --- | --- |

|  |  |
| --- | --- |

|  | In the process of having saved of a window and their controls we use the function ASave() in case one of the data to save are an array. |
| --- | --- |

|  |  |
| --- | --- |

**

********

|  | <aArray>Array to code. |
| --- | --- |

|  |  |
| --- | --- |

**

********

|  | <cInfo>String containing the coded array. |
| --- | --- |

|  |  |
| --- | --- |

****

|  | The coded string includes in the first character one To of array and a built binary character with the function of Clipper I2Bin () that indicates us the longitude of the string more 2 elements and the longitude of the array "A" + I2Bin( 2 + Len( cInfo )) +; I2Bin( Len( aArray ) ) + cInfo |
| --- | --- |

|  |  |
| --- | --- |

**

**

|  | SOURCE\CLASSES\WINDOW.PRG |
| --- | --- |

|  |  |
| --- | --- |