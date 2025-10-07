module gw_gao(
    sdbpflag,
    \wtaddr[9] ,
    \wtaddr[8] ,
    \wtaddr[7] ,
    \wtaddr[6] ,
    \wtaddr[5] ,
    \wtaddr[4] ,
    \wtaddr[3] ,
    \wtaddr[2] ,
    \wtaddr[1] ,
    \wtaddr[0] ,
    \wtdina[15] ,
    \wtdina[14] ,
    \wtdina[13] ,
    \wtdina[12] ,
    \wtdina[11] ,
    \wtdina[10] ,
    \wtdina[9] ,
    \wtdina[8] ,
    \wtdina[7] ,
    \wtdina[6] ,
    \wtdina[5] ,
    \wtdina[4] ,
    \wtdina[3] ,
    \wtdina[2] ,
    \wtdina[1] ,
    \wtdina[0] ,
    sdbp_r,
    \wtdina_rrr[15] ,
    \wtdina_rrr[14] ,
    \wtdina_rrr[13] ,
    \wtdina_rrr[12] ,
    \wtdina_rrr[11] ,
    \wtdina_rrr[10] ,
    \wtdina_rrr[9] ,
    \wtdina_rrr[8] ,
    \wtdina_rrr[7] ,
    \wtdina_rrr[6] ,
    \wtdina_rrr[5] ,
    \wtdina_rrr[4] ,
    \wtdina_rrr[3] ,
    \wtdina_rrr[2] ,
    \wtdina_rrr[1] ,
    \wtdina_rrr[0] ,
    \wtaddr_rrr[9] ,
    \wtaddr_rrr[8] ,
    \wtaddr_rrr[7] ,
    \wtaddr_rrr[6] ,
    \wtaddr_rrr[5] ,
    \wtaddr_rrr[4] ,
    \wtaddr_rrr[3] ,
    \wtaddr_rrr[2] ,
    \wtaddr_rrr[1] ,
    \wtaddr_rrr[0] ,
    clk25M,
    tms_pad_i,
    tck_pad_i,
    tdi_pad_i,
    tdo_pad_o
);

input sdbpflag;
input \wtaddr[9] ;
input \wtaddr[8] ;
input \wtaddr[7] ;
input \wtaddr[6] ;
input \wtaddr[5] ;
input \wtaddr[4] ;
input \wtaddr[3] ;
input \wtaddr[2] ;
input \wtaddr[1] ;
input \wtaddr[0] ;
input \wtdina[15] ;
input \wtdina[14] ;
input \wtdina[13] ;
input \wtdina[12] ;
input \wtdina[11] ;
input \wtdina[10] ;
input \wtdina[9] ;
input \wtdina[8] ;
input \wtdina[7] ;
input \wtdina[6] ;
input \wtdina[5] ;
input \wtdina[4] ;
input \wtdina[3] ;
input \wtdina[2] ;
input \wtdina[1] ;
input \wtdina[0] ;
input sdbp_r;
input \wtdina_rrr[15] ;
input \wtdina_rrr[14] ;
input \wtdina_rrr[13] ;
input \wtdina_rrr[12] ;
input \wtdina_rrr[11] ;
input \wtdina_rrr[10] ;
input \wtdina_rrr[9] ;
input \wtdina_rrr[8] ;
input \wtdina_rrr[7] ;
input \wtdina_rrr[6] ;
input \wtdina_rrr[5] ;
input \wtdina_rrr[4] ;
input \wtdina_rrr[3] ;
input \wtdina_rrr[2] ;
input \wtdina_rrr[1] ;
input \wtdina_rrr[0] ;
input \wtaddr_rrr[9] ;
input \wtaddr_rrr[8] ;
input \wtaddr_rrr[7] ;
input \wtaddr_rrr[6] ;
input \wtaddr_rrr[5] ;
input \wtaddr_rrr[4] ;
input \wtaddr_rrr[3] ;
input \wtaddr_rrr[2] ;
input \wtaddr_rrr[1] ;
input \wtaddr_rrr[0] ;
input clk25M;
input tms_pad_i;
input tck_pad_i;
input tdi_pad_i;
output tdo_pad_o;

