heap profile: 4: 4144 [4: 4145] @ heap/1048576
1: 16 [1: 16] @ 0x7ff6b0ae81c5 0x7ff6b0acd37c 0x7ff6b0accffa 0x7ff6b0acca25 0x7ff6b0accb9d 0x7ff6b0b9d448 0x7ff6b0aefbe1
#	0x7ff6b0b9d447	main.main.func2+0x67	c:/应用/gowork/gotest/holle.go:94

1: 32 [1: 32] @ 0x7ff6b0ae81b6 0x7ff6b0aeb1c5 0x7ff6b0b4cc2b 0x7ff6b0b49b0e 0x7ff6b0b4af45 0x7ff6b0b4eff8 0x7ff6b0b5152c 0x7ff6b0b549d4 0x7ff6b0b4d978 0x7ff6b0b4daca 0x7ff6b0b9da11 0x7ff6b0aefbe1
#	0x7ff6b0b4cc2a	fmt.(*buffer).writeString+0x8a	C:/Program Files/Go/src/fmt/print.go:108
#	0x7ff6b0b49b0d	fmt.(*fmt).padString+0x6d	C:/Program Files/Go/src/fmt/format.go:113
#	0x7ff6b0b4af44	fmt.(*fmt).fmtS+0x44		C:/Program Files/Go/src/fmt/format.go:359
#	0x7ff6b0b4eff7	fmt.(*pp).fmtString+0x197	C:/Program Files/Go/src/fmt/print.go:487
#	0x7ff6b0b5152b	fmt.(*pp).printArg+0xe0b	C:/Program Files/Go/src/fmt/print.go:731
#	0x7ff6b0b549d3	fmt.(*pp).doPrintln+0xd3	C:/Program Files/Go/src/fmt/print.go:1205
#	0x7ff6b0b4d977	fmt.Fprintln+0x77		C:/Program Files/Go/src/fmt/print.go:297
#	0x7ff6b0b4dac9	fmt.Println+0x69		C:/Program Files/Go/src/fmt/print.go:307
#	0x7ff6b0b9da10	main.main.func4+0x190		c:/应用/gowork/gotest/holle.go:125

1: 2048 [1: 2048] @ 0x7ff6b0ae8289 0x7ff6b0a7ed25 0x7ff6b0ab823f 0x7ff6b0ab8cda 0x7ff6b0ab92eb 0x7ff6b0ae9c67 0x7ff6b0abb45c 0x7ff6b0abb885 0x7ff6b0abbbf9 0x7ff6b0aee038
#	0x7ff6b0ae8288	runtime.mallocgc+0x148		C:/Program Files/Go/src/runtime/malloc.go:1133
#	0x7ff6b0a7ed24	runtime.newobject+0x24		C:/Program Files/Go/src/runtime/malloc.go:2141
#	0x7ff6b0ab823e	runtime.allocm+0x7e		C:/Program Files/Go/src/runtime/proc.go:2342
#	0x7ff6b0ab8cd9	runtime.newm+0x39		C:/Program Files/Go/src/runtime/proc.go:2888
#	0x7ff6b0ab92ea	runtime.startm+0x16a		C:/Program Files/Go/src/runtime/proc.go:3111
#	0x7ff6b0ae9c66	runtime.wakep+0x86		C:/Program Files/Go/src/runtime/proc.go:3258
#	0x7ff6b0abb45b	runtime.resetspinning+0x3b	C:/Program Files/Go/src/runtime/proc.go:4049
#	0x7ff6b0abb884	runtime.schedule+0x144		C:/Program Files/Go/src/runtime/proc.go:4214
#	0x7ff6b0abbbf8	runtime.park_m+0x1d8		C:/Program Files/Go/src/runtime/proc.go:4319
#	0x7ff6b0aee037	runtime.mcall+0x57		C:/Program Files/Go/src/runtime/asm_amd64.s:463

1: 2048 [1: 2048] @ 0x7ff6b0ae8289 0x7ff6b0a7ed25 0x7ff6b0ab823f 0x7ff6b0ab8cda 0x7ff6b0ab92eb 0x7ff6b0ae9c67 0x7ff6b0abb45c 0x7ff6b0abb885 0x7ff6b0ab7a76 0x7ff6b0ab7965 0x7ff6b0aedfaa
#	0x7ff6b0ae8288	runtime.mallocgc+0x148		C:/Program Files/Go/src/runtime/malloc.go:1133
#	0x7ff6b0a7ed24	runtime.newobject+0x24		C:/Program Files/Go/src/runtime/malloc.go:2141
#	0x7ff6b0ab823e	runtime.allocm+0x7e		C:/Program Files/Go/src/runtime/proc.go:2342
#	0x7ff6b0ab8cd9	runtime.newm+0x39		C:/Program Files/Go/src/runtime/proc.go:2888
#	0x7ff6b0ab92ea	runtime.startm+0x16a		C:/Program Files/Go/src/runtime/proc.go:3111
#	0x7ff6b0ae9c66	runtime.wakep+0x86		C:/Program Files/Go/src/runtime/proc.go:3258
#	0x7ff6b0abb45b	runtime.resetspinning+0x3b	C:/Program Files/Go/src/runtime/proc.go:4049
#	0x7ff6b0abb884	runtime.schedule+0x144		C:/Program Files/Go/src/runtime/proc.go:4214
#	0x7ff6b0ab7a75	runtime.mstart1+0xf5		C:/Program Files/Go/src/runtime/proc.go:1955
#	0x7ff6b0ab7964	runtime.mstart0+0x84		C:/Program Files/Go/src/runtime/proc.go:1901
#	0x7ff6b0aedfa9	runtime.mstart+0x9		C:/Program Files/Go/src/runtime/asm_amd64.s:393


# runtime.MemStats
# Alloc = 284152
# TotalAlloc = 284152
# Sys = 12994808
# Lookups = 0
# Mallocs = 635
# Frees = 6
# HeapAlloc = 284152
# HeapSys = 8224768
# HeapIdle = 7430144
# HeapInuse = 794624
# HeapReleased = 7430144
# HeapObjects = 629
# Stack = 163840 / 163840
# MSpan = 56640 / 65280
# MCache = 27168 / 31696
# BuckHashSys = 1445731
# GCSys = 1544992
# OtherSys = 1518501
# NextGC = 4194304
# LastGC = 0
# PauseNs = [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0]
# PauseEnd = [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0]
# NumGC = 0
# NumForcedGC = 0
# GCCPUFraction = 0
# DebugGC = false
# MaxRSS = 8179712
