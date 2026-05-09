import { Component } from '@angular/core';
import { NgForm } from '@angular/forms';

@Component({
  selector: 'app-root',
  templateUrl: './app.html',
  styleUrl: './app.css'
})
export class App {

  genders = ["Male", "Female"];
  hobbiesList = ["Reading", "Traveling", "Cooking", "Sports"];

  selectedHobbies: string[] = [];

  onSubmit(form: NgForm) {
    const formData = {
      ...form.value,
      hobbies: this.selectedHobbies
    };

    console.log('Form submitted:', formData);
  }

  onHobbyChange(event: Event) {
    const input = event.target as HTMLInputElement;

    if (input.checked) {
      this.selectedHobbies = [...this.selectedHobbies, input.value];
    } else {
      this.selectedHobbies = this.selectedHobbies.filter(h => h !== input.value);
    }
  }
}