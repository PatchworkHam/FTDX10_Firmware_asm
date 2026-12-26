/*
 * h8sx.h - FTDX10 MAIN (Renesas H8SX/1645, R5F61645N50FPV) 基础类型与寄存器访问
 *
 * 说明:
 *   - 固件按大端存放 (H8 系列默认大端)。
 *   - 地址约定: 代码地址 = 文件偏移; 片上外设/RAM 使用运行时地址 (0xFFxxxx)。
 *   - 这里只放与反编译直接相关的定义, 不引入任何运行时库。
 */
#ifndef FTDX10_H8SX_H
#define FTDX10_H8SX_H

typedef unsigned char       u8;
typedef signed char         s8;
typedef unsigned short      u16;
typedef signed short        s16;
typedef unsigned long       u32;
typedef signed long         s32;
typedef unsigned long long  u64;
typedef signed long long    s64;

typedef volatile u8  vu8;
typedef volatile u16 vu16;
typedef volatile u32 vu32;

/* 8/16/32 位内存映射访问 */
#define REG8(a)   (*(vu8  *)(u32)(a))
#define REG16(a)  (*(vu16 *)(u32)(a))
#define REG32(a)  (*(vu32 *)(u32)(a))

/*
 * 位访问。
 *
 * H8 是大端目标, GCC 的位域按 MSB 优先分配。把位域按 b7..b0 声明后:
 *   if (BIT(addr)->b6) ...        -> btst #6,@addr:32
 *   BIT(addr)->b6 = 1;            -> bset #6,@addr:32
 *   BIT(addr)->b6 = 0;            -> bclr #6,@addr:32
 * 与固件中的位指令编码一致, 因此优先使用 BIT() 而不是 &/| 运算。
 */
typedef struct {
    u8 b7:1, b6:1, b5:1, b4:1, b3:1, b2:1, b1:1, b0:1;
} h8_bits;

#define BIT(a)  (((h8_bits *)(u32)(a)))

/* 普通 RAM 变量的位操作 (不产生位指令时使用) */
#define BIT_SET(r, b)   ((r) |=  (u8)(1u << (b)))
#define BIT_CLR(r, b)   ((r) &= (u8)~(1u << (b)))
#define BIT_TST(r, b)   (((r) >> (b)) & 1u)

#endif /* FTDX10_H8SX_H */
