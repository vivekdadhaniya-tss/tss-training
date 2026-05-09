import { Component } from '@angular/core';
import { Courseservice } from '../service/courseservice';

@Component({
  selector: 'app-angular',
  standalone: false,
  templateUrl: './angular.html',
  styleUrl: './angular.css',
})
export class Angular {
  title="Angular"

  constructor(private courseservice: Courseservice) { }

  onEnroll() {
    this.courseservice.doRegister(this.title);
  }
}
