module sync_fifo #(
    parameter DATA_WIDTH = 8,
    parameter FIFO_DEPTH = 4
) (
    input wire clk,
    input wire rst,
    input wire wr_en,
    input wire rd_en,
    input wire [DATA_WIDTH-1:0] data_in,
    output reg [DATA_WIDTH-1:0] data_out,
    output wire full,
    output wire empty
);
// FIFO memory
localparam ADDR_WIDTH = $clog2(FIFO_DEPTH);
localparam PTR_WIDTH  = ADDR_WIDTH + 1;

reg [DATA_WIDTH-1:0] mem [0:FIFO_DEPTH-1];

// Read and write pointers
reg [PTR_WIDTH-1:0] wr_ptr;
reg [PTR_WIDTH-1:0] rd_ptr;
// FIFO status flags
assign empty = (wr_ptr == rd_ptr);

assign full = 
    (wr_ptr[ADDR_WIDTH-1:0] == rd_ptr[ADDR_WIDTH-1:0]) &&
    (wr_ptr[PTR_WIDTH-1] != rd_ptr[PTR_WIDTH-1]);
    // FIFO read and write operations
always @(posedge clk) begin
    if (rst) begin
        wr_ptr <= 0;
        rd_ptr <= 0;
        data_out <= 0;
    end
    else begin
        // Write operation
        if (wr_en && !full) begin
            mem[wr_ptr[ADDR_WIDTH-1:0]] <= data_in;
            wr_ptr <= wr_ptr + 1'b1;
        end

        // Read operation
        if (rd_en && !empty) begin
            data_out <= mem[rd_ptr[ADDR_WIDTH-1:0]];
            rd_ptr <= rd_ptr + 1'b1;
        end
    end
end

endmodule
