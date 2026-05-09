import { Component } from '@angular/core';
import { Courseservice } from '../service/courseservice';

@Component({
  selector: 'app-javascript',
  standalone: false,
  templateUrl: './javascript.html',
  styleUrl: './javascript.css',
})
export class Javascript {
  title="JavaScript"

  constructor(private courseservice: Courseservice) { }
  
    onEnroll() {
      this.courseservice.doRegister(this.title);
    }
}
