interface apb_if(input clk);

    	bit         presetn;      // Active-Low Reset
    	bit         psel;         // Peripheral Select
    	bit         penable;      // Enable signal
    	bit [31:0]  paddr;        // Address bus
    	bit         pwrite;       // Write direction signal
    	bit [31:0]  pwdata;       // Write data bus
    	//bit [2:0]   pprot;        // Protection type
    	//bit [3:0]   pstrb;        // Write strobes for byte enable
    	bit  [31:0] prdata;       // Read data bus
    	bit          pready;       // Ready signal
    	bit          pslverr;      // Error signal


	clocking wr_drv_cb@(posedge clk);
		default input #1 output #1;
		//output presetn;
		output pwrite;
		inout penable;//inout - output
		output paddr;
		output pwdata;
		output psel;
		//output pstrb;
		//output pprot;
		input pready;
		input prdata; // idk about this
	endclocking

	clocking wr_mon_cb@(posedge clk);
		default input #1 output #1;
		input pwrite;
		input penable;
		input paddr;
		input pwdata;
		input psel;
		//input pstrb;
		//input pprot;
		input pready;
		input prdata;
		input pslverr;
	endclocking

	clocking rd_drv_cb@(posedge clk);
		default input #1 output #1;
		input pwrite;
		input penable;
		input paddr;
		input pwdata;
		input psel;
		output pready;
		inout prdata;
		output pslverr;
	endclocking

	clocking rd_mon_cb@(posedge clk);
		default input #1 output #1;
		input pwrite;
		input penable;
		input paddr;
		input pwdata;
		input psel;
		input pready;
		input prdata;
		input pslverr;
	endclocking

	modport WR_DRV_MP (clocking wr_drv_cb);

	modport WR_MON_MP (clocking wr_mon_cb);

	modport RD_DRV_MP (clocking rd_drv_cb);
	
	modport RD_MON_MP (clocking rd_mon_cb);


endinterface
