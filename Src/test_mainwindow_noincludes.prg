#include <hbclass.ch>
#include "fivewin.ch"

CLASS MainWindow FROM TMDIFrame
   METHOD New()
   METHOD Initialize()
ENDCLASS

METHOD New() CLASS MainWindow
RETURN Self

METHOD Initialize() CLASS MainWindow
RETURN .T.