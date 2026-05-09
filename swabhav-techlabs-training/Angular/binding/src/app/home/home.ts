import { Component, ElementRef, ViewChild } from '@angular/core';

@Component({
  selector: 'app-home',
  standalone: false,
  templateUrl: './home.html',
  styleUrl: './home.css',
})
export class Home {

  sendInputData(data: HTMLInputElement) {
    // console.log(data);
    console.log(data.value);
  }

  name = "Virat";
  @ViewChild('inputVCRef') inputVCRef!: ElementRef;
  sendInputVCData() {
    console.log(this.inputVCRef);
    console.log(this.inputVCRef.nativeElement);
    this.name = this.inputVCRef.nativeElement.value;
    console.log(this.name);

  }
}
