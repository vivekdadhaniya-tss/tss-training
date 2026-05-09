import { Component, signal } from '@angular/core';
import { FormBuilder, FormControl, FormGroup, Validators } from '@angular/forms';

@Component({
  selector: 'app-root',
  templateUrl: './app.html',
  standalone: false,
  styleUrl: './app.css'
})
export class App {
  protected readonly title = signal('reactiveForm');

  reactiveForm!: FormGroup

  constructor(private fb: FormBuilder) { }

  ngOnInit() {
    // this.reactiveForm = new FormGroup({
    //   name: new FormControl(null, Validators.required),
    //   email: new FormControl(null, [Validators.email, Validators.required]),
    //   mobile: new FormControl(null, [Validators.required, Validators.minLength(10)])
    // })

    this.reactiveForm = this.fb.group({
      name:['', [Validators.required, Validators.minLength(5)]],
      email:['', [Validators.email, Validators.required]],
      mobile:['', [Validators.required, Validators.minLength(10)]]
    })
  }

  onSubmit() {
    console.log(this.reactiveForm.value);
  }
}
