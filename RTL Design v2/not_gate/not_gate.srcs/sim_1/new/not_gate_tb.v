`timescale 1ns / 1ps

module not_gate_tb;

    reg test_a;
    wire test_y;
    
    integer errors;
    
    not_gate dut(.a(test_a), .y(test_y));
    initial begin
    
        errors=0;
        
        test_a=1'b0; #10;
        if(test_y !== 1'b1) begin
            $display("FAIL: test_a=%b test_y=%b Expected=1", test_a, test_y);
            errors=errors+1;
        end
        
        test_a=1'b1; #10;
        if(test_y !== 1'b0) begin
            $display("FAIL: test_a=%b test_y=%b Expected=0", test_a, test_y);
            errors=errors+1;
        end
        
        if(errors==0)
            $display("PASS: All input test cases passed!");
        else
            $display("FAIL: %0d input test cases failed XX", errors);
        $finish;
    end
endmodule