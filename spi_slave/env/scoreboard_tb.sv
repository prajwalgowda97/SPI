`uvm_analysis_imp_decl (_con1)


class scoreboard_tb extends uvm_scoreboard;
//factory registration
  `uvm_component_utils(scoreboard_tb)

//TLM analysis port :to receive transacton from monitor  
  static uvm_analysis_imp_con1 #(seq_item_tb,scoreboard_tb) sb_port_con1;
  
  //scoreboard outputs
  
    bit       sb_miso;
    bit  [7:0]sb_data_out;
    bit       sb_tx_done; 
    bit       sb_rx_done;

  //internal variables  
    bit       miso_q;
    bit       mosi_d;
    bit       load_delay;
    bit       load_edge;
    bit       empty;
    bit  [7:0]sr;
    bit  [2:0]rx_count;
    bit  [2:0]tx_count;
	
//constructor   
  function new (string name = "scoreboard", uvm_component parent = null);
    super.new (name, parent);
  endfunction

//build phase
  function void build_phase (uvm_phase phase);
    sb_port_con1	 = new("sb_port_con1", this);
  endfunction

//write function
virtual function void write_con1 (input seq_item_tb seq_item_inst);
     		    
     sb_miso=miso_q;
     mosi_d=seq_item_inst.mosi;

    if(!seq_item_inst.rst) 
    begin
      	sr=0;
        rx_count<=3'd0;
        empty<=1'b1;
    end
    else 
    begin 
           if(!seq_item_inst.ss)
           begin
               if(load_edge)
               begin
                sr<=seq_item_inst.data_in;
                rx_count<=3'd0;
                empty<=1'b0;
              end
              else
              begin
                 if(!empty)
                 begin
        	        sr<={sr[6:0],mosi_d};
                    rx_count<=rx_count+3'd1;
                    if(rx_count==3'd7)
                        empty<=1'd1;
                    else
                        empty<=empty;
                 end
                 else
                 begin
                    rx_count<=3'd0;
                 end
      	      end
          end
          else
          begin
               rx_count<=3'd0;
               empty<=1'd1;
          end
    end
  

    if(!seq_item_inst.rst) 
    begin
    	miso_q<=1'b0;
        tx_count<=3'd0;
    end
    else 
    begin 
         if(!seq_item_inst.ss && !empty) 
         begin
        	miso_q<=sr[7];
            tx_count<=tx_count+3'd1;
      	 end
      	else 
        begin
          	miso_q<=1'b0;
            tx_count<=3'd0;
      	end
    end
 
  
    	if(!seq_item_inst.rst) 
        begin
    		sb_rx_done<=1'b0;
    	end
      	else 
        begin
        	if(!seq_item_inst.ss) 
            begin
                    if(rx_count==3'd7) 
                    begin
                  	    sb_rx_done<=1'b1;
                    end
                    else
                    begin
                         sb_rx_done<=1'b0;
                    end
             end
     		 else 
             begin
                    sb_rx_done<=1'b0;
     	     end
       	end
   

    if(!seq_item_inst.rst)
    begin
        sb_data_out=8'd0;
    end
    else
    begin
        if(sb_rx_done && !seq_item_inst.rx_e)
        begin
            sb_data_out<=sr;
        end
        else
        begin
            sb_data_out<=sb_data_out;
        end
    end


    if(!seq_item_inst.rst) 
    begin
        sb_tx_done<=1'b0;
    end
   else 
   begin
    if(seq_item_inst.ss) 
    begin
        sb_tx_done<=3'd0;
    end
    else 
    begin
        if(tx_count==3'd7)
            sb_tx_done<=1'b1;
        else
            sb_tx_done<=1'b0;
    end
   end
  

    if(!seq_item_inst.rst)
    begin
        load_delay<=1'b0;
        load_edge<=1'b0;
    end
    else
    begin
        load_delay<=seq_item_inst.load;
        load_edge<=seq_item_inst.load & (~load_delay);
    end

 



// comparision of DUT value with scoreboard calculated data out 
	  if( sb_data_out == seq_item_inst.data_out) // scoreboard vs RTL signal
	   	    `uvm_info(get_name(),$sformatf("pass,reset=%d, sb_data_out=%d, rtl_data_out = %d",seq_item_inst.rst,sb_data_out,seq_item_inst.data_out),UVM_MEDIUM)
	    else
	     	`uvm_error(get_name(),$sformatf("fail,reset=%d, sb_data_out=%d, rtl_data_out = %d",seq_item_inst.rst,sb_data_out,seq_item_inst.data_out))
	
 
        	
  endfunction
  
endclass

