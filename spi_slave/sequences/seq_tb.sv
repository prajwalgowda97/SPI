/*************************************************
File name:seq_tb.sv
Description:This module contains various sequences to be sent for test
**************************************************/
//seq_tb is derived from uvm_sequence base class

class seq_tb extends uvm_sequence#(seq_item_tb);
  //factory registration 
 `uvm_object_utils(seq_tb)
 //seq_item handle
  seq_item_tb seq_item_inst;

 //variable declartions for scenarios
  int scenario;
  bit rst_seq;
  bit ss_seq;
  bit [7:0]data_in_seq;
  bit mosi_seq;
  bit load_seq;
  bit rx_e_seq;
             
//constructor
  function new(string name = "base_seq");
    super.new(name);    
  endfunction
  
//task body   
  virtual task body();
    seq_item_inst = seq_item_tb::type_id::create("seq_item_inst");
    
    `uvm_info(get_name(),$sformatf("step 2 : inside sequence"),UVM_MEDIUM)

//scenario 1  -reset is zero	
	if(scenario == 1) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 1 "),UVM_MEDIUM)
	  repeat(5) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
                });  
	  end
	end 
	 

//scenario 2  -making all inputs zero
    if(scenario == 2) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 2 "),UVM_MEDIUM)
	  repeat(10) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
         seq_item_inst.data_in == data_in_seq;
         seq_item_inst.mosi == mosi_seq;
         seq_item_inst.ss == ss_seq;
         seq_item_inst.rx_e == rx_e_seq;
         seq_item_inst.load == load_seq;
                });  
	  end
	end 
    
//scenario 3 -reset is high and all inputs are randomized
    if(scenario == 3) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 3 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
                });  
	  end
	end 


//scenario 4  slave select is low
    if(scenario == 4) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 4 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
         seq_item_inst.ss == ss_seq;
                });  
	  end
	end 
//scenario 5 data_in taken with constant
    if(scenario == 5) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 5 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
         seq_item_inst.data_in == data_in_seq;
                });  
	  end
	end 
//scenario 6  data_in load
    if(scenario == 6) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 6 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
         seq_item_inst.load == load_seq;
         seq_item_inst.data_in == data_in_seq;
         seq_item_inst.ss == ss_seq;
                });  
	  end
	end 

//scenario 7  alternate data_in load
    if(scenario == 7) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 7 "),UVM_MEDIUM)
	  repeat(10) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
         seq_item_inst.load == load_seq;
         seq_item_inst.ss == ss_seq;
                });  
	  end
	end 

//scenario 8 random reset 
     if(scenario == 8) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 8 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {
         seq_item_inst.load == load_seq;
         seq_item_inst.data_in == data_in_seq;
         seq_item_inst.ss == ss_seq;
                });  
	  end
	end 

//scenario 9 transmission of data for random load
    if(scenario == 9) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 9 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
         //seq_item_inst.data_in == data_in_seq;
         seq_item_inst.rx_e == rx_e_seq;
                });  
	  end
	end 

//scenario 10 transmission of data_in load
    if(scenario == 10) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 10 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
         seq_item_inst.load == load_seq;
         seq_item_inst.data_in == data_in_seq;
         seq_item_inst.ss == ss_seq;
         seq_item_inst.rx_e == rx_e_seq;
                });  
	  end
	end 

//scenario 11 alternate data_in transmission 
    if(scenario == 11) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 11 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
         seq_item_inst.load == load_seq;
         seq_item_inst.ss == ss_seq;
         seq_item_inst.rx_e == rx_e_seq;
                });  
	  end
	end 

//scenario 12 reception of data for random load
     if(scenario == 12) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 12 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
         seq_item_inst.rx_e == rx_e_seq;
         seq_item_inst.ss == ss_seq;
                });  
	  end
	end

//scenario 13 reception of data_in load
     if(scenario == 13) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 13 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
         seq_item_inst.load == load_seq;
         seq_item_inst.data_in == data_in_seq;
         seq_item_inst.ss == ss_seq;
         seq_item_inst.rx_e == rx_e_seq;
                });  
	  end
	end 

//scenario 14 reception of alternate data_in
     if(scenario == 14) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 14 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
         seq_item_inst.load == load_seq;
         seq_item_inst.data_in == data_in_seq;
         seq_item_inst.ss == ss_seq;
         seq_item_inst.rx_e == rx_e_seq;
                });  
	  end
	end 

// scenario 15 randomization
     if(scenario == 15) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 15 "),UVM_MEDIUM)
	  repeat(20)
      begin
        `uvm_do(seq_item_inst);
      end
	end


    `uvm_info(get_name(),$sformatf("step 5 : inside sequence done"),UVM_MEDIUM)

  endtask
   
endclass
