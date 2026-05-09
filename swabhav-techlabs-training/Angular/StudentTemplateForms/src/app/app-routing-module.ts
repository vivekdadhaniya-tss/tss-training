import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';
import { StudentForm } from './components/student-form/student-form';

const routes: Routes = [
  { path: 'student', component: StudentForm },
  { path: '', redirectTo: 'student', pathMatch: 'full'}
];

@NgModule({
  imports: [RouterModule.forRoot(routes)],
  exports: [RouterModule]
})
export class AppRoutingModule { }
