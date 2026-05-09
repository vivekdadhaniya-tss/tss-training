import { Component, EventEmitter, Output } from '@angular/core';

@Component({
  selector: 'app-child',
  standalone: false,
  templateUrl: './child.html',
  styleUrl: './child.css',
})
export class Child {
  playerName=''

  @Output() 
  sendNameEvent: EventEmitter<string>=new EventEmitter();
  sendData() {
    this.sendNameEvent.emit(this.playerName)
  }

  sendData1(data: any) {
    console.log(data);
    console.log(data.target.value)
  }

}
