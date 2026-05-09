import { HttpClient } from '@angular/common/http';
import { Injectable } from '@angular/core';
import { Observable } from 'rxjs';
import { Student, StudentFormPayload } from '../models/student';

@Injectable({
  providedIn: 'root',
})
export class StudentApiService {
  private readonly baseUrl = 'http://localhost:8080/api/students';

  constructor(private http: HttpClient) {}

  createStudent(data: StudentFormPayload): Observable<Student> {
    return this.http.post<Student>(this.baseUrl, data);
  }

  getAllStudents(): Observable<Student[]> {
    return this.http.get<Student[]>(this.baseUrl);
  }

  getStudentById(id: number): Observable<Student> {
    return this.http.get<Student>(`${this.baseUrl}/${id}`);
  }

  updateStudent(id: number, data: StudentFormPayload): Observable<Student> {
    return this.http.put<Student>(`${this.baseUrl}/${id}`, data);
  }

  deleteStudent(id: number): Observable<void> {
    return this.http.delete<void>(`${this.baseUrl}/${id}`);
  }
}