//===-- saveGPR.S - Implement saveGPR ---------------------------------------===//
//
// Copyright (C) 2026 Lubos Dolezel
//
// Written from what the compiler emits and expects, not taken from a runtime.
//
//===----------------------------------------------------------------------===//

#include "../assembly.h"

//
// Helper function used by compiler to save ppc general purpose registers in function prologs.
// It is entered with "bl saveGPR+4*(first-13)" to save r<first>..r31, with r11 holding the
// stack pointer of the caller of the function being prologued, below which the registers are
// saved: r<n> at (n-32)*4(r11).
// The function that calls it has already put the link register into its frame.
//
// This function should never be exported by a shared library.  Each linkage
// unit carries its own copy of this function.
//
DEFINE_COMPILERRT_PRIVATE_FUNCTION_UNMANGLED(saveGPR)
	stw     r13,-76(r11)
	stw     r14,-72(r11)
	stw     r15,-68(r11)
	stw     r16,-64(r11)
	stw     r17,-60(r11)
	stw     r18,-56(r11)
	stw     r19,-52(r11)
	stw     r20,-48(r11)
	stw     r21,-44(r11)
	stw     r22,-40(r11)
	stw     r23,-36(r11)
	stw     r24,-32(r11)
	stw     r25,-28(r11)
	stw     r26,-24(r11)
	stw     r27,-20(r11)
	stw     r28,-16(r11)
	stw     r29,-12(r11)
	stw     r30,-8(r11)
	stw     r31,-4(r11)
	blr
