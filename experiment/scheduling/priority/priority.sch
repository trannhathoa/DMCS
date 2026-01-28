scheduler priority(){
 data{
  collection readyQueue using priorityOrdering;
 }
 event handler{
  select_process(process p){
   get process from readyQueue to run;
  }
  new_process(process target){
   move target to readyQueue;
   if (!running_process.isNull()){
    if (target.priority > running_process.priority){
     move running_process to readyQueue; //preempted
    }
   }
  }
 }
}
comparator{
 variable{int x;}
 comparetype priorityOrdering(process new_process, old_process){
  x = (new_process.priority - old_process.priority);
  if (x>0) return greater;
  else if (x==0) return equal; else return less;
 }
}
