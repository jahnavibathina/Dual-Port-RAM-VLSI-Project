`timescale 1ns / 1ps
module tb_dual_port_ram;
    reg clk;
    reg we_a, we_b;
    reg [3:0] addr_a, addr_b;
    reg [7:0] din_a, din_b;
    wire [7:0] dout_a, dout_b;
    dual_port_ram uut (
        .clk(clk),
        .we_a(we_a),
        .we_b(we_b),
        .addr_a(addr_a),
        .addr_b(addr_b),
        .din_a(din_a),
        .din_b(din_b),
        .dout_a(dout_a),
        .dout_b(dout_b)
    );
  //waveform generation
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0,tb_dual_port_ram);
  end
    // Clock generation
    always #5 clk = ~clk;
    initial begin
        clk = 0;
        we_a = 0;
        we_b = 0;
        addr_a = 0;
        addr_b = 0;
        din_a = 0;
        din_b = 0;
        // Test 1: Write through Port A
        #10;
        we_a = 1;
        addr_a = 4'd1;
        din_a = 8'hAA;
        // Test 2: Write through Port B
        #10;
        we_a = 0;
        we_b = 1;
        addr_b = 4'd2;
        din_b = 8'hBB;
        // Test 3: Read through both ports
        #10;
        we_b = 0;
        addr_a = 4'd1;
        addr_b = 4'd2;
        #10;
        if (dout_a !== 8'hAA ||
            dout_b !== 8'hBB)
            $display("FAIL: Read test");
        else
            $display("PASS: Read test");
        // Test 4: Simultaneous writes
        we_a = 1;
        we_b = 1;
        addr_a = 4'd3;
        addr_b = 4'd4;
        din_a = 8'h11;
        din_b = 8'h22;
        #10;
        we_a = 0;
        we_b = 0;
        addr_a = 4'd3;
        addr_b = 4'd4;
        #10;
        if (dout_a !== 8'h11 ||
            dout_b !== 8'h22)
            $display("FAIL: Simultaneous access");
        else
            $display("PASS: Simultaneous access");
        // Test 5: Same-address write collision
        we_a = 1;
        we_b = 1;
        addr_a = 4'd5;
        addr_b = 4'd5;
        din_a = 8'h55;
        din_b = 8'h99;
        #10;
        we_a = 0;
        we_b = 0;
        addr_a = 4'd5;
        addr_b = 4'd5;
        #10;
        if (dout_a !== 8'h55 ||
            dout_b !== 8'h55)
            $display("FAIL: Collision test");
        else
            $display("PASS: Collision test");
        #20;
        $display("Simulation completed");
        $finish;
    end
endmodule