wire sdbpflag;
wire \wtaddr[9] ;
wire \wtaddr[8] ;
wire \wtaddr[7] ;
wire \wtaddr[6] ;
wire \wtaddr[5] ;
wire \wtaddr[4] ;
wire \wtaddr[3] ;
wire \wtaddr[2] ;
wire \wtaddr[1] ;
wire \wtaddr[0] ;
wire \wtdina[15] ;
wire \wtdina[14] ;
wire \wtdina[13] ;
wire \wtdina[12] ;
wire \wtdina[11] ;
wire \wtdina[10] ;
wire \wtdina[9] ;
wire \wtdina[8] ;
wire \wtdina[7] ;
wire \wtdina[6] ;
wire \wtdina[5] ;
wire \wtdina[4] ;
wire \wtdina[3] ;
wire \wtdina[2] ;
wire \wtdina[1] ;
wire \wtdina[0] ;
wire sdbp_r;
wire \wtdina_rrr[15] ;
wire \wtdina_rrr[14] ;
wire \wtdina_rrr[13] ;
wire \wtdina_rrr[12] ;
wire \wtdina_rrr[11] ;
wire \wtdina_rrr[10] ;
wire \wtdina_rrr[9] ;
wire \wtdina_rrr[8] ;
wire \wtdina_rrr[7] ;
wire \wtdina_rrr[6] ;
wire \wtdina_rrr[5] ;
wire \wtdina_rrr[4] ;
wire \wtdina_rrr[3] ;
wire \wtdina_rrr[2] ;
wire \wtdina_rrr[1] ;
wire \wtdina_rrr[0] ;
wire \wtaddr_rrr[9] ;
wire \wtaddr_rrr[8] ;
wire \wtaddr_rrr[7] ;
wire \wtaddr_rrr[6] ;
wire \wtaddr_rrr[5] ;
wire \wtaddr_rrr[4] ;
wire \wtaddr_rrr[3] ;
wire \wtaddr_rrr[2] ;
wire \wtaddr_rrr[1] ;
wire \wtaddr_rrr[0] ;
wire clk25M;
wire tms_pad_i;
wire tck_pad_i;
wire tdi_pad_i;
wire tdo_pad_o;
wire tms_i_c;
wire tck_i_c;
wire tdi_i_c;
wire tdo_o_c;
wire [9:0] control0;
wire gao_jtag_tck;
wire gao_jtag_reset;
wire run_test_idle_er1;
wire run_test_idle_er2;
wire shift_dr_capture_dr;
wire update_dr;
wire pause_dr;
wire enable_er1;
wire enable_er2;
wire gao_jtag_tdi;
wire tdo_er1;

IBUF tms_ibuf (
    .I(tms_pad_i),
    .O(tms_i_c)
);

IBUF tck_ibuf (
    .I(tck_pad_i),
    .O(tck_i_c)
);

IBUF tdi_ibuf (
    .I(tdi_pad_i),
    .O(tdi_i_c)
);

OBUF tdo_obuf (
    .I(tdo_o_c),
    .O(tdo_pad_o)
);

GW_JTAG  u_gw_jtag(
    .tms_pad_i(tms_i_c),
    .tck_pad_i(tck_i_c),
    .tdi_pad_i(tdi_i_c),
    .tdo_pad_o(tdo_o_c),
    .tck_o(gao_jtag_tck),
    .test_logic_reset_o(gao_jtag_reset),
    .run_test_idle_er1_o(run_test_idle_er1),
    .run_test_idle_er2_o(run_test_idle_er2),
    .shift_dr_capture_dr_o(shift_dr_capture_dr),
    .update_dr_o(update_dr),
    .pause_dr_o(pause_dr),
    .enable_er1_o(enable_er1),
    .enable_er2_o(enable_er2),
    .tdi_o(gao_jtag_tdi),
    .tdo_er1_i(tdo_er1),
    .tdo_er2_i(1'b0)
);

gw_con_top  u_icon_top(
    .tck_i(gao_jtag_tck),
    .tdi_i(gao_jtag_tdi),
    .tdo_o(tdo_er1),
    .rst_i(gao_jtag_reset),
    .control0(control0[9:0]),
    .enable_i(enable_er1),
    .shift_dr_capture_dr_i(shift_dr_capture_dr),
    .update_dr_i(update_dr)
);

ao_top_0  u_la0_top(
    .control(control0[9:0]),
    .trig0_i(sdbpflag),
    .data_i({sdbpflag,\wtaddr[9] ,\wtaddr[8] ,\wtaddr[7] ,\wtaddr[6] ,\wtaddr[5] ,\wtaddr[4] ,\wtaddr[3] ,\wtaddr[2] ,\wtaddr[1] ,\wtaddr[0] ,\wtdina[15] ,\wtdina[14] ,\wtdina[13] ,\wtdina[12] ,\wtdina[11] ,\wtdina[10] ,\wtdina[9] ,\wtdina[8] ,\wtdina[7] ,\wtdina[6] ,\wtdina[5] ,\wtdina[4] ,\wtdina[3] ,\wtdina[2] ,\wtdina[1] ,\wtdina[0] ,sdbp_r,\wtdina_rrr[15] ,\wtdina_rrr[14] ,\wtdina_rrr[13] ,\wtdina_rrr[12] ,\wtdina_rrr[11] ,\wtdina_rrr[10] ,\wtdina_rrr[9] ,\wtdina_rrr[8] ,\wtdina_rrr[7] ,\wtdina_rrr[6] ,\wtdina_rrr[5] ,\wtdina_rrr[4] ,\wtdina_rrr[3] ,\wtdina_rrr[2] ,\wtdina_rrr[1] ,\wtdina_rrr[0] ,\wtaddr_rrr[9] ,\wtaddr_rrr[8] ,\wtaddr_rrr[7] ,\wtaddr_rrr[6] ,\wtaddr_rrr[5] ,\wtaddr_rrr[4] ,\wtaddr_rrr[3] ,\wtaddr_rrr[2] ,\wtaddr_rrr[1] ,\wtaddr_rrr[0] }),
    .clk_i(clk25M)
);

endmodule
