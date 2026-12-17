**
****
**[](globaladdatom().htm)[](introduction.htm)[](globalcompact().htm)
| GlobalAlloc() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | GlobalAlloc( <nType>, <nSize> ) --> hMem |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****
****
****

*****

***

**
**

******

|  | <nSize>Size of the memory allocated. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | Handle of the newly allocated global memory |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | If this function is successful, it allocates at least the amount requested. If the amount allocated is greater than the amount requested, the application can use the entire amount. To determine the size of a global memory object, anapplication can use the GlobalSize function.To free a global memory object, an application should use the GlobalFree function. To change the size or attributes of an allocated memory object, an application can use the GlobalReAlloc function. The largest memory object that an application can allocate on an 80286 processor is 1 megabyte less 80 bytes. The largest block on an 80386 processor is 16 megabytes less 64K. |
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

|  | SOURCE\WINAPI\MEM.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |