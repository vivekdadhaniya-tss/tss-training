import { Component, OnInit, signal } from '@angular/core';
import { AbstractControl, FormArray, FormBuilder, FormControl, FormGroup, ValidationErrors, Validators } from '@angular/forms';

@Component({
  selector: 'app-root',
  templateUrl: './app.html',
  standalone: false,
  styleUrl: './app.css'
})
export class App implements OnInit {
  protected readonly title = signal('StudentReactiveForms');

  studentForm!: FormGroup;

  genders: string[] = ['Male', 'Female'];

  hobbyList = [
    { name: 'Reading' },
    { name: 'Traveling' },
    { name: 'Gaming' },
    { name: 'Sports' }
  ];

  constructor(private fb: FormBuilder) {}

  hobbyValidator(control: AbstractControl): ValidationErrors | null {
    const selected = control.value.some((v: boolean) => v === true);
    return selected ? null : { required: true };
  }

  ngOnInit(): void {
    this.studentForm = this.fb.group({
      name: ['', Validators.required],
      email: ['', [Validators.required, Validators.email]],
      country: ['', Validators.required],
      gender: ['', Validators.required],
      hobbies: this.fb.array(
        this.hobbyList.map(() => this.fb.control(false)),
        this.hobbyValidator
      )
    });
  }

  // Getter for hobbies FormArray
  get hobbies(): FormArray {
    return this.studentForm.get('hobbies') as FormArray;
  }

  onSubmit(): void {
    if (this.studentForm.invalid) {
      this.studentForm.markAllAsTouched();
      return;
    }

    // Convert checkbox boolean array -> selected hobby names
    const selectedHobbies = this.hobbies.value
      .map((checked: boolean, i: number) => checked ? this.hobbyList[i].name : null)
      .filter(Boolean);

    const formData = {
      ...this.studentForm.value,
      hobbies: selectedHobbies
    };

    console.log('Form Submitted:', formData);

    this.studentForm.reset({
      name: '',
      email: '',
      country: '',
      gender: '',
      hobbies: this.hobbyList.map(() => false)
    });
  }
}
