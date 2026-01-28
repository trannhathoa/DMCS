scheduler FIFO(){
 data{collection ready with fifo;}
 event handler{
  select_process(process p){get process from ready to run;}
  new_process(process target){move target to ready;}
 }
}
