/********************************************************************************
File name:verif_top.sv
Description: This is the top most module in the tetbench
This module has: RTL instance, Interface instance, UVM - run_test, wave dump etc;
********************************************************************************/

module verif_top;

        // UVM package
        import uvm_pkg::*;
        `include "uvm_macros.svh"
        
		// TB package
        import pkg::*;

        // input clock_generation ------------------------------------------------------------------------------
           logic s_clk;                                    // clock declaration
           int timeperiod = $urandom_range(10,50);       //random timeperiod calculation
           int dutycycle  = $urandom_range (40,60);      //random dutycycle calculation
           int on_time    = (timeperiod*dutycycle)/100;  //ton calculation
           int off_time   = timeperiod - on_time;        //toff calculation
 
           initial
              begin
                s_clk = 0;
                 forever
                 begin
                   #off_time s_clk = 1;  
                   #on_time s_clk  = 0;
                 end
              end
  
   
        // interface instance
        interface_tb interface_inst(s_clk);
       

        // UVM_test ---------------------------------------------------------------------------------------
        initial begin
                uvm_config_db#(virtual interface_tb)::set(uvm_root::get(),"*","INTERFACE_INST_DB", interface_inst);
                
				//run_test();// start point - UVM   this is a task, coded inside UVM library
				 run_test("base_test");
        end

        // wave_dump ----------------------------------------------------------------------------------------
        initial begin 
                      $shm_open("wave.shm");
                      $shm_probe("ACTMF");
                       end

        

        //  RTL instance ---------------------------------------------------------------------------------------
        spi_slave  DUT (
		                    // inputs
                            .s_clk		(interface_inst.s_clk),
							.rst		(interface_inst.rst),
							.data_in    (interface_inst.data_in),
                            .mosi       (interface_inst.mosi),
                            .ss         (interface_inst.ss),
                            .rx_e   	(interface_inst.rx_e),
                            .load   	(interface_inst.load),
                           
  							// outputs   
							.data_out  	(interface_inst.data_out),
                            .miso       (interface_inst.miso),
                            .rx_done    (interface_inst.rx_done),
                            .tx_done  	(interface_inst.tx_done)
                     		        );  
        
endmodule

