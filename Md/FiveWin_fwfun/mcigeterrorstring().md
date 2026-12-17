**
****
**[](mapisendmail().htm)[](introduction.htm)[](mcisendcommand().htm)
| MCIGetErrorString() | PreviousTopNext |
| --- | --- |

**
****
****
**

****

|  | MCIGetErrorString( <nErro> ) --> cString |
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

|  | <nErro>Error code MCI returned by the function mciSendCommand or mciSendString. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

****

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | It returns 0 if the function is executed correctly. Of another form is generated an error code of those that they are enumerated next. |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | Error values that are returned when a device is being opened are listed with the MCI_OPEN message. In addition to the MCI_OPEN error returns, this function can return the following values: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**_
_**
|  | Return Values for MCI Sequencers |
| --- | --- |

**__****_
_**
|  |  |
| --- | --- |

**__**

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | The following additional return values are defined for the sequencer device type: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**_
_**
|  | Return Values for MCI Waveform Audio Devices |
| --- | --- |

**__****_
_**
|  |  |
| --- | --- |

**__**

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

|  | The following additional return values are defined for the waveaudio device type: |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |

**_
_**
|  | MCI error return values |
| --- | --- |

**__****_
_**
|  |  |
| --- | --- |

**__**
|  |  |
| --- | --- |

**_
_**

**
****
****
****
******

|  | SOURCE\WINAPI\MCI.C |
| --- | --- |

|  |  |
| --- | --- |

|  |  |
| --- | --- |