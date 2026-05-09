import { Component, ElementRef, ViewChild } from '@angular/core';

@Component({
  selector: 'app-child',
  standalone: false,
  templateUrl: './child.html',
  styleUrl: './child.css'
})
export class Child {

  data = ''
  @ViewChild('pRef') para!: ElementRef

  // Once after projected content loads
  ngAfterContentInit() {
    console.log("Child ng After Content Init()");
  }

  // Every time Angular checks projected content
  ngAfterContentChecked() {
    console.log("Child ng After Content Checked()"); 
  }

  // Once after component view (HTML) is initialized
  ngAfterViewInit() {
    console.log("Child ng After View Init()");
  }

  // Every time Angular checks the component view
  ngAfterViewChecked() {
    console.log("Child ng After View Checked()");
  
  }

  // Whenever an @Input() property value changes
  ngOnChanges() {
    console.log("Child ng On Changes()");
  }

  // just before a component is destroyed (removed from DOM)
  ngOnDestroy() {
    console.log("Child ng On Destroy");
    
  }
}
