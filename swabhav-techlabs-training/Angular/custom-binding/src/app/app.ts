import { Component, signal } from '@angular/core';

@Component({
  selector: 'app-root',
  templateUrl: './app.html',
  standalone: false,
  styleUrl: './app.css'
})
export class App {
  protected readonly title = signal('custom-binding');

  courses = [
    {
      id: 101, name: "Python", author: "Yogesh", duration: 48, price: 0.00, type: 'Free',
      rating: 4.5, image: '/python.jpg', description: "In this course you will learn basic of python"
    },
    {
      id: 102, name: "Java", author: "Bharat", duration: 45, price: 250.00, type: 'Paid',
      rating: 4.5, image: '/java.jpg', description: "In this course you will learn basic of core java"
    },
    {
      id: 103, name: "Angular", author: "Rishi", duration: 50, price: 500.00, type: 'Paid',
      rating: 4.5, image: '/angular.jpg', description: "In this course you will learn basic of angular"
    },
    {
      id: 104, name: "React", author: "Mahesh", duration: 30, price: 0.00, type: 'Free',
      rating: 4.5, image: '/react.jpg', description: "In this course you will learn basic of react"
    },
    {
      id: 105, name: "DotNet", author: "Ram", duration: 40, price: 40.00, type: 'Paid',
      rating: 4.5, image: '/dotnet.jpg', description: "In this course you will learn basic of dotnet C#"
    },
  ];

  filteredCourses = [...this.courses]

  getSearchText(data: string) {
    console.log("Inside parent component = " + data);
    this.filteredCourses = this.courses.filter(course => course.name.toLowerCase().includes(data.toLowerCase()));
  }

  onFilterChange(filterValue: string) {
    if(filterValue === 'All') {
      this.filteredCourses = [...this.courses];
      return;
    }
    this.filteredCourses = this.courses.filter(course => course.type === filterValue);    
  }

  getAllCourses() {
    return this.courses.length;
  }

  getPaidCourses() {
    return this.courses.filter(course => course.type === 'Paid').length
  }
  
  getFreeCourses() {
    return this.courses.filter(course => course.type === 'Free').length
  }
}
