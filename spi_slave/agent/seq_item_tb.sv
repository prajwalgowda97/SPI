/*************************************************
File name:seq_item_tb.sv
Description: This module contains Inputs to be randomized 
and constraints if any.
**************************************************/

//seq_item_tb is derived from uvm_sequence_item base class
class seq_item_tb extends uvm_sequence_item;

   //INPUTS--------------------------
   rand logic  		        rst		 ;
   rand logic   [7:0]       data_in	 ;
   rand logic   	        mosi     ;
   rand logic   	        ss       ; 
   rand logic  	 	        rx_e     ;
   rand logic   	        load	 ;	  
   //outputs................................
   logic  [7:0]       data_out	;
   logic              miso   	;
   logic  	          rx_done	; 
   logic  	          tx_done   ;



  function new(string name="seq_item_tb");
    super.new(name);
	// if you want any logic during creation of the object
  endfunction
  
   //factory registration
  `uvm_object_utils_begin(seq_item_tb)
  `uvm_field_int(rst ,UVM_ALL_ON)
  `uvm_field_int(data_in ,UVM_ALL_ON)
  `uvm_field_int(mosi ,UVM_ALL_ON)
  `uvm_field_int(ss ,UVM_ALL_ON)
  `uvm_field_int(rx_e ,UVM_ALL_ON)
  `uvm_field_int(load ,UVM_ALL_ON)
  `uvm_field_int(data_out ,UVM_ALL_ON)
  `uvm_field_int(miso ,UVM_ALL_ON)
  `uvm_field_int(rx_done ,UVM_ALL_ON)
  `uvm_field_int(tx_done ,UVM_ALL_ON)
  `uvm_object_utils_end

endclass
