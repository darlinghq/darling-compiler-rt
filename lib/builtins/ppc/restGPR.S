//===-- restGPR.S - Implement restGPR ---------------------------------------===//
//
// Copyright (C) 2026 Lubos Dolezel
//
// Written from what the compiler emits and expects, not taken from a runtime.
//
//===----------------------------------------------------------------------===//

#include "../assembly.h"

//
// Helpers used by the compiler to restore the ppc general purpose registers in function epilogs.
// Entered with "b restGPR+4*(first-13)" (or restGPRx) to restore r<first>..r31 from below r11,
// where saveGPR put them.
//
//  restGPR   restores the registers and returns; the function restored the link register itself
//  restGPRx  also loads the link register from the caller's frame (8(r11)) and returns through it
//
// These functions should never be exported by a shared library.  Each linkage
// unit carries its own copy of them.
//
DEFINE_COMPILERRT_PRIVATE_FUNCTION_UNMANGLED(restGPR)
	lwz     r13,-76(r11)
	lwz     r14,-72(r11)
	lwz     r15,-68(r11)
	lwz     r16,-64(r11)
	lwz     r17,-60(r11)
	lwz     r18,-56(r11)
	lwz     r19,-52(r11)
	lwz     r20,-48(r11)
	lwz     r21,-44(r11)
	lwz     r22,-40(r11)
	lwz     r23,-36(r11)
	lwz     r24,-32(r11)
	lwz     r25,-28(r11)
	lwz     r26,-24(r11)
	lwz     r27,-20(r11)
	lwz     r28,-16(r11)
	lwz     r29,-12(r11)
	lwz     r30,-8(r11)
	lwz     r31,-4(r11)
	blr

DEFINE_COMPILERRT_PRIVATE_FUNCTION_UNMANGLED(restGPRx)
	lwz     r13,-76(r11)
	lwz     r14,-72(r11)
	lwz     r15,-68(r11)
	lwz     r16,-64(r11)
	lwz     r17,-60(r11)
	lwz     r18,-56(r11)
	lwz     r19,-52(r11)
	lwz     r20,-48(r11)
	lwz     r21,-44(r11)
	lwz     r22,-40(r11)
	lwz     r23,-36(r11)
	lwz     r24,-32(r11)
	lwz     r25,-28(r11)
	lwz     r26,-24(r11)
	lwz     r27,-20(r11)
	lwz     r28,-16(r11)
	lwz     r29,-12(r11)
	lwz     r30,-8(r11)
	lwz     r31,-4(r11)
	lwz     r0,8(r11)
	mtlr    r0
	blr
