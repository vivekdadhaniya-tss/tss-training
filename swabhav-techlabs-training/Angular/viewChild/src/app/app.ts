import { Component, ElementRef, signal, ViewChild } from '@angular/core';
import { RouterOutlet } from '@angular/router';

@Component({
  selector: 'app-root',
  imports: [RouterOutlet],
  templateUrl: './app.html',
  styleUrl: './app.css'
})
export class App {

  getInputData(inputData: HTMLInputElement) {
    console.log(inputData.value);
    console.log(inputData.type);
  }

  @ViewChild('inputSecondReference') inputSecondData!: ElementRef
  getInputSecondData() {
    console.log(this.inputSecondData.nativeElement.value);
  }

  @ViewChild('birthdate') birthdateData!: ElementRef
  @ViewChild('age') ageData!: ElementRef
  calculateAge() {
    
    const currentYear = new Date().getFullYear();
    const birthYear = new Date(this.birthdateData.nativeElement.value).getFullYear();
    const age = currentYear - birthYear;
    this.ageData.nativeElement.value = age;

    console.log(`Your age is: ${age}`);
  }
}
