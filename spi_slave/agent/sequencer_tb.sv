/*************************************************************************
File name:sequencer_tb.sv
Description: This module acts as a sequencer is a mediator who establishes 
a connection between sequence and driver via handshaking
**************************************************************************/

//sequencer_tb is derived from uvm_sequencer base class
class sequencer_tb extends uvm_sequencer#(seq_item_tb);
//factory registration
  `uvm_component_utils(sequencer_tb) 
  
//constructor
  function new(string name = "sequencer_tb", uvm_component parent);
    super.new(name,parent);     
  endfunction 
  
endclass
