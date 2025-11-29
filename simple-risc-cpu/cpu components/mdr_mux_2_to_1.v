module mdr_mux_2_to_1 (
    output reg [31:0] out,            
    input wire read,                    
    input wire [31:0] from_bus,        
    input wire [31:0] from_mem_chip		
);
	always @(*) begin
		if (read)
			out <= from_mem_chip;
		else
			out <= from_bus;
	end

endmodule