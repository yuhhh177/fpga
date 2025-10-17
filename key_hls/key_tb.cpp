#include "key.h"

int main()
{
    ap_uint<2> key,led;

    key_work(0,&led);
    key_work(1,&led);
    key_work(2,&led);
    key_work(3,&led);

    printf("Run succeddfully!");

    return 0;
}