module cache_controller(

input clk,
input reset,
input chip_enable,
input write_enable,
input way_select,
input set,

input [3:0] tag,
input [31:0] data_in,

output reg [31:0] data_out,
output reg hit,
output reg miss,
output reg valid
);


wire [36:0] way0_data;
wire [36:0] way1_data;

reg read_pending;
reg [3:0] tag_reg;


// WAY0 SRAM

single_port_sram WAY0(

    .clk(clk),
    .reset(reset),

    .chip_enable(chip_enable),

    .write_enable(write_enable && !way_select),

    .read_enable(chip_enable && !write_enable),

    .address(set),

    .data_in({1'b1,tag,data_in}),

    .data_out(way0_data)

);


// WAY1 SRAM

single_port_sram WAY1(

    .clk(clk),
    .reset(reset),

    .chip_enable(chip_enable),

    .write_enable(write_enable && way_select),

    .read_enable(chip_enable && !write_enable),

    .address(set),

    .data_in({1'b1,tag,data_in}),

    .data_out(way1_data)

);



always @(posedge clk)
begin

    if(reset)
    begin

        data_out <= 32'b0;

        hit <= 0;
        miss <= 0;
        valid <= 0;

        read_pending <= 0;
        tag_reg <= 0;

    end


    else
    begin


        // READ REQUEST CLOCK

        if(chip_enable && !write_enable && !read_pending)
        begin

            read_pending <= 1'b1;
            tag_reg <= tag;

            hit <= 0;
            miss <= 0;
            valid <= 0;

        end


        // COMPARE CLOCK

        else if(read_pending)
        begin

            if(way0_data[36] &&
              (way0_data[35:32] == tag_reg))
            begin

                data_out <= way0_data[31:0];

                hit <= 1;
                miss <= 0;
                valid <= 1;

            end


            else if(way1_data[36] &&
                   (way1_data[35:32] == tag_reg))
            begin

                data_out <= way1_data[31:0];

                hit <= 1;
                miss <= 0;
                valid <= 1;

            end


            else
            begin

                data_out <= 32'b0;

                hit <= 0;
                miss <= 1;
                valid <= 0;

            end


            read_pending <= 0;

        end


        else
        begin

            hit <= 0;
            miss <= 0;
            valid <= 0;

        end


    end

end

endmodule
