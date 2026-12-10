module rom_tb;
    logic clk=0, rst=1, request=0;
    logic [7:0] address=0;
    logic ready, valid;
    logic [1:0] data;
    logic [15:0] expected_word;
    rom_read_model dut (.*);
    always #5 clk=!clk;
    initial begin
        repeat (2) @(negedge clk);
        rst=0;
        @(negedge clk);
        for (integer a=0;a<256;a++) begin
            if (!ready) $fatal(1,"ROM unexpectedly busy");
            address=8'(a); request=1;
            @(negedge clk);
            if (ready || valid) $fatal(1,"Bad precharge handshake");
            address=~address;
            @(negedge clk);
            if (valid) $fatal(1,"Read completed early");
            request=0;
            @(negedge clk);
            expected_word=16'hbeef ^ (16'(a/8)*16'h073b);
            if (!valid || data !== {expected_word[a%8+8], expected_word[a%8]})
                $fatal(1,"Wrong data at address %0d",a);
        end
        request=1;
        @(negedge clk);
        rst=1; request=0;
        @(negedge clk);
        rst=0;
        repeat(3) @(negedge clk);
        if (!ready || valid) $fatal(1,"Reset did not cancel read");
        $display("PASS ROM: 256 addresses and reset during a read");
        $finish;
    end
endmodule

