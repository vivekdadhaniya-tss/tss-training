import { Directive, ElementRef, HostBinding, HostListener, Input, Renderer2 } from '@angular/core';

@Directive({
  selector: '[appHostlistnerbinding]',
  standalone: false
})
export class Hostlistnerbinding {

  constructor(private element:ElementRef, private renderer:Renderer2) { }

  // @HostListener('mouseenter') onMouseEnter() {
  //   this.renderer.setStyle(this.element.nativeElement, 'backgroundColor', 'aqua')
  //   this.renderer.setStyle(this.element.nativeElement, 'transition', '1.5')
  //   this.renderer.setStyle(this.element.nativeElement, 'margin', '10px 10px')
  // }

  // @HostListener('mouseleave') onMouseLeave() {
  //   this.renderer.setStyle(this.element.nativeElement, 'backgroundColor', 'transparent')
  //   this.renderer.setStyle(this.element.nativeElement, 'transition', '1.5')
  //   this.renderer.setStyle(this.element.nativeElement, 'margin', '0px 0px')
  // }

  // @HostListener('mouseenter') onMouseEnter() {
  //   this.renderer.addClass(this.element.nativeElement, 'hovered')
  // }

  // @HostListener('mouseleave') onMouseLeave() {
  //   this.renderer.removeClass(this.element.nativeElement, 'hovered')
  // }



  @Input() defaultColor?:any
  @HostBinding('style.backgroundColor') background=this.defaultColor
  @HostBinding('style.border') border='none'

  @HostListener('mouseenter') onMouseEnter() {
    this.background='yellow'
    this.border='1px solid black'
  }

  @HostListener('mouseleave') onMouseLeave() {
    this.background=this.defaultColor
    this.border='none'
  }

}
