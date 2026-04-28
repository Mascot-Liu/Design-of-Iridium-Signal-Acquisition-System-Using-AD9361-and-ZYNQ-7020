////////////////////////////////////////////////////////////////////////////////
// File:	rst_gen_module.v
// Author:	FPGA_master <ÓÊÏä £º1975670198@qq.com>
// Description:
//	rst_gen_module Model.
//
////////////////////////////////////////////////////////////////////////////////

module rst_gen_module#
(
    parameter       P_RST_CYCLE     =   1   
)(
    input           i_clk                   ,
    output          o_rst                   
);

reg                 ro_rst=0                ;
reg [7:0]           r_cnt=0                 ;

assign              o_rst = ro_rst          ;

always @(posedge i_clk) begin
    if(r_cnt == P_RST_CYCLE - 1 || P_RST_CYCLE == 0)
        r_cnt <= r_cnt;
    else
        r_cnt <= r_cnt + 1;
end

always @(posedge i_clk) begin
    if(r_cnt == P_RST_CYCLE - 1 || P_RST_CYCLE == 0)
        ro_rst <= 'd0;
    else
        ro_rst <= 'd1;
end
endmodule
