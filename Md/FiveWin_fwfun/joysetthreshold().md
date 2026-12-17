**
****
**[](joysetcapture().htm)[](introduction.htm)[](keyfast().htm)
| JoySetThreshold() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | JoySetThreshold( <nIdJoy>, <nTreshold> ) --> nError |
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

|  | <nIdJoy>Identifier of the joystick |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

******

|  | <nTreshold>New movement threshold |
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

**
****
****
****

**

|  | The movement threshold is the distance the joystick must be moved before a MM_JOYMOVE message is sent to a window that has captured the device. |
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