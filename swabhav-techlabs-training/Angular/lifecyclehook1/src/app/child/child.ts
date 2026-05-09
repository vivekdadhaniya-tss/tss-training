import { Component, Input } from '@angular/core';

@Component({
  selector: 'app-child',
  standalone: false,
  templateUrl: './child.html',
  styleUrl: './child.css',
})
export class Child {

  @Input() comingData=""

  constructor() { 
    console.log("Child Constructor ", this.comingData);
  }

  ngOnInit() {
    console.log("Child ngOnInit() ", this.comingData);
    
  }
}
