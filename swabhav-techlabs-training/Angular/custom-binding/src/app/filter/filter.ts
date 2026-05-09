import { Component, EventEmitter, Input, Output } from '@angular/core';

@Component({
  selector: 'app-filter',
  standalone: false,
  templateUrl: './filter.html',
  styleUrl: './filter.css',
})
export class Filter {

  filterValue: string = 'All';

  @Input() all=0
  @Input() free=0
  @Input() paid=0

  @Output()
  filterChange = new EventEmitter<string>();
  filterContentChanged() {
    this.filterChange.emit(this.filterValue);    
  }

}
