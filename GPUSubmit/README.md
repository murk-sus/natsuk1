# GPUSubmit

Standalone IOGPU user-client submit chain from `jb_poc.m` (probe496_new / v496).

```
IOServiceMatching("IOGPU") → IOServiceOpen(type=1)
sel6  (qcreate)  struct 0x408 → out 0x10 {slot@0, handle@8}
sel14 (vniodesc) scalars {0x1000, 8} → out 0x10 {handle@0, slot@8}
sel24 (attach)   scalars {qslot, dslot}
sel12 (newres)   scalars {size, type} → out 0x10 {handle@0, size@8, id@0xc}
sel25 (submit)   scalars {qslot, 0, 1, 0x40} + entry 0x40 → status
```

Status 0 = entry accepted (no real command stream yet). Status 9 = invalid resource id.

Build: `make ipa` under Theos. Log lands in Documents/gpusubmit.log (Files app / AFC).
