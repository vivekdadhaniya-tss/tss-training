import { Component, signal } from '@angular/core';

@Component({
  selector: 'app-root',
  templateUrl: './app.html',
  standalone: false,
  styleUrl: './app.css'
})
export class App {
  protected readonly title = signal('product-app');

  products = [
    { id: 1, name: "Watch", color: "Black", price: 250, available: "Available", image: "/watch.jpg" },
    { id: 2, name: "Mobile", color: "Blue", price: 500, available: "Available", image: "/phone.jpg" },
    { id: 3, name: "Refrigerator", color: "Gray", price: 3000, available: "Not Available", image: "/fridge.jpg" },
    { id: 4, name: "Television", color: "White", price: 4000, available: "Available", image: "/tv.jpg" }
  ];

  buyProduct(name: string) {
    alert(name + " bought!");
  }

  viewDetails(name: string) {
    alert("Viewing details of " + name);
  }

  notifyMe(name: string) {
    alert("We will notify you when " + name + " is available");
  }
}
