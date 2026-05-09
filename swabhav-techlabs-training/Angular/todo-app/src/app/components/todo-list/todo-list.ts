import { Component, OnInit } from '@angular/core';
import { TodoService } from '../../services/TodoService';
import { Todo } from '../../models/todo';

@Component({
  selector: 'app-todo-list',
  standalone: false,
  templateUrl: './todo-list.html',
  styleUrl: './todo-list.css',
})
export class TodoList implements OnInit {

  todos: Todo[] = [];

  constructor(private todoService: TodoService) {}

  ngOnInit(): void {
    this.loadTodos();
  }

  loadTodos(): void {
    this.todos = this.todoService.getTodos();
  }

  handleRefresh(): void {
    this.loadTodos();
  }

  clearCompleted(): void {
    this.todoService.clearCompleted();
    this.loadTodos();
  }

  trackByTodo(_index: number, todo: Todo): number {
    return todo.id;
  }
}
