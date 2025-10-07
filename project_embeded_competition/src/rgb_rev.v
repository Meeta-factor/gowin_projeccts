 // 因为HDMI给进来的数据有效仅为DE后[62-1215],故修改算法为该区间内取值
module rgb_rev (
	//system signals
	input						reset_n,
	input                       clock ,
	//user
	input						vs,
	input						hs,
	input						de,
    input                       rgb_clk,
    // input                       rgb_clkx2,
	input	       [15:0]       rgb_data,

    output reg                  data_done,
    output reg                  rd_valid_o,
    output reg     [9:0]        rd_cnt_o,
    output         [15:0]       data_max
);    

//reg                  de_valid ;
//reg                  vs_dly   ;
//reg                  de_xx_pos;


//wire reset_nx=1;
//reg de_validx;
//reg [15:0] rgb_de_cnt;


////////////////////////////////////////////
reg  vs_r;
reg  vs_rr;
reg  vs_p;
reg  vs_n;

reg  hs_r;
reg  hs_rr;
reg  hs_p;


reg  de_r;
reg  de_rr;
reg  de_rrr;
reg  de_rrrr;
reg  de_p;
reg  de_p_r;
reg  de_n;

reg [15:0] rgb_data_r;
reg [15:0] rgb_data_rr;
reg [15:0] rgb_data_rrr;

reg [19:0] cnt_valid;

reg [15:0] temp_max;
reg [15:0] data_test;
reg [10:0] cnt_de;
reg [10:0] cnt_de_x;

reg        temp_max_flag;
reg        temp_max_flag_r;
reg        temp_max_flag_rr;
reg        temp_max_flag_rrr;
wire       pos_temp_flag;
reg [5:0]  cnt_temp_flag;

reg [19:0] cnt_dede;
reg [7:0]  cnt_dedede;
reg deflag;
reg [7:0] decnt;

//reg [15:0] temp_max_x[0:755];  
reg [15:0] temp_max_x[0:23]; 
reg [15:0] data_temp;
    
reg        flag_de_x[0:359];
reg        flag_de_neg[0:14];
reg        flag_de_r[0:14];
reg        flag_de_rr[0:14];
reg        flag_de_pos[0:14];
reg        flag_de_valid[0:14];
//reg        flag_st_valid[0:14];
reg        flag_de_valid_r;
//reg        flag_st_valid_r;
reg        flag_de_valid_rr;
reg        flag_de_valid_neg;
reg [7:0]  cnt_data_o;
reg [7:0]  cnt_data_o_r;

//reg [5:0]  cnt_51;
//reg [5:0]  cnt_36;



always @(posedge rgb_clk or negedge reset_n)     //clk_1m
begin
    if(!reset_n)
    begin
		vs_r    <= 1'b0;
		vs_rr	<= 1'b0;
		vs_p	<= 1'b0;
        vs_n	<= 1'b0;

        hs_r    <= 1'b0;
		hs_rr	<= 1'b0;
		hs_p	<= 1'b0;
		
        de_r    <= 1'b0;
        de_rr	<= 1'b0;
        de_rrr	<= 1'b0;
        de_rrrr	<= 1'b0;
        de_p    <= 1'b0;
        de_n    <= 1'b0;
        de_p_r  <= 1'b0;

        rgb_data_r <= 'd0;
        rgb_data_rr <= 'd0;
        rgb_data_rrr <= 'd0;
    end
	else
	begin
		vs_r 	<= vs;
		vs_rr 	<= vs_r;		 
		vs_p	<= vs_r & (~vs_rr);
		vs_n	<= (~vs_r) & vs_rr;

        hs_r 	<= hs;
		hs_rr 	<= hs_r;		 
		hs_p	<= hs_r & (~hs_rr);

        de_r    <= de ;
        de_rr	<= de_r;
        de_rrr  <= de_rr;
        de_rrrr  <= de_rrr;
        de_p    <= de_r & (~de_rr);
        de_n    <= de_rr & (~de_r);

        de_p_r  <= de_p;

        rgb_data_r <= rgb_data;
        rgb_data_rr <= rgb_data_r;
        rgb_data_rrr <= rgb_data_rr;
	end
end


