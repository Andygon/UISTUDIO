#include <hbclass.ch>

CLASS Test
   DATA cName INIT ""
   
   METHOD New( cName ) CONSTRUCTOR
   METHOD GetName()
   METHOD SetName( cName )
ENDCLASS

METHOD New( cName ) CLASS Test
   ::cName := cName
RETURN Self

METHOD GetName() CLASS Test
RETURN ::cName

METHOD SetName( cName ) CLASS Test
   ::cName := cName
RETURN Self