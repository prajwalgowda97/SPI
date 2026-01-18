
class coverage_tb extends uvm_subscriber #(seq_item_tb);
    
  `uvm_component_utils(coverage_tb) //factory registration
  
  seq_item_tb pkt;
  //inputs
      bit     s_clk;
      bit     rst;
      bit     ss;
      bit     mosi;
      bit [7:0]data_in;
      bit     rx_e;
      bit     load;
      
 //outputs

      bit     miso;
      bit [7:0]data_out;
      bit     tx_done; 
      bit     rx_done; 
  
    
  // Covergroup 
  covergroup covgroup_spi_slave;
        
     RST : coverpoint rst  //1 bit
    { bins bin_value_0 = {0};
      bins bin_value_1 = {1};
    } 
       
     LOAD : coverpoint load  //1 bit
    { bins bin_value_0 = {0};
      bins bin_value_1 = {1};
    } 

     RX_E : coverpoint rx_e  //1 bit
    { bins bin_value_0 = {0};
      bins bin_value_1 = {1};
    } 

     MOSI : coverpoint mosi  //1 bit
    { bins bin_value_0 = {0};
      bins bin_value_1 = {1};
    } 

     SS : coverpoint ss  //1 bit
    { bins bin_value_0 = {0};
      bins bin_value_1 = {1};
    } 


     DATA_IN : coverpoint data_in  //8 bit
    { bins bin_0 = {[0:15]};
      bins bin_1 = {[16:31]};
      bins bin_2 = {[32:47]};
      bins bin_3 = {[48:63]};
      bins bin_4 = {[64:112]};
      bins bin_5 = {[113:127],[128:181]};
      bins bin_6 = {[182:220],[221:225]};
    }

     MISO : coverpoint miso  //1 bit
    { bins bin_value_0 = {0};
      bins bin_value_1 = {1};
    }

     RX_DONE : coverpoint rx_done  //1 bit
    { bins bin_value_0 = {0};
      bins bin_value_1 = {1};
    } 

     TX_DONE : coverpoint tx_done  //1 bit
    { bins bin_value_0 = {0};
      bins bin_value_1 = {1};
    } 

     DATA_OUT : coverpoint data_out  //8 bit
    { bins bin_0 = {[0:15]};
      ignore_bins bin_1 = {[16:31]};
      ignore_bins bin_2 = {[32:47]};
      ignore_bins bin_3 = {[33:63]};
      ignore_bins bin_4 = {[64:79],[80:181]};  
      bins bin_5 = {[182:220],[221:255]};

    } 

     CROSS_COVERAGE: cross LOAD,MISO,DATA_IN;
  endgroup

  //constructor
  function new(string name, uvm_component parent);
    super.new(name,parent);
    covgroup_spi_slave = new();
  endfunction 

    
  virtual function void write(input seq_item_tb t);
       rst = t.rst;
       load = t.load;
       ss = t.ss;
       rx_e = t.rx_e;
       mosi = t.mosi;
       data_in = t.data_in;
       miso = t.miso;
       rx_done = t.rx_done;
       tx_done = t.tx_done; 
       data_out = t.data_out;

      covgroup_spi_slave.sample(); 
      
  endfunction 
endclass

