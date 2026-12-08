module dual_port_ram (
    input wire clk,
    input wire we_a,
    input wire we_b,
    input wire [3:0] addr_a,
    input wire [3:0] addr_b,
    input wire [7:0] din_a,
    input wire [7:0] din_b,
    output reg [7:0] dout_a,
    output reg [7:0] dout_b
);
    reg [7:0] mem [0:15];
    always @(posedge clk) begin
        // Port A operation
        if (we_a)
            mem[addr_a] <= din_a;
        else
            dout_a <= mem[addr_a];
        // Port B operation
        if (we_b) begin
            if (!(we_a && (addr_a == addr_b)))
                mem[addr_b] <= din_b;
        end
        else
            dout_b <= mem[addr_b];
    end
endmodule
