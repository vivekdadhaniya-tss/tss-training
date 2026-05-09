import { Component, signal } from '@angular/core';

@Component({
  selector: 'app-root',
  templateUrl: './app.html',
  standalone: false,
  styleUrl: './app.css'
})
export class App {
  companyName = "TSS"
  name = "Vivek Dadhaniya"
  image = "/thread.png"
  hidden = false
  str = ""

  changeData(event: any) {
    this.str = event.target.value
  }
}
