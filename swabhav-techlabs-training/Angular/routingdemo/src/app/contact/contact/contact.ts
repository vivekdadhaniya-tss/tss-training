import { Component } from '@angular/core';
import { Router } from '@angular/router';

@Component({
  selector: 'app-contact',
  standalone: false,
  templateUrl: './contact.html',
  styleUrl: './contact.css',
})
export class Contact {

  constructor(private router: Router) { }

  navigateToHome() {
    this.router.navigate(['Home'])
  }
}
