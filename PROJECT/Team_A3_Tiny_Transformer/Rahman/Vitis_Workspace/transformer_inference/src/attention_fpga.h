
#ifndef ATTENTION_FPGA_H
#define ATTENTION_FPGA_H

// Execution mode:
// 0 = CPU attention
// 1 = FPGA attention

void transformer_set_mode(unsigned int mode);

int transformer_get_status();

// FPGA accelerator interface
//  0 = success
// -1 = accelerator not idle
// -2 = completion timeout

int attention_fpga(
    const float input[8][16],
    const float weights[1024],
    float output[8][16]
);

#endif
