import { Component, Input, Output, EventEmitter } from '@angular/core';
import { Todo } from '../../models/todo';
import { TodoService } from '../../services/TodoService';

@Component({
  selector: 'app-todo-item',
  standalone: false,
  templateUrl: './todo-item.html',
  styleUrl: './todo-item.css',
})
export class TodoItem {

  @Input() todo!: Todo;
  @Output() refresh = new EventEmitter<void>();

  editing = false;
  editTitle = '';

  constructor(private todoService: TodoService) {  }

  toggleTodo(): void {
    this.todoService.toggleTodo(this.todo.id);
    this.refresh.emit();
  }

  deleteTodo(): void {
    this.todoService.deleteTodo(this.todo.id);
    this.refresh.emit();
  }

  startEdit(): void {
    this.editing = true;
    this.editTitle = this.todo.title;
  }

  saveEdit(): void {
    this.todoService.updateTodo(this.todo.id, this.editTitle);
    this.editing = false;
    this.refresh.emit();
  }

  cancelEdit(): void {
    this.editing = false;
    this.editTitle = '';
  }
}
