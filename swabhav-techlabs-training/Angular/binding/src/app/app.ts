import { Component, signal } from '@angular/core';

@Component({
  selector: 'app-root',
  templateUrl: './app.html',
  standalone: false,
  styleUrl: './app.css'
})
export class App {
  batch='TSS';
  image='/angular.jpg';

  data='Vicky'

  doWork() {
    console.log('Button Clicked!');
    console.log(this.data);
  }

  twoWayFunction() {
    console.log(this.data);
  }

  isTrue='abc';

  playerJrsy: number[] = [10, 7, 11, 18, 23];

}
