void main() {
  Map<String,double> items ={'Glass':50,'watch':20,'Ganoara': 60};
printReceipt(items:items);
}
void printReceipt({required
Map<String, double> items, double discount = 0}){
  for(var e  in items.entries ){
    print({'${e.key} '});
  }
}

