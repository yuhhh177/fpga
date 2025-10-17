#include "key.h"

void key_work(ap_uint<2>key, ap_uint<2>* led)
{
// #pragma HLS INTERFACE mode=ap_ctrl_none port=return
#pragma HLS INTERFACE mode=ap_none port=led
#pragma HLS INTERFACE mode=ap_none port=key  
    ap_uint<2> key_value = key;
    switch(key_value)
    {
        case 3:
        *led = 3;
        break;

        case 2:
        *led = 2;
        break;

        case 1:
        *led = 1;
        break;

        case 0:
        *led = 0;
        break;

        default:
        *led = 0;
        break;
    }
}