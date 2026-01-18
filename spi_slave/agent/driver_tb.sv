/*************************************************
File name:driver_tb.sv
Description: This module receives the stimulus from 
seq_item -> sequence -> sequencer and drives on interface signals to DUT
**************************************************/

//driver_tb is derived from uvm_driver base class
class driver_tb extends uvm_driver #(seq_item_tb);
  `uvm_component_utils(driver_tb)//factory registration

  virtual interface_tb interface_inst;//virtual interface handle
          seq_item_tb seq_item_inst;//seq item handle

//constructor
  function new (string name = "driver_tb", uvm_component parent);
    super.new(name, parent);
  endfunction
  
//build phase
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
	
// Interface : to sample all the signal values of the DUT	
    if(!uvm_config_db#(virtual interface_tb)::get(this,"","INTERFACE_INST_DB",interface_inst))
    `uvm_fatal(get_name(),$sformatf("driver: uvm_config_db get failed: INTERFACE_INST_DB\n")) 	   
  endfunction
 //variable for calculating wait cycles
  int wait_time;

//run phase
  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);

      interface_inst.rst  = 1'b0;
      repeat(2)
      begin
      @(negedge interface_inst.s_clk);
      interface_inst.rst  = 1'b1;
      end
     
	// taking seq_item from sequence and driving on interface -----------------
	forever
	begin
	
      seq_item_port.get_next_item(seq_item_inst);
	  
	  `uvm_info(get_name(),$sformatf("step 3 : inside driver - run phase "),UVM_MEDIUM)
      @(negedge interface_inst.s_clk);
	  // sequence item to interface -> this will reach RTL
      interface_inst.rst  = seq_item_inst.rst;
      interface_inst.mosi = seq_item_inst.mosi;
      interface_inst.ss   = seq_item_inst.ss;
      interface_inst.rx_e = seq_item_inst.rx_e;
      interface_inst.load = seq_item_inst.load;
      interface_inst.data_in  = seq_item_inst.data_in;

    //   @(negedge interface_inst.s_clk);

      wait_time <= $urandom_range(8,10);
	  repeat(wait_time)@(negedge interface_inst.s_clk);
      `uvm_info(get_name(),$sformatf("step 4 : inside driver - run phase - done"),UVM_MEDIUM)
      
      seq_item_port.item_done();
	
	end
	
  endtask

endclass

