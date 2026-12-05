`default_nettype tt_um_servo_controller

module tt_um_servo_controller (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

    assign uio_out = 8'b0000_0000;
    assign uio_oe  = 8'b0000_0000;

    reg [14:0] period_counter;
    wire [10:0] pulse_width;
    wire [7:0] clamped_in = (ui_in > 8'd250) ? 8'd250 : ui_in;
    
    assign pulse_width = 11'd1000 + ({3'b000, clamped_in} << 2);

    always @(posedge clk) begin
        if (!rst_n) begin
            period_counter <= 15'd0;
        end else if (ena) begin
            if (period_counter >= 15'd19999)
                period_counter <= 15'd0;
            else
                period_counter <= period_counter + 15'd1;
        end
    end

    reg pwm_reg;
    always @(posedge clk) begin
        if (!rst_n)
            pwm_reg <= 1'b0;
        else
            pwm_reg <= (period_counter < {4'd0, pulse_width}) ? 1'b1 : 1'b0;
    end

    assign uo_out[0]   = pwm_reg;
    assign uo_out[1]   = (period_counter == 15'd0);
    assign uo_out[7:2] = 6'b000000;

    // ป้องกัน Warning เรื่องขาไม่ได้ใช้งาน
    wire _unused = &{uio_in, 1'b0};

endmodule
