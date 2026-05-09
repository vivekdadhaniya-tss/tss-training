import { Component, ElementRef, signal, ViewChild } from '@angular/core';

@Component({
  selector: 'app-root',
  templateUrl: './app.html',
  standalone: false,
  styleUrl: './app.css'
})
export class App {
  protected readonly title = signal('lifecyclehook1');


  @ViewChild('inputRef') inputData!: ElementRef

  data=''

  constructor() { 
    console.log("Parent Constructor");
  }

  sendData() {
    this.data=this.inputData.nativeElement.value
  }
}
