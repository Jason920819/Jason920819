module rop3_tb;
    localparam N=2;
    logic clk=0, din_valid=0;
    logic [3*N-1:0] in_word;
    logic [7:0] mode;
    logic [1:0] order;
    wire valid_smart,valid_full,valid_small;
    wire [N-1:0] smart, full, selected_result;
    logic [N-1:0] expected;
    int comparisons=0;

    always #5 clk=!clk;
    rop3_smart #(N) s(clk,din_valid,in_word,mode,order,valid_smart,smart);
    rop3_lut256 #(N) f(clk,din_valid,in_word,mode,order,valid_full,full);
    rop3_lut16 #(N) l(clk,din_valid,in_word,mode,order,valid_small,selected_result);

    function automatic logic [N-1:0] oracle(input int triple, ordering, truth);
        integer a,b,c,tmp,p,s,d,index,mask;
        begin
            mask=(1<<N)-1;
            a = (triple>>(2*N)) & mask;
            b = (triple>>N) & mask;
            c = triple & mask;
            if (ordering == 0) begin
                p=a; s=b; d=c;
            end else begin
                if (a<b) begin tmp=a; a=b; b=tmp; end
                if (b<c) begin tmp=b; b=c; c=tmp; end
                if (a<b) begin tmp=a; a=b; b=tmp; end
                case(ordering)
                    1: begin p=a; s=b; d=c; end
                    2: begin p=c; s=a; d=b; end
                    3: begin p=b; s=c; d=a; end
                endcase
            end
            for (int k=0;k<N;k++) begin
                index = (p[k]<<2) | (s[k]<<1) | int'(d[k]);
                oracle[k] = truth[index];
            end
        end
    endfunction

    function automatic logic selected(input logic [7:0] opcode);
        case(opcode)
            8'h00,8'h11,8'h33,8'h44,8'h55,8'h5a,8'h66,8'h88,8'hbb,
            8'hc0,8'hcc,8'hee,8'hf0,8'hfb,8'hff: return 1;
            default: return 0;
        endcase
    endfunction

    initial begin
        repeat(2) @(negedge clk);
        for(int m=0;m<256;m++)
            for(int o=0;o<4;o++)
                for(int t=0;t<(1<<(3*N));t++) begin
                    din_valid=1;
                    in_word=(3*N)'(t); mode=8'(m); order=2'(o);
                    expected=oracle(t,o,m);
                    repeat(2) @(negedge clk);
                    if ({valid_smart,valid_full,valid_small} !== 3'b111
                        || smart !== expected || full !== expected
                        || selected_result !== (selected(mode) ? expected : {N{1'b0}}))
                        $fatal(1,"Mismatch opcode=%h order=%0d input=%0d want=%b got=%b,%b,%b",
                               m,o,t,expected,smart,full,selected_result);
                    comparisons++;
                end
        din_valid=0;
        repeat(2) @(negedge clk);
        if ({valid_smart,valid_full,valid_small} !== 0) $fatal(1,"Invalid bubble");
        $display("PASS ROP3 independent oracle: %0d transactions",comparisons);
        $finish;
    end
endmodule

