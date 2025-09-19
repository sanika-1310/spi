module spi_master (
    input wire clk,
    input wire rst_n,
    input wire start,
    input wire [7:0] data_in,
    output reg [7:0] data_out,
    output reg done,
    output reg sclk,
    output reg mosi,
    input wire miso,
    output reg ss
);

parameter IDLE     = 2'b00;
parameter LOAD     = 2'b01;
parameter TRANSFER = 2'b10;
parameter DONE     = 2'b11;

reg [2:0] bit_cnt;
reg [7:0] shift_reg_out;
reg [7:0] shift_reg_in;
reg [1:0] state, next_state;
reg clk_div;

// Clock divider (for sclk)
always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        clk_div <= 0;
    else if (state == TRANSFER)
        clk_div <= ~clk_div;
    else
        clk_div <= 0;
end

// FSM state transitions
always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        state <= IDLE;
    else
        state <= next_state;
end

// FSM next state logic
always @(*) begin
    case (state)
        IDLE:     next_state = start ? LOAD : IDLE;
        LOAD:     next_state = TRANSFER;
      TRANSFER: next_state = (bit_cnt == 3'd7 && clk_div == 1'b1) ? DONE : TRANSFER;
        DONE:     next_state = IDLE;
        default:  next_state = IDLE;
    endcase
end

// Output & control logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        sclk          <= 1;  // Clock idles high (Mode 3)
        ss            <= 1;
        done          <= 0;
        bit_cnt       <= 0;
        shift_reg_out <= 0;
        shift_reg_in  <= 0;
        mosi          <= 0;
        data_out      <= 0;
    end else begin
        case (state)
            IDLE: begin
                sclk     <= 1;
                ss       <= 1;
                done     <= 0;
                bit_cnt  <= 0;
                mosi     <= 0;
            end
            LOAD: begin
                ss            <= 0;
                shift_reg_out <= data_in;
                shift_reg_in  <= 0;
                bit_cnt       <= 0;
                done          <= 0;
            end
          
            TRANSFER: begin
             ss <= 0;
             if (clk_div == 1'b0) begin // Falling edge of sclk
                mosi <= shift_reg_out[7];  // Send MSB
             end
              else begin // Rising edge of sclk
              shift_reg_out <= {shift_reg_out[6:0], 1'b0};
                shift_reg_in  <= {shift_reg_in[6:0], mosi}; // Sample MISO
              bit_cnt <= bit_cnt + 1;
             end
             sclk <= clk_div;
             end

            DONE: begin
                ss       <= 1;
                sclk     <= 1;
                done     <= 1;
                data_out <= shift_reg_in;
            end
        endcase
    end
end

endmodule

