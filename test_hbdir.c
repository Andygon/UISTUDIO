/*
 * Harbour 3.2.0dev (r2404101339)
 * Microsoft Visual C 19.32.31329 (64-bit)
 * Generated C source from "C:\PRG\XDCODE\PRJ\UISTUDIO\test_hbdir.prg"
 */

#include "hbvmpub.h"
#include "hbinit.h"


HB_FUNC( TEST_HBDIR );
HB_FUNC_EXTERN( QOUT );
HB_FUNC_EXTERN( HB_DIREXISTS );


HB_INIT_SYMBOLS_BEGIN( hb_vm_SymbolInit_TEST_HBDIR )
{ "TEST_HBDIR", {HB_FS_PUBLIC | HB_FS_FIRST | HB_FS_LOCAL}, {HB_FUNCNAME( TEST_HBDIR )}, NULL },
{ "QOUT", {HB_FS_PUBLIC}, {HB_FUNCNAME( QOUT )}, NULL },
{ "HB_DIREXISTS", {HB_FS_PUBLIC}, {HB_FUNCNAME( HB_DIREXISTS )}, NULL }
HB_INIT_SYMBOLS_EX_END( hb_vm_SymbolInit_TEST_HBDIR, "C:\\PRG\\XDCODE\\PRJ\\UISTUDIO\\test_hbdir.prg", 0x0, 0x0003 )

#if defined( HB_PRAGMA_STARTUP )
   #pragma startup hb_vm_SymbolInit_TEST_HBDIR
#elif defined( HB_DATASEG_STARTUP )
   #define HB_DATASEG_BODY    HB_DATASEG_FUNC( hb_vm_SymbolInit_TEST_HBDIR )
   #include "hbiniseg.h"
#endif

HB_FUNC( TEST_HBDIR )
{
	static const HB_BYTE pcode[] =
	{
		36,1,0,176,1,0,176,2,0,106,11,67,58,92,
		87,105,110,100,111,119,115,0,12,1,20,1,7
	};

	hb_vmExecute( pcode, symbols );
}

