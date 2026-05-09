import { Component, OnInit, signal } from '@angular/core';
import { FormArray, FormGroup } from '@angular/forms';
import { StudentApiService } from './services/student-api-service';
import { StudentFormService } from './services/student-form-service';
import { Student, StudentFormPayload } from './models/student';

@Component({
  selector: 'app-root',
  templateUrl: './app.html',
  styleUrls: ['./app.css'],
  standalone: false,
})
export class App implements OnInit {
  protected readonly title = signal('StudentReactiveFormService');

  studentForm!: FormGroup;

  genders: string[] = [];
  hobbyList: { name: string }[] = [];

  students: Student[] = [];

  editingStudentId: number | null = null;

  constructor(
    private formService: StudentFormService,
    private apiService: StudentApiService
  ) {}

  ngOnInit(): void {
    this.studentForm = this.formService.createForm();
    this.genders = this.formService.genders;
    this.hobbyList = this.formService.hobbyList;

    this.loadStudents();
  }

  get hobbies(): FormArray {
    return this.formService.getHobbies(this.studentForm);
  }

  get isEditMode(): boolean {
    return this.editingStudentId !== null;
  }

  loadStudents(): void {
    this.apiService.getAllStudents().subscribe({
      next: (res) => (this.students = res),
      error: (err) => console.error(err)
    });
  }

  private buildPayload(): StudentFormPayload {
    return {
      name: this.studentForm.value.name,
      email: this.studentForm.value.email,
      country: this.studentForm.value.country,
      gender: this.studentForm.value.gender,
      hobbies: this.formService.getSelectedHobbies(this.studentForm)
    };
  }

  onSubmit(): void {
    if (this.studentForm.invalid) {
      this.studentForm.markAllAsTouched();
      return;
    }

    const payload = this.buildPayload();

    // ✅ UPDATE
    if (this.isEditMode && this.editingStudentId !== null) {
      this.apiService.updateStudent(this.editingStudentId, payload).subscribe({
        next: (res) => {
          this.students = this.students.map(s =>
            s.id === res.id ? res : s
          );
          this.cancelEdit();
        },
        error: (err) => console.error(err)
      });
    }

    // ✅ CREATE
    else {
      this.apiService.createStudent(payload).subscribe({
        next: (res) => {
          this.students = [...this.students, res]; // 🔥 instant update
          this.formService.resetForm(this.studentForm);
        },
        error: (err) => console.error(err)
      });
    }
  }

  editStudent(student: Student): void {
    if (!student.id) return;

    this.editingStudentId = student.id;
    this.formService.patchFormForEdit(this.studentForm, student);
  }

  deleteStudent(student: Student): void {
    if (!student.id) return;

    const confirmDelete = window.confirm(`Delete ${student.name}?`);
    if (!confirmDelete) return;

    this.apiService.deleteStudent(student.id).subscribe({
      next: () => {
        this.students = this.students.filter(s => s.id !== student.id);

        if (this.editingStudentId === student.id) {
          this.cancelEdit();
        }
      },
      error: (err) => console.error(err)
    });
  }

  cancelEdit(): void {
    this.editingStudentId = null;
    this.formService.resetForm(this.studentForm);
  }
}