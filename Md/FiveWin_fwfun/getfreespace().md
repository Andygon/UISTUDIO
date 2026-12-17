**
****
**[](getfreefilehandles().htm)[](introduction.htm)[](getfreesystemresources().htm)
| GetFreeSpace() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | GetFreeSpace() --> nSize |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | This function scans the global heap and returns the number of bytes of memory currently available. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | None |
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

|  | <nSize>The total amount of memory. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | This size of memory not always is continuous. GlobalCompact()returns the maximum continuous size. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\\WINAPI\\Mem.c |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |