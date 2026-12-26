#include "attention_fpga.h"
#include "arithmetic_inference.h"
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <cmath>

// No accelerator on this PC. Fail explicitly if a hardware call is attempted.
int attention_fpga(const float [8][16], const float [1024], float [8][16]) {
    std::abort();
}
int main() {
    using Clock = std::chrono::steady_clock;
    float output[128], logits[8];
    unsigned a,b,prediction;
    transformer_set_mode(0);
    int index=0;
    while (std::scanf("%u %u",&a,&b)==2) {
        prediction = 0;
        const auto start = Clock::now();
        const int rc = arithmetic_inference(a,b,output,logits,&prediction);
        const auto finish = Clock::now();
        const double us=std::chrono::duration<double,std::micro>(finish-start).count();
        if (rc || transformer_get_status()!=0 || prediction>255 || us<0) return 2;
        for(float v:output) if(!std::isfinite(v)) return 3;
        for(float v:logits) if(!std::isfinite(v)) return 4;
        std::printf("%d,%u,%u,%u,%.9f\n",++index,a,b,prediction,us);
    }
    return 0;
}
