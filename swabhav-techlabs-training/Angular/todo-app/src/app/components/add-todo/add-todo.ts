import { Component, EventEmitter, Output } from '@angular/core';
import { TodoService } from '../../services/TodoService';

@Component({
  selector: 'app-add-todo',
  standalone: false,
  templateUrl: './add-todo.html',
  styleUrl: './add-todo.css',
})
export class AddTodo {
  title: string = '';

  @Output() todoAdded = new EventEmitter<void>();

  constructor(private todoService: TodoService) {}

  addTodo(): void {
    this.todoService.addTodo(this.title);
    this.title = '';
    this.todoAdded.emit();
  }
}
