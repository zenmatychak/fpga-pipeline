**FPGA Streaming Pipeline**



This project implements a modular FPGA streaming datapath in Verilog. It is designed as a learning-focused hardware engineering project for understanding clocked RTL, valid-signal alignment, fixed pipeline latency, modular design, and simulation-based verification.



Current Architecture





&#x20;   SRC\[Counter data + valid pattern] --> PROC\[processing\_stage.v | Adds constant | Latency: 1 cycle]

&#x20;   PROC --> PIPE\[pipeline3.v | 3-stage data + valid pipeline | Latency: 3 cycles]

&#x20;   PIPE --> TOP\[top.v  | out + valid\_out]



**Modules:**

stream\_source.v:



Generates an 8-bit counter stream and a periodic valid signal. The valid signal is low every fourth count/cycle using the lower two counter bits.



processing\_stage.v:



Adds a configurable constant to the input data and delays the valid signal by one clock cycle to preserve data/control alignment.



pipeline3.v:



Implements a parameterized 3-stage pipeline. Both data and valid are delayed together, preserving alignment across the datapath.



top.v:



Connects the stream source, processing stage, and pipeline into one top-level design.



top\_tb.v:



Simple behavioral simulation testbench with clock and reset.



**Latency:**

Measured from stream\_source.data\_out \& stream\_source.valid\_out to top-level out \& valid\_out:



&#x20;Module:            Latency:

&#x20;processing\_stage   1 cycle 

&#x20;pipeline3          3 cycles 

&#x20;Total              4 cycles 



Example run:

Cycle N:     source\_data = X, source\_valid = Y

Cycle N+1:   processed\_data = X + 10, processed\_valid = Y

Cycle N+4:   out = X + 10, valid\_out = Y



Invalid samples still propagate through the datapath, but valid\_out = 0 indicates future logic to not use it.



**Verification:**

The design was verified in Vivado behavioral simulation. The waveform confirms:



\- data and valid signals remain latency-aligned

\- the processing stage adds one cycle of latency

\- the 3-stage pipeline adds three additional cycles

\- total source-to-output latency is 4 cycles

\- invalid samples are processed but remain marked invalid



This is checkpoint v0.1 of a larger FPGA streaming datapath project. Future updates will add fixed-width arithmetic handling, overflow behavior, and FIR processing.

This README draft represents practice of bookkeeping my projects going forward. 



