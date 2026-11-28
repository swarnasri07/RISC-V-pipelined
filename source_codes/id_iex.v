module id_ex(
    input clk,
    input rst,
    input slow_en,
    input flush_E,
    input [31:0] pc_D,
    input [31:0] imm_D,
    input [31:0] rs1_val_D,
    input [31:0] rs2_val_D,

    input [4:0] rd_D,

    input [6:0] opcode_D,
    input [2:0] func3_D,
    input [6:0] func7_D,
    input [31:0]pc4_D,

    input reg_write_D,
    input mem_read_D,
    input mem_write_D,
    input [1:0] rslt_src_D,
    input [4:0] rs1_addr_D,
    input [4:0] rs2_addr_D,
    output reg [4:0] rs1_addr_E,
    output reg [4:0] rs2_addr_E,

    output reg [6:0] opcode_E,
    output reg [2:0] func3_E,
    output reg [6:0] func7_E,

    output reg [31:0] pc_E,
    output reg [31:0] pc4_E,
    output reg [31:0] imm_E,

    output reg [31:0] rs1_val_E,
    output reg [31:0] rs2_val_E,

    output reg [4:0] rd_E,

    output reg reg_write_E,
    output reg mem_read_E,
    output reg mem_write_E,
    output reg [1:0] rslt_src_E
);

    always @(posedge clk or posedge rst) begin

    if(rst) begin
        pc_E       <= 0;
        pc4_E      <= 0;
        imm_E      <= 0;
        rs1_val_E  <= 0;
        rs2_val_E  <= 0;
        rd_E       <= 0;
        opcode_E   <= 0;
        func7_E    <= 0;
        func3_E    <= 0;
        reg_write_E<= 0;
        mem_read_E <= 0;
        mem_write_E<= 0;
        rslt_src_E <= 0;
        rs1_addr_E <= 0;
        rs2_addr_E <= 0;
    end
    else if(slow_en) begin

        if(flush_E) begin
            pc_E       <= 0;
            pc4_E      <= 0;
            imm_E      <= 0;
            rs1_val_E  <= 0;
            rs2_val_E  <= 0;
            rd_E       <= 0;
            opcode_E   <= 0;
            func7_E    <= 0;
            func3_E    <= 0;
            reg_write_E<= 0;
            mem_read_E <= 0;
            mem_write_E<= 0;
            rslt_src_E <= 0;
            rs1_addr_E <= 0;
            rs2_addr_E <= 0;
        end
        else begin
            pc_E       <= pc_D;
            pc4_E      <= pc4_D;
            imm_E      <= imm_D;
            rs1_val_E  <= rs1_val_D;
            rs2_val_E  <= rs2_val_D;
            rd_E       <= rd_D;
            opcode_E   <= opcode_D;
            func7_E    <= func7_D;
            func3_E    <= func3_D;
            reg_write_E<= reg_write_D;
            mem_read_E <= mem_read_D;
            mem_write_E<= mem_write_D;
            rslt_src_E <= rslt_src_D;
            rs1_addr_E <= rs1_addr_D;
            rs2_addr_E <= rs2_addr_D;
        end
    end
end

endmodule
