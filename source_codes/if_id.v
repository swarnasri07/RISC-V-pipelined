module if_id(
    input clk,
    input rst,
    input slow_en,

    input  [31:0] instr_F,
    input  [31:0] pc_F,
    input stall_F,
    input flush_D,
    input [31:0]pc4_F,

    output reg [31:0] instr_D,
    output reg [31:0] pc_D,
    output reg [31:0]pc4_D
);

always @(posedge clk or posedge rst) begin
    if (rst) begin
        instr_D <= 32'b0;
        pc_D    <= 32'b0;
        pc4_D   <= 32'b0;
    end
    else if (slow_en) begin
        if (flush_D) begin
            instr_D <= 32'b0;
            pc_D    <= 32'b0;
            pc4_D   <= 32'b0;
        end
        else if (!stall_F) begin
            instr_D <= instr_F;
            pc_D    <= pc_F;
            pc4_D   <= pc4_F;
        end
    end
end

endmodule