always @(posedge rgb_clk or negedge reset_n)     //
begin
    if(!reset_n)
    begin
        data_test <= 16'h0;
    end
    else if(de_rrr)begin
        data_test <= data_test + 1'b1; 
    end
end

/////////////////////////////////////////////////////////////////////////////////////

reg [15:0] temp_max_r;
always @(posedge rgb_clk or negedge reset_n)     //间隔采样更改
begin
    if(!reset_n)begin
        temp_max_r <= 16'h0;
        temp_max <= 16'h0;
    end
    else begin
        if(de_rrr)begin //1-960
            if(temp_max_r<= rgb_data_r)
                temp_max_r <= rgb_data_r;
            else 
                temp_max_r <= temp_max_r;
        if(de_n)begin
            temp_max_r <= 0;
        end
        else if(!deflag && cnt_dedede == 52) 
        begin
            temp_max <= temp_max_r;
            temp_max_r <= 16'h0;
        end
        else if (deflag && cnt_dedede ==53)
        begin
            temp_max <= temp_max_r;
            temp_max_r <= 16'h0;
        end
         // if(cnt_dedede == 47)
                // begin
                    // temp_max <= temp_max_r;
                    // temp_max_r <= 16'h0;
                // end
        end
    end
end


integer cc;
integer qq;
always @(posedge rgb_clk or negedge reset_n)     //
begin
    if(!reset_n)
    begin
        for(cc=0;cc<360;cc=cc+1)begin:init_cc
            temp_max_x[cc%24] <= 16'h0;
        end
    end
    else begin
        for(cc=0;cc <360;cc=cc+1)
        begin: grp_pp
            if(flag_de_x[cc]) begin
                if(temp_max >= temp_max_x[cc%24])
                    temp_max_x[cc%24] <= temp_max;
                else
                    temp_max_x[cc%24] <= temp_max_x[cc%24];
            end
        end

        for(qq=0;qq <24;qq=qq+1)
        begin: grp_qq
            if(flag_de_valid_neg) begin
                 temp_max_x[qq] <= 16'h0;
            end
        end
    end
end


integer xx;
//reg [15:0]  data_temp;
always @(posedge rgb_clk or negedge reset_n)     //
begin
    if(!reset_n)
    begin
         data_temp <= 16'h0;
    end
    else begin
         for(xx=0;xx<15;xx=xx+1)begin:grp_xx    
             if(flag_de_valid[xx])begin
//                data_temp <= temp_max_x[cnt_data_o + 24*xx];
                data_temp <= temp_max_x[cnt_data_o];
             end
         end
    end
end


///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

always @(posedge rgb_clk or negedge reset_n)     //间隔采样更改
begin
    if(!reset_n)
    begin
        temp_max_flag <= 1'b0;
    end
    else begin
        if((!deflag && cnt_dedede ==52 ) && de_rrr)
           temp_max_flag <= 1'b1;
        else if ((deflag && cnt_dedede ==53 ) && de_rrr)
           temp_max_flag <= 1'b1;
        // if(cnt_dedede == 47)
            // temp_max_flag <= 1'b1;
        else
            temp_max_flag <= 1'b0;
    end
end


always @(posedge rgb_clk or negedge reset_n)     //
begin
    if(!reset_n)
    begin
        temp_max_flag_r  <= 1'b0;
        temp_max_flag_rr <= 1'b0;
        temp_max_flag_rrr <= 1'b0;
    end
    else begin
        temp_max_flag_r  <= temp_max_flag;
        temp_max_flag_rr <= temp_max_flag_r;
        temp_max_flag_rrr <= temp_max_flag_rr;
    end
end


assign   pos_temp_flag = temp_max_flag_r & (~temp_max_flag_rr);
always @(posedge rgb_clk or negedge reset_n)     //
begin
    if(!reset_n)
    begin
        cnt_temp_flag <= 'd0;
    end
    else begin
        if(vs_p || de_rrrr == 0) 
            cnt_temp_flag <= 1'b0;
        else if(pos_temp_flag)
            cnt_temp_flag <= cnt_temp_flag + 1'b1;
    end
end

