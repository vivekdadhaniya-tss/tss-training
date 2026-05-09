import { Injectable } from '@angular/core';
import {
  AbstractControl,
  FormArray,
  FormBuilder,
  FormGroup,
  ValidationErrors,
  ValidatorFn,
  Validators
} from '@angular/forms';

@Injectable({
  providedIn: 'root',
})
export class StudentFormService {
  constructor(private fb: FormBuilder) {}

  hobbyList = [
    { name: 'Reading' },
    { name: 'Traveling' },
    { name: 'Gaming' },
    { name: 'Sports' }
  ];

  genders: string[] = ['Male', 'Female'];

  hobbyValidator: ValidatorFn = (control: AbstractControl): ValidationErrors | null => {
    const value = control.value;

    if (!Array.isArray(value)) {
      return { required: true };
    }

    const selected = value.some((checked: boolean) => checked === true);
    return selected ? null : { required: true };
  };

  private buildHobbyArray(selectedHobbies: string[] = []): FormArray {
    const selectedSet = new Set(selectedHobbies);

    return this.fb.array(
      this.hobbyList.map((hobby) => this.fb.control(selectedSet.has(hobby.name))),
      { validators: [this.hobbyValidator] }
    );
  }

  createForm(): FormGroup {
    return this.fb.group({
      name: ['', Validators.required],
      email: ['', [Validators.required, Validators.email]],
      country: ['', Validators.required],
      gender: ['', Validators.required],
      
      hobbies: this.fb.array(
        this.hobbyList.map(() => this.fb.control(false))
      )
    });
  }

  patchFormForEdit(form: FormGroup, student: { name: string; email: string; country: string; gender: string; hobbies: string[] }): void {
    form.patchValue({
      name: student.name,
      email: student.email,
      country: student.country,
      gender: student.gender,
    });

    form.setControl('hobbies', this.buildHobbyArray(student.hobbies ?? []));
  }

  getHobbies(form: FormGroup): FormArray {
    return form.get('hobbies') as FormArray;
  }

  getSelectedHobbies(form: FormGroup): string[] {
    const hobbiesArray = this.getHobbies(form).value as boolean[];

    return hobbiesArray
      .map((checked, i) => (checked ? this.hobbyList[i].name : null))
      .filter((hobby): hobby is string => hobby !== null);
  }

  resetForm(form: FormGroup): void {
    form.reset({
      name: '',
      email: '',
      country: '',
      gender: '',
    });

    form.setControl('hobbies', this.buildHobbyArray());
  }
}