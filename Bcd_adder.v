module top_module( 
    input [399:0] a, b,
    input cin,
    output cout,
    output [399:0] sum );
    
    reg [98:0] cout1;
    genvar i;
    generate 
        begin
            for(i=0; i<100; i = i+1) 
                begin: adder
                    if(i==0)
                        bcd_fadd f(a[4*i+3:4*i],b[4*i+3:4*i],cin,cout1[0],sum[4*i+3:4*i]);
                    else if(i==99)
                        bcd_fadd f(a[4*i+3:4*i],b[4*i+3:4*i],cout1[98],cout,sum[4*i+3:4*i]);
                    else
                        bcd_fadd f(a[4*i+3:4*i],b[4*i+3:4*i],cout1[i-1],cout1[i],sum[4*i+3:4*i]);
                end
        end
    endgenerate

endmodule
