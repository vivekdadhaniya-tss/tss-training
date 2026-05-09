import { Directive, ElementRef } from '@angular/core';

@Directive({
  selector: '[appSetbackground]',
  standalone: false
})
export class Setbackground {

  // private element: ElementRef
  // constructor(element: ElementRef) { 
  //   this.element=element
  // }

  // Alternative way to inject dependency
  constructor(private element: ElementRef) { 
    this.element.nativeElement.style.backgroundColor='yellow'
  }

}
