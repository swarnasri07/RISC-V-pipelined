module ex_mem(
    input clk,
    input rst,
    input slow_en,
    input [4:0] rd_E,
    input [31:0] pc_4_E,
    input [31:0] alu_rslt_E,
    input [31:0] rs2_val_E,
    input [1:0]forward_store,
    input reg_write_E,
    input mem_read_E,
    input mem_write_E,
    input [1:0] rslt_src_E,
    input [31:0]result_WB,

    output reg [4:0] rd_M,
    output reg [31:0] pc_4_M,
    output reg [31:0] alu_rslt_M,
    output reg [31:0] rs2_val_M,
    output reg reg_write_M,
    output reg mem_read_M,
    output reg mem_write_M,
    output reg [1:0] rslt_src_M
);

always @(posedge clk or posedge rst) begin

    if(rst) begin

        rd_M         <= 0;
        pc_4_M       <= 0;
        alu_rslt_M    <= 0;
        rs2_val_M    <= 0;
        reg_write_M  <= 0;
        mem_read_M   <= 0;
        mem_write_M  <= 0;
        rslt_src_M   <= 0;

    end

    else if (slow_en) begin

        rd_M         <= rd_E;
        pc_4_M       <= pc_4_E;
        alu_rslt_M    <= alu_rslt_E;
        if(forward_store==2'b10)
            rs2_val_M <= alu_rslt_M;    
        else if(forward_store==2'b01)
            rs2_val_M<=result_WB;       // old alu_rslt_M = previous instruction result
        else 
            rs2_val_M <= rs2_val_E;
        reg_write_M  <= reg_write_E;
        mem_read_M   <= mem_read_E;
        mem_write_M  <= mem_write_E;
        rslt_src_M   <= rslt_src_E;

    end

end

endmodule