always @(posedge rgb_clk or negedge reset_n)     //间隔采样更改
begin
    if(!reset_n)
    begin
        cnt_dedede <= 'd0;
    end
    else if(vs_p || (de_rrr == 0) || (!deflag && cnt_dedede >=52) ||(deflag && cnt_dedede >=53) )begin
    //else if(vs_p || (de_rrr == 0) ||cnt_dedede == 47)begin
         cnt_dedede <= 'd0;
    end
    else if(de_rr)begin
         cnt_dedede <= cnt_dedede + 1'b1;
    end
end

always @(posedge rgb_clk or negedge reset_n)     //
begin
    if(!reset_n)
    begin
        decnt <= 'd0;
    end
    else if (decnt == 'd159)begin
        decnt <= 0;
    end
    else if (de_rrr)begin
    decnt <= decnt + 1'b1;
    end
      else if(vs_p || de_rrr == 0)begin
         decnt <= 'd0;
         
    end
end

always @(posedge rgb_clk or negedge reset_n)     //
begin
    if(!reset_n)
    begin
        deflag <= 'd0;
    end
    else if(decnt == 0)begin
        deflag <= 0;
    end     
    else if (decnt == 106)begin
        deflag <= 1;
    end
    else if(vs_p || de_rrr == 0)begin      
         deflag <= 'd0;
    end
end

always @(posedge rgb_clk or negedge reset_n)     //
begin
    if(!reset_n)
    begin
        cnt_dede <= 'd0;
    end
    else if(vs_p || de_rr == 0)begin
         cnt_dede <= 'd0;
    end
    else if(de_rr)begin
         cnt_dede <= cnt_dede + 1'b1;
    end
end


reg flag_de[0:20];
integer j;
always @(posedge rgb_clk or negedge reset_n)     //
begin
    if(!reset_n)begin
        for(j=0;j<15;j=j+1)
        begin:init1
            flag_de[j] <= 1'b0;
        end
    end
    else begin
        for(j=0;j<15;j=j+1)
        begin:grp1
            if(cnt_de_x>53*j && cnt_de_x<=53*(j+1))//场区间48改为53
            begin 
                flag_de[j] = 1'b1; 
            end
            else begin
                flag_de[j] = 1'b0;
            end
        end
    end
end

integer i;
always @(posedge rgb_clk or negedge reset_n)     //
begin
    if(!reset_n)begin
        for(i=0;i<15;i=i+1)
        begin:init_i
            flag_de_neg[i]   <= 1'b0;
            flag_de_r[i]     <= 1'b0;
            flag_de_rr[i]    <= 1'b0;
            flag_de_pos[i]    <= 1'b0;
//            flag_st_valid[i] <= 1'b0;
//            flag_st_valid_r  <= 1'b0;
            flag_de_valid[i] <= 1'b0;
            flag_de_valid_r  <= 1'b0;
            flag_de_valid_rr <= 1'b0;
            flag_de_valid_neg <= 1'b0;
            cnt_data_o   <= 6'd0;
            cnt_data_o_r <= 6'd0;
        end
    end
    else begin
        for(i=0;i<15;i=i+1)
        begin:grp_i
            flag_de_r[i]   <= flag_de[i];
            flag_de_rr[i]  <= flag_de_r[i];
            flag_de_pos[i] <= flag_de_r[i] &  (~flag_de_rr[i]);
            flag_de_neg[i] <= (~flag_de_r[i]) &  flag_de_rr[i];

            if(flag_de_neg[i]) begin
                flag_de_valid[i] <= 1'b1;
            end
            
            if(flag_de_valid[i])begin
                
                if(cnt_data_o>=23)
                    cnt_data_o <= 1'b0;
                else 
                    cnt_data_o <= cnt_data_o +1'b1;

                if(cnt_data_o==23)begin 
                    flag_de_valid[i] <= 1'b0;
                end
            end

        end

        flag_de_valid_r  <=  flag_de_valid[0]||flag_de_valid[1]||flag_de_valid[2]||flag_de_valid[3]||flag_de_valid[4]||flag_de_valid[5]||flag_de_valid[6]||flag_de_valid[7]||
                             flag_de_valid[8]||flag_de_valid[9]||flag_de_valid[10]||flag_de_valid[11]||flag_de_valid[12]||flag_de_valid[13]||flag_de_valid[14];
        flag_de_valid_rr  <= flag_de_valid_r;
        flag_de_valid_neg <= flag_de_valid_rr & (~flag_de_valid_r);

//        flag_st_valid_r     <= flag_de_pos[0]||flag_de_pos[1]||flag_de_pos[2]||flag_de_pos[3]||flag_de_pos[4]||flag_de_pos[5]||flag_de_pos[6]||flag_de_pos[7]||
//                             flag_de_pos[8]||flag_de_pos[9]||flag_de_pos[10]||flag_de_pos[11]||flag_de_pos[12]||flag_de_pos[13]||flag_de_pos[14]||flag_de_pos[15]||
//                             flag_de_pos[16]||flag_de_pos[17]||flag_de_pos[18]||flag_de_pos[19]||flag_de_pos[20];

        cnt_data_o_r     <=  cnt_data_o;
    end
end


integer mm;
integer nn;
always @(posedge rgb_clk or negedge reset_n)     //一帧数据分成360份，每份行24列15，flag_de_x出现的位置在每份的坐标点上
begin
    if(!reset_n)begin
        for(mm=0;mm<360;mm=mm+1)
        begin:init_flag
            flag_de_x[mm] <= 1'b0;
        end
    end
    else begin
       for(nn=0;nn<24;nn=nn+1)begin:grp_nn0
           if(cnt_temp_flag == nn)
                flag_de_x[nn+24*0] <= temp_max_flag & flag_de[0];
       end

       for(nn=0;nn<24;nn=nn+1)begin:grp_nn1
           if(cnt_temp_flag == nn)
                flag_de_x[nn+24*1] <= temp_max_flag & flag_de[1]; 
       end 

       for(nn=0;nn<24;nn=nn+1)begin:grp_nn2
           if(cnt_temp_flag == nn)
                flag_de_x[nn+24*2] <= temp_max_flag & flag_de[2];
       end 

       for(nn=0;nn<24;nn=nn+1)begin:grp_nn3
           if(cnt_temp_flag == nn)
                flag_de_x[nn+24*3] <= temp_max_flag & flag_de[3];
       end

       for(nn=0;nn<24;nn=nn+1)begin:grp_nn4
           if(cnt_temp_flag === nn)
                flag_de_x[nn+24*4] <= temp_max_flag & flag_de[4]; 
       end 

       for(nn=0;nn<24;nn=nn+1)begin:grp_nn5
           if(cnt_temp_flag == nn)
                flag_de_x[nn+24*5] <= temp_max_flag & flag_de[5];
       end 

       for(nn=0;nn<24;nn=nn+1)begin:grp_nn6
           if(cnt_temp_flag == nn)
                flag_de_x[nn+24*6] <= temp_max_flag & flag_de[6];
       end

       for(nn=0;nn<24;nn=nn+1)begin:grp_nn7
           if(cnt_temp_flag == nn)
                flag_de_x[nn+24*7] <= temp_max_flag & flag_de[7]; 
       end 

       for(nn=0;nn<24;nn=nn+1)begin:grp_nn8
           if(cnt_temp_flag == nn)
                flag_de_x[nn+24*8] <= temp_max_flag & flag_de[8];
       end 

       for(nn=0;nn<24;nn=nn+1)begin:grp_nn9
           if(cnt_temp_flag == nn)
                flag_de_x[nn+24*9] <= temp_max_flag & flag_de[9];
       end

       for(nn=0;nn<24;nn=nn+1)begin:grp_nn10
           if(cnt_temp_flag == nn)
                flag_de_x[nn+24*10] <= temp_max_flag & flag_de[10]; 
       end 

       for(nn=0;nn<24;nn=nn+1)begin:grp_nn11
           if(cnt_temp_flag == nn)
                flag_de_x[nn+24*11] <= temp_max_flag & flag_de[11];
       end 

      for(nn=0;nn<24;nn=nn+1)begin:grp_nn12
           if(cnt_temp_flag == nn)
                flag_de_x[nn+24*12] <= temp_max_flag & flag_de[12]; 
       end 

       for(nn=0;nn<24;nn=nn+1)begin:grp_nn13
           if(cnt_temp_flag == nn)
                flag_de_x[nn+24*13] <= temp_max_flag & flag_de[13];
       end 

       for(nn=0;nn<24;nn=nn+1)begin:grp_nn14
           if(cnt_temp_flag == nn)
                flag_de_x[nn+24*14] <= temp_max_flag & flag_de[14];
       end
    end
end
                                                                                                                                                                                                       

reg [7:0] done_cnt;

always @(posedge rgb_clk or negedge reset_n) //
begin
if(!reset_n)
begin
data_done <= 1'b0;
 end
else begin
if(de_n && (cnt_valid == 1023999))//1280*720=921600改为1280*800-1=1,023,999
 data_done <= 1'b1;
else if (done_cnt == 69)
begin
data_done <= 0;
end
end
end

always @(posedge rgb_clk or negedge reset_n) 
begin
if(!reset_n)
begin
done_cnt <= 1'b0;
 end
else if(data_done) begin
done_cnt <= done_cnt + 1;
end
else if (done_cnt <= 70)begin
done_cnt <= 0;
end
end



reg [9:0] rd_cnt;
reg rd_valid;
always @(posedge clock or negedge reset_n)     //
begin
    if(!reset_n)
    begin
         rd_cnt <= 10'd0;
    end
    else begin
         if(rd_cnt>=360)
            rd_cnt <= 10'd0;
         else if(rd_valid)
            rd_cnt <= rd_cnt + 1'b1;
    end
end

always @(posedge clock or negedge reset_n)     //
begin
    if(!reset_n)
    begin
         rd_valid <= 1'b0;
    end
    else begin
         if(rd_cnt>=360)
            rd_valid <= 1'b0;
         else if(data_done)
            rd_valid <= 1'b1;
    end
end

FIFO_HS_Top FIFO_HS_Top_inst(
		.Data(data_temp), //input [15:0] Data
		.WrClk(rgb_clk), //input WrClk
		.RdClk(clock), //input RdClk
		.WrEn(flag_de_valid_r), //input WrEn
		.RdEn(rd_valid), //input RdEn
		.Q(data_max), //output [15:0] Q
		.Empty( ), //output Empty
		.Full( ) //output Full
	);

always @(posedge rgb_clk or negedge reset_n)     //
begin
    if(!reset_n)
    begin
         rd_valid_o <= 1'b0;
    end
    else begin
         rd_valid_o <= rd_valid;
    end
end

always @(posedge rgb_clk or negedge reset_n)     //
begin
    if(!reset_n)
    begin
         rd_cnt_o <= 16'h0;
    end
    else begin
         rd_cnt_o <= rd_cnt;
    end
end



/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//de 计数
reg [10:0] cnt_hs;
always @(posedge rgb_clk or negedge reset_n)     //
begin
    if(!reset_n)
    begin
        cnt_hs <= 'd0;
    end
    else if(vs_p)begin
         cnt_hs <= 'd0;
    end
    else if(hs_p)begin
         cnt_hs <= cnt_hs + 1'b1;
    end
end

//de 计数

always @(posedge rgb_clk or negedge reset_n)     //
begin
    if(!reset_n)
    begin
        cnt_de <= 'd0;
    end
    else if(vs_p || vs_n)begin
         cnt_de <= 'd0;
    end
    else if(de_p)begin
         cnt_de <= cnt_de + 1'b1;
    end
end

always @(posedge rgb_clk or negedge reset_n)     //
begin
    if(!reset_n)
         cnt_de_x <= 'd0;
    else if(vs_n)
         cnt_de_x <= 'd0;
    else if(de_p_r && cnt_de==1)
         cnt_de_x <= 1'b1;
    else if(de_n)
         cnt_de_x <= cnt_de_x + 1'b1;
end


always @(posedge rgb_clk or negedge reset_n)     //
begin
    if(!reset_n)
    begin
        cnt_valid <= 'd0;
    end
    else if(vs_p || vs_n)begin
         cnt_valid <= 'd0;
    end
    else if(de_rrr && (cnt_de > 0))begin
         cnt_valid <= cnt_valid + 1'b1;
    end
    else begin
       cnt_valid <= cnt_valid;
    end
end

endmodule