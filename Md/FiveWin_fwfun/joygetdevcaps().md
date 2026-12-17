**
****
**[](iszoomed().htm)[](introduction.htm)[](joygetnumdevs().htm)
| JoyGetDevCaps() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | JoyGetDevCaps( <nIDDevice>, <aDevCaps> ) --> nError |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**
****

****
****
|  |  |
| --- | --- |

******
****
|  |  |
| --- | --- |

**********

|  | <nIDDevice>Identifier of the joystick ( 0 - JoyGetNumDevs() ) |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <aDevCaps>Array of 12 elements where we will pick up the capabilities of our joysticks We will initialize it to {0,0," ,0,0,0,0,0,0,0,0,0} so that the function stores in each element those following values |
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

|  | <nError>JOYERR_NOERROR if successful. Otherwise, returns one of the following error codes: |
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

|  | SAMPLES\TESTJOY.PRG |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  | SOURCE\WINAPI\JOYSTICK.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |