import { Component, EventEmitter, Output } from '@angular/core';

@Component({
  selector: 'app-search',
  standalone: false,
  templateUrl: './search.html',
  styleUrl: './search.css',
})
export class Search {

  enterSearchText = 'Java';

  @Output() searchTextChanged: EventEmitter<string> = new EventEmitter<string>();
  getInputText() {
    console.log("Inside search component = " + this.enterSearchText);
    this.searchTextChanged.emit(this.enterSearchText);
  }
}
