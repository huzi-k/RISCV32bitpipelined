COA Lab Bonus Project
Name: Huzaifa Kashif
Roll Number: 24I-6501
Section:CE-A

Project Description:

The lab project consisted of making a single cycle RISC V 32 bit processors containing PC,IM,ALU,IMM,Regile,ID, Branch Comparators, and Control Unit.

After completing this part of the project, the bonus asks requires us to create a piplined RISC V processor, utliziing maximum cycles by implementing 
5 stage piplining and recover cycles that may be lost by hazards through a forwarding unit, hazard detection unit  and branch prediction unit.

Project Architecture:

The Bonus, continues from where the primary project left off which was the single cycle RISC V processor. From here

1. 5 pipeline stages are created with the use of simple registers to hold the values of each (IF/ID, ID/EX, EX/MEM, MEM/WB). 

2. Control signals travel with the instruction.** They are decoded once in ID and passed down through the pipeline registers.

3. The register file writes on the negative clock edge, so an instruction in ID can read a value written in WB during the same cycle.

4. Branches are resolved in EX. The control unit outputs `branch` and `jump`,and`PCSel = jump | (branch & taken)`.

5. Static branch prediction (predict not-taken). PC + 4 is always fetched. On a taken branch or jump, IF/ID and ID/EX are flushed (2-cycle penalty).

6. Forwarding unit. It forwards results from EX/MEM or MEM/WB to the EX stage when `rd` matches `rs1`/`rs2`, so no NOPs are needed.


7. Hazard detection unit. When a `lw` is followed by an instruction that uses its
   result, the pipeline stalls for 1 cycle (PC and IF/ID held, bubble in ID/EX).


EXECUTION INSTRUCTIONS:

1. Download Repository from : https://github.com/huzi-k/RISCV32bitpipelined.git

2. Open ModelSim and change to the repository folder

3. Create the work library and compile the design and testbenches:

       vlib work
       vlog src/*.v src/pipeline/*.v tb/*.v


4. Run a testbench (Several in the tb folder)

5. View the results and the waveforms.
