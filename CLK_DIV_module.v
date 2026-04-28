////////////////////////////////////////////////////////////////////////////////
// File:	CLK_DIV_module.v
// Author:	FPGA_master <邮箱 ：1975670198@qq.com>
// Description:
//	clk division Model.
//
////////////////////////////////////////////////////////////////////////////////

module CLK_DIV_module#(
    parameter       P_CLK_DIV_CNT   = 2     //最大为65535
)(
    input           i_clk               ,   //输入时钟
    input           i_rst               ,   //高复位
    output          o_clk_div               //分频后的时钟
);

reg             ro_o_clk_div        ;
reg [15:0]      r_cnt               ;

assign  o_clk_div = ro_o_clk_div    ;

always @(posedge i_clk or posedge i_rst) begin
    if(i_rst)
        r_cnt <= 'd0;
    else if(r_cnt == (P_CLK_DIV_CNT>>1) - 1)
        r_cnt <= 'd0;
    else
        r_cnt <= r_cnt + 1;
end

always @(posedge i_clk or posedge i_rst) begin
    if(i_rst)
        ro_o_clk_div <= 'd0;
    else if(r_cnt == (P_CLK_DIV_CNT>>1) -1)
        ro_o_clk_div <= ~ro_o_clk_div;
    else
        ro_o_clk_div <= ro_o_clk_div;
end
endmodule
