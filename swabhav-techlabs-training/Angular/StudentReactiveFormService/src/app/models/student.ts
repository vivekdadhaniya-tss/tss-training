export interface Student {  
  id?: number;  
  name: string;  
  email: string;  
  country: string;  
  gender: string;  
  hobbies: string[];  
}  

export interface StudentFormPayload {  
  name: string;  
  email: string;  
  country: string;  
  gender: string;  
  hobbies: string[];  
}