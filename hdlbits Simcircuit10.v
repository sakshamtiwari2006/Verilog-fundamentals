module top_module (
    input clk,
    input a,
    input b,
    output q,
    output state  );
    
    parameter A=0, B=1;
    reg p_state,n_state;
    
    always @(posedge clk)
        p_state <= n_state;
    
    always @(*)
        begin
            case(state)
                A: begin
                    if(a==1 & b==1)
                        n_state = B;
                    else
                        n_state = A;
                end

                B: begin
                    if(a==0 & b==0)
                        n_state = A;
                    else
                        n_state = B;
                end
            endcase
        end
    
    assign state = p_state;
    assign q = p_state^a^b;

endmodule
