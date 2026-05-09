import { Component, signal } from '@angular/core';
import { from, Observable, of } from 'rxjs';

@Component({
  selector: 'app-root',
  templateUrl: './app.html',
  standalone: false,
  styleUrl: './app.css'
})
export class App {

  // 1. using observable constructor
  // myObservable = new Observable((val) => {
  //   val.next("1")
  //   val.next("2")
  //   val.next("3")
  //   val.complete()
  //   val.error(new Error("Error during submission"))

  // });

  // 2. Using create method
  // myObservable = Observable.create((val: any) => {
  //   val.next("1")
  //   val.next("2")
  //   val.next("3")
  //   val.complete()
  //   val.error(new Error("Error during submission"))
  // })

  // 3. Using of() operator
  array1 = [1,3,5,7]
  myObservable = of(32, 1, "Vivek", [2,3,4], this.array1)
  // myObservable1 = from([2,4,6,8])

  ngOnInit() {
    this.myObservable.subscribe((data) => {
      console.log(data);
    }, (err) => {
      console.log(err);
    }, () => {
      console.log("Complete the data submission");
    })
  }

}
