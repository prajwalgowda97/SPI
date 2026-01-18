/*************************************************
File name:interface_tb.sv
Description: This module contains the interface construct 
is used to connect the design and testbench.
**************************************************/
interface interface_tb (input logic s_clk);

  //inputs--------------------------
   logic  		       rst		 ;
   logic   [7:0]       data_in   ;
   logic         	   mosi 	 ;
   logic   	           ss        ;
   logic   	           rx_e 	 ; 
   logic  	 	       load 	 ;
  
 //outputs................................
   logic  [7:0]       data_out   ;
   logic              miso       ;
   logic        	  rx_done    ;
   logic  	          tx_done    ;
             
endinterface

