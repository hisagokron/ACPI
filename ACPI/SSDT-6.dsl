/*
 * Intel ACPI Component Architecture
 * AML/ASL+ Disassembler version 20250807 (64-bit version)
 * Copyright (c) 2000 - 2025 Intel Corporation
 * 
 * Disassembling to non-symbolic legacy ASL operators
 *
 * Disassembly of SSDT-6.aml
 *
 * Original Table Header:
 *     Signature        "SSDT"
 *     Length           0x00001F8F (8079)
 *     Revision         0x01
 *     Checksum         0x64
 *     OEM ID           "NvdRef"
 *     OEM Table ID     "NvdTabl"
 *     OEM Revision     0x00001000 (4096)
 *     Compiler ID      "ACPI"
 *     Compiler Version 0x00040000 (262144)
 */
DefinitionBlock ("", "SSDT", 1, "NvdRef", "NvdTabl", 0x00001000)
{
    /*
     * External declarations were imported from
     * a reference file -- DSDT.aml
     */

    External (_SB_.AC__, DeviceObj)
    External (_SB_.AC__.ACFG, UnknownObj)
    External (_SB_.AC__.CTMS, UnknownObj)
    External (_SB_.AC__.GPSF, UnknownObj)
    External (_SB_.CAGS, MethodObj)    // 1 Arguments
    External (_SB_.CPPC, IntObj)
    External (_SB_.GGIV, MethodObj)    // 1 Arguments
    External (_SB_.GGOV, MethodObj)    // 1 Arguments
    External (_SB_.GGPE, MethodObj)    // 1 Arguments
    External (_SB_.ISME, MethodObj)    // 1 Arguments
    External (_SB_.ITBI, IntObj)
    External (_SB_.ITBM, IntObj)
    External (_SB_.OSCO, UnknownObj)
    External (_SB_.OSCP, IntObj)
    External (_SB_.PCI0, DeviceObj)
    External (_SB_.PCI0.GFX0._DSM, MethodObj)    // 4 Arguments
    External (_SB_.PCI0.LPCB.EC__, DeviceObj)
    External (_SB_.PCI0.LPCB.EC__.BBST, UnknownObj)
    External (_SB_.PCI0.LPCB.EC__.ECOK, UnknownObj)
    External (_SB_.PCI0.LPCB.EC__.EP12, UnknownObj)
    External (_SB_.PCI0.LPCB.EC__.GP12, UnknownObj)
    External (_SB_.PCI0.LPCB.EC__.OEM2, UnknownObj)
    External (_SB_.PCI0.LPCB.EC__.TMP_, UnknownObj)
    External (_SB_.PCI0.LPCB.EC__.WINF, UnknownObj)
    External (_SB_.PCI0.PEG0, DeviceObj)
    External (_SB_.PCI0.PEG0.LNRD, UnknownObj)
    External (_SB_.PCI0.PEG0.PEGP, DeviceObj)
    External (_SB_.PCI0.PEG0.PEGP._ADR, UnknownObj)
    External (_SB_.PR00, DeviceObj)
    External (_SB_.PR00._PPC, MethodObj)    // 0 Arguments
    External (_SB_.PR00._PSS, MethodObj)    // 0 Arguments
    External (_SB_.PR01, DeviceObj)
    External (_SB_.PR02, DeviceObj)
    External (_SB_.PR03, DeviceObj)
    External (_SB_.PR04, DeviceObj)
    External (_SB_.PR05, DeviceObj)
    External (_SB_.PR06, DeviceObj)
    External (_SB_.PR07, DeviceObj)
    External (_SB_.PR08, DeviceObj)
    External (_SB_.PR09, DeviceObj)
    External (_SB_.PR10, DeviceObj)
    External (_SB_.PR11, DeviceObj)
    External (_SB_.PR12, DeviceObj)
    External (_SB_.PR13, DeviceObj)
    External (_SB_.PR14, DeviceObj)
    External (_SB_.PR15, DeviceObj)
    External (_SB_.PR16, DeviceObj)
    External (_SB_.PR17, DeviceObj)
    External (_SB_.PR18, DeviceObj)
    External (_SB_.PR19, DeviceObj)
    External (_SB_.SGOV, MethodObj)    // 2 Arguments
    External (CMOD, UnknownObj)
    External (DSEN, UnknownObj)
    External (NVBB, UnknownObj)
    External (OSYS, UnknownObj)
    External (P80B, UnknownObj)
    External (PNHM, UnknownObj)
    External (PPMF, UnknownObj)
    External (PRM0, UnknownObj)
    External (PRM1, UnknownObj)
    External (SPCO, MethodObj)    // 2 Arguments
    External (SSMP, UnknownObj)

    Event (NVEV)
    Name (GPLK, Zero)
    Scope (_GPE)
    {
        Method (NHP1, 0, NotSerialized)
        {
            Wait (NVEV, 0xFFFF)
            Signal (NVEV)
            Store (0x63, P80B) /* External reference */
            If (LEqual (\_SB.GGIV (0x03080003), One))
            {
                If (LEqual (GPLK, Zero))
                {
                    Notify (\_SB.PCI0.PEG0.PEGP, 0x81) // Information Change
                    Store (One, GPLK) /* \GPLK */
                }
                Else
                {
                    Store (Zero, GPLK) /* \GPLK */
                }
            }
            Else
            {
                Store (Zero, GPLK) /* \GPLK */
            }
        }

        Method (NL6F, 0, NotSerialized)
        {
            If (LEqual (\_SB.GGPE (0x03080003), 0x6F))
            {
                If (\_SB.ISME (0x03080003))
                {
                    \_SB.CAGS (0x03080003)
                    NHP1 ()
                }
            }
        }
    }

    Scope (\_SB.PCI0.PEG0)
    {
        OperationRegion (OPG0, SystemMemory, 0xE0008000, 0x1000)
        Field (OPG0, AnyAcc, NoLock, Preserve)
        {
            P0VI,   16, 
            P0DI,   16, 
            Offset (0x248), 
                ,   7, 
            Q0L2,   1, 
            Q0L0,   1, 
            Offset (0xC20), 
                ,   4, 
            P0AP,   2, 
            Offset (0xC38), 
                ,   3, 
            P0RM,   1
        }

        Field (OPG0, ByteAcc, NoLock, Preserve)
        {
            Offset (0x04), 
            CMDR,   8, 
            Offset (0x84), 
            D0ST,   2, 
            Offset (0xAA), 
            CEDR,   1, 
            Offset (0xB0), 
            ASPM,   2, 
                ,   2, 
            P0LD,   1, 
            RTLK,   1, 
            Offset (0xC9), 
                ,   2, 
            LREN,   1, 
            Offset (0x214), 
            Offset (0x216), 
            P0LS,   4
        }

        PowerResource (PG00, 0x00, 0x0000)
        {
            Name (_STA, One)  // _STA: Status
            Method (_ON, 0, Serialized)  // _ON_: Power On
            {
                If (LGreater (OSYS, 0x07D9))
                {
                    If (LEqual (\_SB.PCI0.PEG0.PEGP.TDGC, One))
                    {
                        If (LEqual (\_SB.PCI0.PEG0.PEGP.DGCX, 0x03))
                        {
                            \_SB.PCI0.PEG0.PEGP.GC6O ()
                            \_SB.PCI0.PEG0.PEGP.NEGT (One)
                        }
                        ElseIf (LEqual (\_SB.PCI0.PEG0.PEGP.DGCX, 0x04))
                        {
                            \_SB.PCI0.PEG0.PEGP.GC6O ()
                            \_SB.PCI0.PEG0.PEGP.NEGT (One)
                        }

                        Store (Zero, \_SB.PCI0.PEG0.PEGP.TDGC)
                        Store (Zero, \_SB.PCI0.PEG0.PEGP.DGCX)
                        Store (One, _STA) /* \_SB_.PCI0.PEG0.PG00._STA */
                        Store (0xC602, P80B) /* External reference */
                    }
                    Else
                    {
                        PGON ()
                        \_SB.PCI0.PEG0.PEGP.NEGT (One)
                        Store (One, _STA) /* \_SB_.PCI0.PEG0.PG00._STA */
                        Store (0xC603, P80B) /* External reference */
                    }
                }
            }

            Method (_OFF, 0, Serialized)  // _OFF: Power Off
            {
                If (LGreater (OSYS, 0x07D9))
                {
                    If (LEqual (\_SB.PCI0.PEG0.PEGP.TDGC, One))
                    {
                        CreateField (\_SB.PCI0.PEG0.PEGP.TGPC, Zero, 0x03, PGUP)
                        If (LEqual (ToInteger (PGUP), One))
                        {
                            \_SB.PCI0.PEG0.PEGP.NEGT (Zero)
                            \_SB.PCI0.PEG0.PEGP.GC6I ()
                        }
                        ElseIf (LEqual (ToInteger (PGUP), 0x02))
                        {
                            \_SB.PCI0.PEG0.PEGP.NEGT (Zero)
                            \_SB.PCI0.PEG0.PEGP.GC6I ()
                        }

                        Store (Zero, _STA) /* \_SB_.PCI0.PEG0.PG00._STA */
                        Store (0xC620, P80B) /* External reference */
                    }
                    Else
                    {
                        \_SB.PCI0.PEG0.PEGP.NEGT (Zero)
                        PGOF ()
                        Store (Zero, _STA) /* \_SB_.PCI0.PEG0.PG00._STA */
                        Store (0xC630, P80B) /* External reference */
                    }
                }
            }
        }

        Name (_PR0, Package (0x01)  // _PR0: Power Resources for D0
        {
            PG00
        })
        Name (_PR2, Package (0x01)  // _PR2: Power Resources for D2
        {
            PG00
        })
        Name (_PR3, Package (0x01)  // _PR3: Power Resources for D3hot
        {
            PG00
        })
        Name (WKEN, Zero)
        Method (_DSW, 3, NotSerialized)  // _DSW: Device Sleep Wake
        {
            If (Arg1)
            {
                Store (Zero, WKEN) /* \_SB_.PCI0.PEG0.WKEN */
            }
            ElseIf (LAnd (Arg0, Arg2))
            {
                Store (One, WKEN) /* \_SB_.PCI0.PEG0.WKEN */
            }
            Else
            {
                Store (Zero, WKEN) /* \_SB_.PCI0.PEG0.WKEN */
            }
        }

        Method (_S0W, 0, NotSerialized)  // _S0W: S0 Device Wake State
        {
            Return (0x04)
        }

        Name (ELC0, Zero)
        Name (ECP0, Zero)
        Method (PGON, 0, NotSerialized)
        {
            SPCO (0x08, One)
            Sleep (0x10)
            If (LEqual (\_SB.GGOV (0x03050017), One))
            {
                Return (Zero)
            }

            \_SB.SGOV (0x03050017, One)
            Sleep (0x04)
            While (LEqual (\_SB.GGIV (0x030A0017), Zero))
            {
                Stall (One)
            }

            Sleep (0x03)
            \_SB.SGOV (0x03050016, One)
            Sleep (0x02)
            Store (One, Q0L0) /* \_SB_.PCI0.PEG0.Q0L0 */
            Sleep (0x10)
            Store (Zero, Local0)
            While (Q0L0)
            {
                If (LGreater (Local0, 0x04))
                {
                    Break
                }

                Sleep (0x10)
                Increment (Local0)
            }

            Store (Zero, P0RM) /* \_SB_.PCI0.PEG0.P0RM */
            Store (Zero, P0AP) /* \_SB_.PCI0.PEG0.P0AP */
            While (LLess (P0LS, 0x07))
            {
                Store (0x20, Local0)
                While (Local0)
                {
                    If (LLess (P0LS, 0x07))
                    {
                        Stall (0x64)
                        Decrement (Local0)
                    }
                    Else
                    {
                        Break
                    }
                }

                If (LEqual (Local0, Zero))
                {
                    Store (One, RTLK) /* \_SB_.PCI0.PEG0.RTLK */
                    Stall (0x64)
                }
            }

            Store (\_SB.PCI0.PEG0.PEGP.LTRE, \_SB.PCI0.PEG0.LREN)
            Store (One, \_SB.PCI0.PEG0.CEDR)
            Or (\_SB.PCI0.PEG0.CMDR, 0x07, \_SB.PCI0.PEG0.CMDR)
            Store (Zero, \_SB.PCI0.PEG0.D0ST)
            Store (\_SB.PCI0.PEG0.PEGP.NVSS, \_SB.PCI0.PEG0.PEGP.NVID)
            Or (And (ELC0, 0x43), And (\_SB.PCI0.PEG0.PEGP.LCT0, 0xFFBC), \_SB.PCI0.PEG0.PEGP.LCT0)
            Return (Zero)
        }

        Method (PGOF, 0, NotSerialized)
        {
            If (LEqual (\_SB.GGOV (0x03050017), Zero))
            {
                Return (Zero)
            }

            Store (\_SB.PCI0.PEG0.LREN, \_SB.PCI0.PEG0.PEGP.LTRE)
            Store (\_SB.PCI0.PEG0.PEGP.LCT0, ELC0) /* \_SB_.PCI0.PEG0.ELC0 */
            Store (\_SB.PCI0.PEG0.PEGP.LCP0, ECP0) /* \_SB_.PCI0.PEG0.ECP0 */
            Store (One, Q0L2) /* \_SB_.PCI0.PEG0.Q0L2 */
            Sleep (0x10)
            Store (Zero, Local0)
            While (Q0L2)
            {
                If (LGreater (Local0, 0x04))
                {
                    Break
                }

                Sleep (0x10)
                Increment (Local0)
            }

            Store (One, P0RM) /* \_SB_.PCI0.PEG0.P0RM */
            Store (0x03, P0AP) /* \_SB_.PCI0.PEG0.P0AP */
            SPCO (0x08, Zero)
            Sleep (0x10)
            \_SB.SGOV (0x03050016, Zero)
            Sleep (0x02)
            \_SB.SGOV (0x03050017, Zero)
            Sleep (0x14)
            Return (Zero)
        }
    }

    Scope (\_SB.PCI0.PEG0.PEGP)
    {
        OperationRegion (NVHM, SystemMemory, 0x8FB83298, 0x0250)
        Field (NVHM, DWordAcc, NoLock, Preserve)
        {
            LMID,   16, 
            LPID,   16, 
            LHOR,   16, 
            LVER,   16, 
            SDIL,   32, 
            SDOL,   32, 
            GACD,   16, 
            GATD,   16, 
            NACD,   16, 
            LDES,   8, 
            DHPE,   8, 
            DHPS,   8, 
            USPM,   8, 
            GPSP,   8, 
            TLPL,   8, 
            TLSN,   8, 
            DOSF,   8, 
            CTLT,   8, 
            PWMF,   16, 
            MIND,   16, 
            MAXD,   16, 
            GTTP,   32, 
            GPSC,   32, 
            NVSS,   32, 
            NPCS,   8, 
            K3DL,   32, 
            K3DB,   400, 
            GVKL,   32, 
            GVKB,   1920, 
            GDKL,   32, 
            GDKB,   1920
        }

        OperationRegion (PCIM, SystemMemory, 0xE0100000, 0x0600)
        Field (PCIM, AnyAcc, NoLock, Preserve)
        {
            VEID,   16, 
            NCID,   16
        }

        Field (PCIM, DWordAcc, NoLock, Preserve)
        {
            Offset (0x40), 
            NVID,   32, 
            Offset (0x48B), 
                ,   1, 
            HDAE,   1
        }

        OperationRegion (PCI2, SystemMemory, 0xE0100000, 0x0100)
        Field (PCI2, DWordAcc, NoLock, Preserve)
        {
            VREG,   2048
        }

        Name (VGAB, Buffer (0x0100)
        {
             0x00                                             // .
        })
        OperationRegion (CAP0, PCI_Config, 0x78, 0x14)
        Field (CAP0, DWordAcc, NoLock, Preserve)
        {
            Offset (0x0C), 
            LCP0,   32, 
            LCT0,   16
        }

        Method (_INI, 0, NotSerialized)  // _INI: Initialize
        {
            Store (Zero, _ADR) /* External reference */
            Signal (NVEV)
            Store (Zero, GPLK) /* \GPLK */
        }

        Method (NPTS, 1, NotSerialized)
        {
            Reset (NVEV)
        }

        Method (NWAK, 1, NotSerialized)
        {
            Signal (NVEV)
        }

        Method (_ON, 0, Serialized)  // _ON_: Power On
        {
            If (LGreaterEqual (OSYS, 0x07D9))
            {
                \_SB.PCI0.PEG0.PGON ()
                If (LNotEqual (GPRF, One))
                {
                    Store (VGAB, VREG) /* \_SB_.PCI0.PEG0.PEGP.VREG */
                }
            }
        }

        Method (_OFF, 0, Serialized)  // _OFF: Power Off
        {
            If (LGreaterEqual (OSYS, 0x07D9))
            {
                If (LNotEqual (GPRF, One))
                {
                    Store (VREG, VGAB) /* \_SB_.PCI0.PEG0.PEGP.VGAB */
                }

                \_SB.PCI0.PEG0.PGOF ()
            }
        }

        Name (OMPR, 0x02)
        Name (DGOS, Zero)
        Name (GPRF, Zero)
        Name (OPTF, One)
        Name (DRDY, Zero)
        Name (NLIM, Zero)
        Name (PSLS, Zero)
        Name (CTGP, Zero)
        Method (G3DK, 0, NotSerialized)
        {
            Name (BUFX, Buffer (0x32)
            {
                 0x00                                             // .
            })
            Store (K3DB, BUFX) /* \_SB_.PCI0.PEG0.PEGP.G3DK.BUFX */
            If (LLess (OSYS, 0x07DC))
            {
                Name (FPKG, Package (0x10)
                {
                    Zero
                })
                Store (Zero, Local0)
                If (LGreater (K3DL, 0x10))
                {
                    Store (0x10, Local7)
                }
                Else
                {
                    Store (K3DL, Local7)
                }

                While (LLess (Local0, Local7))
                {
                    Store (DerefOf (Index (BUFX, Local0)), Local1)
                    Store (Local1, Index (FPKG, Local0))
                    Increment (Local0)
                }

                Return (FPKG) /* \_SB_.PCI0.PEG0.PEGP.G3DK.FPKG */
            }

            Name (PKGX, Package (K3DL){})
            Store (Zero, Local0)
            While (LLess (Local0, K3DL))
            {
                Store (DerefOf (Index (BUFX, Local0)), Local1)
                Store (Local1, Index (PKGX, Local0))
                Increment (Local0)
            }

            Return (PKGX) /* \_SB_.PCI0.PEG0.PEGP.G3DK.PKGX */
        }

        Method (GGVK, 0, NotSerialized)
        {
            Store (ToInteger (GVKL), Local0)
            Name (PKGX, Buffer (Local0){})
            Store (GVKB, PKGX) /* \_SB_.PCI0.PEG0.PEGP.GGVK.PKGX */
            Return (PKGX) /* \_SB_.PCI0.PEG0.PEGP.GGVK.PKGX */
        }

        Method (GGDK, 0, NotSerialized)
        {
            Store (ToInteger (GDKL), Local0)
            Name (PKGX, Buffer (Local0){})
            Store (GDKB, PKGX) /* \_SB_.PCI0.PEG0.PEGP.GGDK.PKGX */
            Return (PKGX) /* \_SB_.PCI0.PEG0.PEGP.GGDK.PKGX */
        }

        Name (TDGC, Zero)
        Name (DGCX, Zero)
        Name (TGPC, Buffer (0x04)
        {
             0x00                                             // .
        })
        Name (TRPC, Zero)
        Name (DPST, One)
        Name (GEIF, Zero)
        Name (GSWF, Zero)
        Name (GPCS, Zero)
        Name (TGPS, Zero)
        Name (LTRE, Zero)
        Method (GC6I, 0, Serialized)
        {
            Store ("<<< GC6I >>>", Debug)
            Store (\_SB.PCI0.PEG0.LREN, \_SB.PCI0.PEG0.PEGP.LTRE)
            Store (One, \_SB.PCI0.PEG0.Q0L2)
            Sleep (0x10)
            Store (Zero, Local0)
            While (\_SB.PCI0.PEG0.Q0L2)
            {
                If (LGreater (Local0, 0x04))
                {
                    Break
                }

                Sleep (0x10)
                Increment (Local0)
            }

            Store (One, \_SB.PCI0.PEG0.P0RM)
            Store (0x03, \_SB.PCI0.PEG0.P0AP)
            Sleep (0x0A)
            \_SB.SGOV (0x03050016, Zero)
            Store (0xC601, P80B) /* External reference */
        }

        Method (GC6O, 0, Serialized)
        {
            Store ("<<< GC6O >>>", Debug)
            \_SB.SGOV (0x03050016, One)
            Sleep (0x0A)
            Store (One, \_SB.PCI0.PEG0.Q0L0)
            Sleep (0x10)
            Store (Zero, Local0)
            While (\_SB.PCI0.PEG0.Q0L0)
            {
                If (LGreater (Local0, 0x04))
                {
                    Break
                }

                Sleep (0x10)
                Increment (Local0)
            }

            Store (Zero, \_SB.PCI0.PEG0.P0RM)
            Store (Zero, \_SB.PCI0.PEG0.P0AP)
            Store (\_SB.PCI0.PEG0.PEGP.LTRE, \_SB.PCI0.PEG0.LREN)
            Store (One, \_SB.PCI0.PEG0.CEDR)
            Or (\_SB.PCI0.PEG0.CMDR, 0x07, \_SB.PCI0.PEG0.CMDR)
            Store (\_SB.PCI0.PEG0.PEGP.NVSS, \_SB.PCI0.PEG0.PEGP.NVID)
            Store (0xC610, P80B) /* External reference */
        }

        Method (NEGT, 1, NotSerialized)
        {
            OperationRegion (EGTA, SystemMemory, 0xFE7001D9, One)
            Field (EGTA, ByteAcc, Lock, Preserve)
            {
                EGTF,   8
            }

            If (ToInteger (Arg0))
            {
                Or (EGTF, 0x80, EGTF) /* \_SB_.PCI0.PEG0.PEGP.NEGT.EGTF */
            }
            Else
            {
                And (EGTF, 0xFFFFFF7F, EGTF) /* \_SB_.PCI0.PEG0.PEGP.NEGT.EGTF */
            }
        }

        Name (_PSC, Zero)  // _PSC: Power State Current
        Method (_PS0, 0, NotSerialized)  // _PS0: Power State 0
        {
            Store ("PS0 dGPU", Debug)
            Store (Zero, _PSC) /* \_SB_.PCI0.PEG0.PEGP._PSC */
            If (DGOS)
            {
                \_SB.PCI0.PEG0.PEGP._ON ()
                Store (Zero, DGOS) /* \_SB_.PCI0.PEG0.PEGP.DGOS */
            }
        }

        Method (_PS1, 0, NotSerialized)  // _PS1: Power State 1
        {
            Store (One, _PSC) /* \_SB_.PCI0.PEG0.PEGP._PSC */
        }

        Method (_PS3, 0, NotSerialized)  // _PS3: Power State 3
        {
            Store ("PS3 dGPU", Debug)
            If (LEqual (OMPR, 0x03))
            {
                \_SB.PCI0.PEG0.PEGP._OFF ()
                Store (One, DGOS) /* \_SB_.PCI0.PEG0.PEGP.DGOS */
                Store (0x02, OMPR) /* \_SB_.PCI0.PEG0.PEGP.OMPR */
                Store (0x03, _PSC) /* \_SB_.PCI0.PEG0.PEGP._PSC */
            }
        }

        Method (_DSM, 4, Serialized)  // _DSM: Device-Specific Method
        {
            If (LEqual (Arg0, ToUUID ("a3132d01-8cda-49ba-a52e-bc9d46df6b81") /* Unknown UUID */))
            {
                If (LNotEqual (DRDY, 0xAA55))
                {
                    If (And (NVBB, 0xFFFF))
                    {
                        If (\_SB.AC.ACFG)
                        {
                            Store (Zero, Local0)
                            Store (One, Local1)
                        }
                        Else
                        {
                            Store (And (NVBB, 0x0F), Local1)
                            Store (Or (And (ShiftRight (NVBB, 0x04), 0xF0), Local1), Local0)
                        }

                        If (\_SB.PCI0.LPCB.EC.ECOK)
                        {
                            Store (Local0, \_SB.PCI0.LPCB.EC.BBST) /* External reference */
                        }

                        Notify (\_SB.PCI0.PEG0.PEGP, Or (Local1, 0xD0))
                    }

                    Store (0xAA55, DRDY) /* \_SB_.PCI0.PEG0.PEGP.DRDY */
                }

                If (LNotEqual (Arg1, 0x0100))
                {
                    Return (Buffer (0x04)
                    {
                         0x02, 0x00, 0x00, 0x80                           // ....
                    })
                }

                Switch (ToInteger (Arg2))
                {
                    Case (Zero)
                    {
                        Return (Buffer (0x08)
                        {
                             0x01, 0x00, 0x08, 0x00, 0x01, 0x04, 0x00, 0x00   // ........
                        })
                    }
                    Case (0x13)
                    {
                        Store (Buffer (0x04)
                            {
                                 0x00, 0x00, 0x00, 0x00                           // ....
                            }, Local0)
                        CreateField (Arg3, 0x02, One, PPST)
                        CreateBitField (Local0, 0x02, CPST)
                        If (LAnd (ToInteger (PPST), \_SB.PCI0.LPCB.EC.GP12))
                        {
                            Store (One, \_SB.PCI0.LPCB.EC.EP12) /* External reference */
                            Store (Zero, \_SB.PCI0.LPCB.EC.GP12) /* External reference */
                        }

                        Store (One, CPST) /* \_SB_.PCI0.PEG0.PEGP._DSM.CPST */
                        Return (Local0)
                    }
                    Case (0x20)
                    {
                        Name (RET1, Zero)
                        CreateBitField (Arg3, 0x02, SPBI)
                        If (NLIM)
                        {
                            Or (RET1, One, RET1) /* \_SB_.PCI0.PEG0.PEGP._DSM.RET1 */
                        }

                        If (PSLS)
                        {
                            Or (RET1, 0x02, RET1) /* \_SB_.PCI0.PEG0.PEGP._DSM.RET1 */
                        }

                        If (LEqual (\CMOD, 0x02))
                        {
                            Or (CTGP, 0x00400000, RET1) /* \_SB_.PCI0.PEG0.PEGP._DSM.RET1 */
                        }
                        Else
                        {
                            Or (RET1, One, RET1) /* \_SB_.PCI0.PEG0.PEGP._DSM.RET1 */
                        }

                        Return (RET1) /* \_SB_.PCI0.PEG0.PEGP._DSM.RET1 */
                    }
                    Case (0x21)
                    {
                        Return (\_SB.PR00._PSS ())
                    }
                    Case (0x22)
                    {
                        CreateByteField (Arg3, Zero, PCAP)
                        Return (PCAP) /* \_SB_.PCI0.PEG0.PEGP._DSM.PCAP */
                    }
                    Case (0x23)
                    {
                        Return (\_SB.PR00._PPC ())
                    }
                    Case (0x2A)
                    {
                        CreateByteField (Arg3, Zero, QUTP)
                        CreateBitField (Arg3, 0x08, GPUT)
                        CreateBitField (Arg3, 0x09, CPUT)
                        CreateBitField (Arg3, 0x0A, FANS)
                        CreateBitField (Arg3, 0x0B, SKIN)
                        CreateBitField (Arg3, 0x0C, CENG)
                        CreateBitField (Arg3, 0x0D, SEN1)
                        CreateBitField (Arg3, 0x0E, SEN2)
                        Name (GB42, Buffer (0x24)
                        {
                             0x00                                             // .
                        })
                        CreateDWordField (GB42, Zero, STSV)
                        CreateDWordField (GB42, 0x04, VERS)
                        CreateDWordField (GB42, 0x08, TGPU)
                        CreateDWordField (GB42, 0x0C, PDTS)
                        CreateDWordField (GB42, 0x10, SFAN)
                        CreateDWordField (GB42, 0x14, SKNT)
                        CreateDWordField (GB42, 0x18, CPUE)
                        CreateDWordField (GB42, 0x1C, TMP1)
                        CreateDWordField (GB42, 0x20, TMP2)
                        Switch (ToInteger (QUTP))
                        {
                            Case (Zero)
                            {
                                If (CPUT)
                                {
                                    Store (0x0200, STSV) /* \_SB_.PCI0.PEG0.PEGP._DSM.STSV */
                                    Or (STSV, QUTP, STSV) /* \_SB_.PCI0.PEG0.PEGP._DSM.STSV */
                                    If (\_SB.PCI0.LPCB.EC.ECOK)
                                    {
                                        Store (\_SB.PCI0.LPCB.EC.TMP, PDTS) /* \_SB_.PCI0.PEG0.PEGP._DSM.PDTS */
                                    }
                                    Else
                                    {
                                        Store (0x2D, PDTS) /* \_SB_.PCI0.PEG0.PEGP._DSM.PDTS */
                                    }
                                }

                                Return (GB42) /* \_SB_.PCI0.PEG0.PEGP._DSM.GB42 */
                            }
                            Case (One)
                            {
                                Store (0x0300, STSV) /* \_SB_.PCI0.PEG0.PEGP._DSM.STSV */
                                Or (STSV, QUTP, STSV) /* \_SB_.PCI0.PEG0.PEGP._DSM.STSV */
                                Store (0x03E8, PDTS) /* \_SB_.PCI0.PEG0.PEGP._DSM.PDTS */
                                Return (GB42) /* \_SB_.PCI0.PEG0.PEGP._DSM.GB42 */
                            }
                            Case (0x02)
                            {
                                Or (STSV, QUTP, STSV) /* \_SB_.PCI0.PEG0.PEGP._DSM.STSV */
                                Store (Zero, VERS) /* \_SB_.PCI0.PEG0.PEGP._DSM.VERS */
                                Store (Zero, TGPU) /* \_SB_.PCI0.PEG0.PEGP._DSM.TGPU */
                                Store (Zero, PDTS) /* \_SB_.PCI0.PEG0.PEGP._DSM.PDTS */
                                Store (Zero, SFAN) /* \_SB_.PCI0.PEG0.PEGP._DSM.SFAN */
                                Store (Zero, SKNT) /* \_SB_.PCI0.PEG0.PEGP._DSM.SKNT */
                                Store (Zero, CPUE) /* \_SB_.PCI0.PEG0.PEGP._DSM.CPUE */
                                Store (Zero, TMP1) /* \_SB_.PCI0.PEG0.PEGP._DSM.TMP1 */
                                Store (Zero, TMP2) /* \_SB_.PCI0.PEG0.PEGP._DSM.TMP2 */
                                If (GPUT)
                                {
                                    Or (STSV, 0x0100, STSV) /* \_SB_.PCI0.PEG0.PEGP._DSM.STSV */
                                    Store (Zero, TGPU) /* \_SB_.PCI0.PEG0.PEGP._DSM.TGPU */
                                }

                                If (CPUT)
                                {
                                    Or (STSV, 0x0200, STSV) /* \_SB_.PCI0.PEG0.PEGP._DSM.STSV */
                                }

                                Return (GB42) /* \_SB_.PCI0.PEG0.PEGP._DSM.GB42 */
                            }

                        }
                    }

                }
            }

            If (LEqual (Arg0, ToUUID ("a486d8f8-0bda-471b-a72b-6042a6b5bee0") /* Unknown UUID */))
            {
                If (LNotEqual (Arg1, 0x0100))
                {
                    Return (Buffer (0x04)
                    {
                         0x02, 0x00, 0x00, 0x80                           // ....
                    })
                }

                Switch (ToInteger (Arg2))
                {
                    Case (Zero)
                    {
                        Return (Buffer (0x04)
                        {
                             0x01, 0x00, 0x01, 0x0C                           // ....
                        })
                    }
                    Case (0x10)
                    {
                        CreateWordField (Arg3, 0x02, USRG)
                        Name (OPVK, Buffer (0x96)
                        {
                            /* 0000 */  0xE4, 0x57, 0x31, 0x0D, 0xD1, 0x7D, 0x49, 0x60,  // .W1..}I`
                            /* 0008 */  0x4B, 0x56, 0x96, 0x00, 0x00, 0x00, 0x01, 0x00,  // KV......
                            /* 0010 */  0x31, 0x35, 0x36, 0x32, 0x37, 0x33, 0x34, 0x36,  // 15627346
                            /* 0018 */  0x38, 0x37, 0x33, 0x39, 0x47, 0x65, 0x6E, 0x75,  // 8739Genu
                            /* 0020 */  0x69, 0x6E, 0x65, 0x20, 0x4E, 0x56, 0x49, 0x44,  // ine NVID
                            /* 0028 */  0x49, 0x41, 0x20, 0x43, 0x65, 0x72, 0x74, 0x69,  // IA Certi
                            /* 0030 */  0x66, 0x69, 0x65, 0x64, 0x20, 0x4F, 0x70, 0x74,  // fied Opt
                            /* 0038 */  0x69, 0x6D, 0x75, 0x73, 0x20, 0x52, 0x65, 0x61,  // imus Rea
                            /* 0040 */  0x64, 0x79, 0x20, 0x4D, 0x6F, 0x74, 0x68, 0x65,  // dy Mothe
                            /* 0048 */  0x72, 0x62, 0x6F, 0x61, 0x72, 0x64, 0x20, 0x2D,  // rboard -
                            /* 0050 */  0x20, 0x43, 0x6F, 0x70, 0x79, 0x72, 0x69, 0x67,  //  Copyrig
                            /* 0058 */  0x68, 0x74, 0x20, 0x32, 0x30, 0x31, 0x31, 0x20,  // ht 2011 
                            /* 0060 */  0x4E, 0x56, 0x49, 0x44, 0x49, 0x41, 0x20, 0x43,  // NVIDIA C
                            /* 0068 */  0x6F, 0x72, 0x70, 0x6F, 0x72, 0x61, 0x74, 0x69,  // orporati
                            /* 0070 */  0x6F, 0x6E, 0x20, 0x41, 0x6C, 0x6C, 0x20, 0x52,  // on All R
                            /* 0078 */  0x69, 0x67, 0x68, 0x74, 0x73, 0x20, 0x52, 0x65,  // ights Re
                            /* 0080 */  0x73, 0x65, 0x72, 0x76, 0x65, 0x64, 0x2D, 0x31,  // served-1
                            /* 0088 */  0x30, 0x33, 0x37, 0x35, 0x36, 0x33, 0x38, 0x35,  // 03756385
                            /* 0090 */  0x36, 0x35, 0x32, 0x28, 0x52, 0x29               // 652(R)
                        })
                        If (LEqual (USRG, 0x564B))
                        {
                            Return (OPVK) /* \_SB_.PCI0.PEG0.PEGP._DSM.OPVK */
                        }

                        Return (Zero)
                    }
                    Case (0x1A)
                    {
                        CreateField (Arg3, Zero, One, FLCH)
                        CreateField (Arg3, One, One, DVSR)
                        CreateField (Arg3, 0x02, One, DVSC)
                        CreateField (Arg3, 0x18, 0x02, OPCE)
                        If (And (ToInteger (FLCH), LNotEqual (ToInteger (OPCE), OMPR)))
                        {
                            Store (ToInteger (OPCE), OMPR) /* \_SB_.PCI0.PEG0.PEGP.OMPR */
                        }

                        Name (RBUF, Buffer (0x04)
                        {
                             0x00, 0x00, 0x00, 0x00                           // ....
                        })
                        CreateField (RBUF, Zero, One, OPEN)
                        CreateField (RBUF, 0x03, 0x02, CGCS)
                        CreateField (RBUF, 0x06, One, SHPC)
                        CreateField (RBUF, 0x08, One, SNSR)
                        CreateField (RBUF, 0x18, 0x03, DGPC)
                        CreateField (RBUF, 0x1B, 0x02, HDAC)
                        Store (One, OPEN) /* \_SB_.PCI0.PEG0.PEGP._DSM.OPEN */
                        Store (One, SHPC) /* \_SB_.PCI0.PEG0.PEGP._DSM.SHPC */
                        Store (0x03, HDAC) /* \_SB_.PCI0.PEG0.PEGP._DSM.HDAC */
                        Store (One, DGPC) /* \_SB_.PCI0.PEG0.PEGP._DSM.DGPC */
                        If (ToInteger (DVSC))
                        {
                            If (ToInteger (DVSR))
                            {
                                Store (One, GPRF) /* \_SB_.PCI0.PEG0.PEGP.GPRF */
                            }
                            Else
                            {
                                Store (Zero, GPRF) /* \_SB_.PCI0.PEG0.PEGP.GPRF */
                            }
                        }

                        Store (GPRF, SNSR) /* \_SB_.PCI0.PEG0.PEGP._DSM.SNSR */
                        If (LNotEqual (VEID, 0xFFFF))
                        {
                            Store (0x03, CGCS) /* \_SB_.PCI0.PEG0.PEGP._DSM.CGCS */
                        }

                        Return (RBUF) /* \_SB_.PCI0.PEG0.PEGP._DSM.RBUF */
                    }
                    Case (0x1B)
                    {
                        Store (Arg3, Local0)
                        CreateField (Local0, Zero, One, OPFL)
                        CreateField (Local0, One, One, OPVL)
                        If (ToInteger (OPVL))
                        {
                            Store (Zero, OPTF) /* \_SB_.PCI0.PEG0.PEGP.OPTF */
                            If (ToInteger (OPFL))
                            {
                                Store (One, OPTF) /* \_SB_.PCI0.PEG0.PEGP.OPTF */
                            }
                        }

                        Store (OPTF, Local0)
                        Return (Local0)
                    }

                }
            }

            If (LEqual (Arg0, ToUUID ("d4a50b75-65c7-46f7-bfb7-41514cea0244") /* Unknown UUID */))
            {
                If (LNotEqual (Arg1, 0x0102))
                {
                    Return (0x80000002)
                }

                Switch (ToInteger (Arg2))
                {
                    Case (Zero)
                    {
                        Name (NBBF, Buffer (0x04)
                        {
                             0x01, 0x00, 0x00, 0x00                           // ....
                        })
                        If (K3DL)
                        {
                            Or (0x40, DerefOf (Index (NBBF, 0x02)), Index (NBBF, 0x02))
                        }

                        If (LOr (GVKL, GDKL))
                        {
                            Or (One, DerefOf (Index (NBBF, 0x02)), Index (NBBF, 0x02))
                        }

                        Return (NBBF) /* \_SB_.PCI0.PEG0.PEGP._DSM.NBBF */
                    }
                    Case (0x10)
                    {
                        CreateWordField (Arg3, 0x02, BFF0)
                        If (LEqual (BFF0, 0x564B))
                        {
                            If (GVKL)
                            {
                                Return (GGVK ())
                            }
                        }

                        If (LEqual (BFF0, 0x4452))
                        {
                            If (GDKL)
                            {
                                Return (GGDK ())
                            }
                        }
                    }
                    Case (0x16)
                    {
                        If (LEqual (DerefOf (Index (Arg3, Zero)), One))
                        {
                            If (K3DL)
                            {
                                Return (G3DK ())
                            }
                        }
                    }

                }

                Return (0x80000002)
            }

            If (LEqual (Arg0, ToUUID ("cbeca351-067b-4924-9cbd-b46b00b86f34") /* Unknown UUID */))
            {
                Store ("------- NV JT DSM --------", Debug)
                If (LLess (ToInteger (Arg1), 0x0100))
                {
                    Return (0x80000001)
                }

                Switch (ToInteger (Arg2))
                {
                    Case (Zero)
                    {
                        Store ("JT fun0 JT_FUNC_SUPPORT", Debug)
                        Return (Buffer (0x04)
                        {
                             0x1B, 0x00, 0x00, 0x00                           // ....
                        })
                    }
                    Case (One)
                    {
                        Store ("JT fun1 JT_FUNC_CAPS", Debug)
                        Store (Arg3, Debug)
                        Name (JTB1, Buffer (0x04)
                        {
                             0x00                                             // .
                        })
                        CreateField (JTB1, Zero, One, JTEN)
                        CreateField (JTB1, One, 0x02, SREN)
                        CreateField (JTB1, 0x03, 0x02, PLPR)
                        CreateField (JTB1, 0x05, One, SRPR)
                        CreateField (JTB1, 0x06, 0x02, FBPR)
                        CreateField (JTB1, 0x08, 0x02, GUPR)
                        CreateField (JTB1, 0x0A, One, GC6R)
                        CreateField (JTB1, 0x0B, One, PTRH)
                        CreateField (JTB1, 0x0D, One, MHYB)
                        CreateField (JTB1, 0x0E, One, RPCL)
                        CreateField (JTB1, 0x0F, 0x02, GC6V)
                        CreateField (JTB1, 0x11, One, GEIS)
                        CreateField (JTB1, 0x12, One, GSWS)
                        CreateField (JTB1, 0x14, 0x0C, JTRV)
                        Store (One, JTEN) /* \_SB_.PCI0.PEG0.PEGP._DSM.JTEN */
                        Store (Zero, GC6R) /* \_SB_.PCI0.PEG0.PEGP._DSM.GC6R */
                        Store (One, RPCL) /* \_SB_.PCI0.PEG0.PEGP._DSM.RPCL */
                        Store (Zero, FBPR) /* \_SB_.PCI0.PEG0.PEGP._DSM.FBPR */
                        Store (Zero, GUPR) /* \_SB_.PCI0.PEG0.PEGP._DSM.GUPR */
                        Store (Zero, PTRH) /* \_SB_.PCI0.PEG0.PEGP._DSM.PTRH */
                        Store (One, MHYB) /* \_SB_.PCI0.PEG0.PEGP._DSM.MHYB */
                        Store (One, SREN) /* \_SB_.PCI0.PEG0.PEGP._DSM.SREN */
                        Store (0x02, PLPR) /* \_SB_.PCI0.PEG0.PEGP._DSM.PLPR */
                        Store (Zero, SRPR) /* \_SB_.PCI0.PEG0.PEGP._DSM.SRPR */
                        Store (0x02, GC6V) /* \_SB_.PCI0.PEG0.PEGP._DSM.GC6V */
                        Store (0x0200, JTRV) /* \_SB_.PCI0.PEG0.PEGP._DSM.JTRV */
                        Return (JTB1) /* \_SB_.PCI0.PEG0.PEGP._DSM.JTB1 */
                    }
                    Case (0x02)
                    {
                        Store ("JT fun2 JT_FUNC_POLICYSELECT", Debug)
                        Return (Arg3)
                    }
                    Case (0x03)
                    {
                        Store ("JT fun3 JT_FUNC_POWERCONTROL", Debug)
                        Store (Arg3, Debug)
                        CreateField (Arg3, Zero, 0x03, GUPC)
                        CreateField (Arg3, 0x04, One, PLPC)
                        CreateField (Arg3, 0x07, One, ECOC)
                        CreateField (Arg3, 0x0E, 0x02, DFGC)
                        CreateField (Arg3, 0x10, 0x03, GPCX)
                        Store (Arg3, TGPC) /* \_SB_.PCI0.PEG0.PEGP.TGPC */
                        If (LOr (LNotEqual (ToInteger (GUPC), Zero), LNotEqual (ToInteger (DFGC
                            ), Zero)))
                        {
                            Store (ToInteger (DFGC), TDGC) /* \_SB_.PCI0.PEG0.PEGP.TDGC */
                            Store (ToInteger (GPCX), DGCX) /* \_SB_.PCI0.PEG0.PEGP.DGCX */
                        }

                        Name (JTB3, Buffer (0x04)
                        {
                             0x00                                             // .
                        })
                        CreateField (JTB3, Zero, 0x03, GUPS)
                        CreateField (JTB3, 0x03, One, GPGS)
                        CreateField (JTB3, 0x07, One, PLST)
                        If (LNotEqual (ToInteger (DFGC), Zero))
                        {
                            Store (One, GPGS) /* \_SB_.PCI0.PEG0.PEGP._DSM.GPGS */
                            Store (One, GUPS) /* \_SB_.PCI0.PEG0.PEGP._DSM.GUPS */
                            Return (JTB3) /* \_SB_.PCI0.PEG0.PEGP._DSM.JTB3 */
                        }

                        If (LEqual (ToInteger (GUPC), One))
                        {
                            NEGT (Zero)
                            GC6I ()
                            Store (One, PLST) /* \_SB_.PCI0.PEG0.PEGP._DSM.PLST */
                            Store (Zero, GUPS) /* \_SB_.PCI0.PEG0.PEGP._DSM.GUPS */
                        }
                        ElseIf (LEqual (ToInteger (GUPC), 0x02))
                        {
                            NEGT (Zero)
                            GC6I ()
                            If (LEqual (ToInteger (PLPC), Zero))
                            {
                                Store (Zero, PLST) /* \_SB_.PCI0.PEG0.PEGP._DSM.PLST */
                            }

                            Store (Zero, GUPS) /* \_SB_.PCI0.PEG0.PEGP._DSM.GUPS */
                        }
                        ElseIf (LEqual (ToInteger (GUPC), 0x03))
                        {
                            GC6O ()
                            NEGT (One)
                            If (LNotEqual (ToInteger (PLPC), Zero))
                            {
                                Store (Zero, PLST) /* \_SB_.PCI0.PEG0.PEGP._DSM.PLST */
                            }

                            Store (One, GPGS) /* \_SB_.PCI0.PEG0.PEGP._DSM.GPGS */
                            Store (One, GUPS) /* \_SB_.PCI0.PEG0.PEGP._DSM.GUPS */
                        }
                        ElseIf (LEqual (ToInteger (GUPC), 0x04))
                        {
                            GC6O ()
                            NEGT (One)
                            If (LNotEqual (ToInteger (PLPC), Zero))
                            {
                                Store (Zero, PLST) /* \_SB_.PCI0.PEG0.PEGP._DSM.PLST */
                            }

                            Store (One, GPGS) /* \_SB_.PCI0.PEG0.PEGP._DSM.GPGS */
                            Store (One, GUPS) /* \_SB_.PCI0.PEG0.PEGP._DSM.GUPS */
                        }
                        ElseIf (LEqual (\_SB.GGOV (0x03050016), One))
                        {
                            Store (One, GPGS) /* \_SB_.PCI0.PEG0.PEGP._DSM.GPGS */
                            Store (One, GUPS) /* \_SB_.PCI0.PEG0.PEGP._DSM.GUPS */
                        }
                        Else
                        {
                            Store (Zero, GPGS) /* \_SB_.PCI0.PEG0.PEGP._DSM.GPGS */
                            Store (0x03, GUPS) /* \_SB_.PCI0.PEG0.PEGP._DSM.GUPS */
                        }

                        Return (JTB3) /* \_SB_.PCI0.PEG0.PEGP._DSM.JTB3 */
                    }
                    Case (0x04)
                    {
                        Store ("JT fun4 JT_FUNC_PLATPOLICY", Debug)
                        CreateField (Arg3, 0x02, One, PAUD)
                        CreateField (Arg3, 0x03, One, PADM)
                        CreateField (Arg3, 0x04, 0x04, PDGS)
                        Store (Zero, Local0)
                        Return (Local0)
                    }

                }

                Return (0x80000002)
            }

            Return (0x80000001)
        }
    }

    Scope (\_SB.PCI0.PEG0)
    {
        Method (GPLD, 2, Serialized)
        {
            Name (PCKG, Package (0x01)
            {
                Buffer (0x10){}
            })
            CreateField (DerefOf (Index (PCKG, Zero)), Zero, 0x07, REV)
            Store (0x02, REV) /* \_SB_.PCI0.PEG0.GPLD.REV_ */
            CreateField (DerefOf (Index (PCKG, Zero)), 0x07, One, RGB)
            Store (One, RGB) /* \_SB_.PCI0.PEG0.GPLD.RGB_ */
            CreateField (DerefOf (Index (PCKG, Zero)), 0x40, One, VISI)
            Store (Arg0, VISI) /* \_SB_.PCI0.PEG0.GPLD.VISI */
            CreateField (DerefOf (Index (PCKG, Zero)), 0x57, 0x08, GPOS)
            Store (Arg1, GPOS) /* \_SB_.PCI0.PEG0.GPLD.GPOS */
            Return (PCKG) /* \_SB_.PCI0.PEG0.GPLD.PCKG */
        }

        Method (GUPC, 2, Serialized)
        {
            Name (PCKG, Package (0x04)
            {
                0xFF, 
                0xFF, 
                Zero, 
                Zero
            })
            Store (Arg0, Index (PCKG, Zero))
            Store (Arg1, Index (PCKG, One))
            Return (PCKG) /* \_SB_.PCI0.PEG0.GUPC.PCKG */
        }

        Method (TPLD, 2, Serialized)
        {
            Name (PCKG, Package (0x01)
            {
                Buffer (0x14){}
            })
            CreateField (DerefOf (Index (PCKG, Zero)), Zero, 0x07, REV)
            Store (One, REV) /* \_SB_.PCI0.PEG0.TPLD.REV_ */
            CreateField (DerefOf (Index (PCKG, Zero)), 0x40, One, VISI)
            Store (Arg0, VISI) /* \_SB_.PCI0.PEG0.TPLD.VISI */
            CreateField (DerefOf (Index (PCKG, Zero)), 0x57, 0x08, GPOS)
            Store (Arg1, GPOS) /* \_SB_.PCI0.PEG0.TPLD.GPOS */
            CreateField (DerefOf (Index (PCKG, Zero)), 0x80, 0x20, VHOS)
            Store (Ones, VHOS) /* \_SB_.PCI0.PEG0.TPLD.VHOS */
            CreateField (DerefOf (Index (PCKG, Zero)), 0x4A, 0x04, SHAP)
            Store (One, SHAP) /* \_SB_.PCI0.PEG0.TPLD.SHAP */
            CreateField (DerefOf (Index (PCKG, Zero)), 0x20, 0x10, WID)
            Store (0x08, WID) /* \_SB_.PCI0.PEG0.TPLD.WID_ */
            CreateField (DerefOf (Index (PCKG, Zero)), 0x30, 0x10, HGT)
            Store (0x03, HGT) /* \_SB_.PCI0.PEG0.TPLD.HGT_ */
            Return (PCKG) /* \_SB_.PCI0.PEG0.TPLD.PCKG */
        }

        Method (TUPC, 1, Serialized)
        {
            Name (PCKG, Package (0x04)
            {
                One, 
                Zero, 
                Zero, 
                Zero
            })
            Store (Arg0, Index (PCKG, One))
            Return (PCKG) /* \_SB_.PCI0.PEG0.TUPC.PCKG */
        }

        Device (PXHC)
        {
            Name (_ADR, 0x02)  // _ADR: Address
            Device (RHUB)
            {
                Name (_ADR, Zero)  // _ADR: Address
                Device (HS01)
                {
                    Name (_ADR, One)  // _ADR: Address
                    Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                    {
                        Return (TUPC (0xFF))
                    }

                    Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                    {
                        Return (TPLD (Zero, One))
                    }
                }

                Device (HS02)
                {
                    Name (_ADR, 0x02)  // _ADR: Address
                    Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                    {
                        Return (TUPC (0xFF))
                    }

                    Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                    {
                        Return (TPLD (Zero, 0x02))
                    }
                }

                Device (HS03)
                {
                    Name (_ADR, 0x03)  // _ADR: Address
                    Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                    {
                        Return (TUPC (0xFF))
                    }

                    Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                    {
                        Return (TPLD (Zero, 0x03))
                    }
                }

                Device (SS01)
                {
                    Name (_ADR, 0x04)  // _ADR: Address
                    Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                    {
                        Return (TUPC (0xFF))
                    }

                    Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                    {
                        Return (TPLD (Zero, One))
                    }
                }

                Device (SS02)
                {
                    Name (_ADR, 0x05)  // _ADR: Address
                    Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                    {
                        Return (TUPC (0xFF))
                    }

                    Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                    {
                        Return (TPLD (Zero, 0x02))
                    }
                }

                Device (SS03)
                {
                    Name (_ADR, 0x06)  // _ADR: Address
                    Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                    {
                        Return (TUPC (0xFF))
                    }

                    Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                    {
                        Return (TPLD (Zero, 0x03))
                    }
                }
            }
        }
    }

    Scope (\_SB.PCI0)
    {
        Name (OTM, "OTMACPI 2010-Mar-09 12:08:26")
        Device (WMI1)
        {
            Name (_HID, "PNP0C14" /* Windows Management Instrumentation Device */)  // _HID: Hardware ID
            Name (_UID, "OPT1")  // _UID: Unique ID
            Name (_WDG, Buffer (0x14)
            {
                /* 0000 */  0x3C, 0x5C, 0xCB, 0xF6, 0xAE, 0x9C, 0xBD, 0x4E,  // <\.....N
                /* 0008 */  0xB5, 0x77, 0x93, 0x1E, 0xA3, 0x2A, 0x2C, 0xC0,  // .w...*,.
                /* 0010 */  0x4D, 0x58, 0x01, 0x02                           // MX..
            })
            Method (WMMX, 3, NotSerialized)
            {
                CreateDWordField (Arg2, Zero, FUNC)
                If (LEqual (FUNC, 0x4D53445F))
                {
                    If (LGreaterEqual (SizeOf (Arg2), 0x1C))
                    {
                        CreateField (Arg2, Zero, 0x80, MUID)
                        CreateDWordField (Arg2, 0x10, REVI)
                        CreateDWordField (Arg2, 0x14, SFNC)
                        CreateField (Arg2, 0xE0, 0x20, XRG0)
                        If (CondRefOf (\_SB.PCI0.GFX0._DSM))
                        {
                            Return (\_SB.PCI0.GFX0._DSM (MUID, REVI, SFNC, XRG0))
                        }
                    }
                }

                Return (Zero)
            }
        }
    }
}

