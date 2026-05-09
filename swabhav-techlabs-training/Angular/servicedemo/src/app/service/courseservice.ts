import { Injectable } from '@angular/core';

@Injectable({
  providedIn: 'root',
})
export class Courseservice {

  private url: string = "http://localhost:8080/customer"
  
  doRegister(data: string) {
    console.log(data, "course register successfully"); // Observable (get, put, post, delete)
  }
}
