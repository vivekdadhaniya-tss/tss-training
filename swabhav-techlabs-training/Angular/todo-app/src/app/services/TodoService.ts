import { Injectable } from '@angular/core';
import { Todo } from '../models/todo';

@Injectable({
  providedIn: 'root',
})
export class TodoService {
  
  private todos: Todo[] = [];

  getTodos(): Todo[] {
    return this.todos;
  }

  addTodo(title: string): void {
    const trimmed = title.trim();

    if(!trimmed) return;

    const newTodo: Todo = {
      id: Date.now(),
      title: trimmed,
      completed: false
    };

    this.todos = [newTodo, ...this.todos];
  }

  toggleTodo(id: number): void {
    this.todos = this.todos.map(todo =>
      todo.id === id ? { ...todo, completed: !todo.completed } : todo
    );
  }

  updateTodo(id: number, title: string): void {
    const trimmed = title.trim();
    if (!trimmed) return;

    this.todos = this.todos.map(todo =>
      todo.id === id ? { ...todo, title: trimmed } : todo
    );
  }

  deleteTodo(id: number): void {
    this.todos = this.todos.filter(todo => todo.id !== id);
  }

  clearCompleted(): void {
    this.todos = this.todos.filter(todo => !todo.completed);
  }

}
