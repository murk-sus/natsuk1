# Natsuk1All / GPUSubmit

Only the IOGPU user-client submit chain from the original paste (`jb_poc.m` probe496_new / v496):

```
IOServiceMatching("IOGPU") → open type=1
sel6  qcreate
sel14 vniodesc
sel24 attach
sel12 newres × types 0..3
sel25 submit matrix (C0, A1–A8)
```

One button. Log in bottom 60% + Documents/Natsuk1All/run-*.log

```bash
make ipa
```
