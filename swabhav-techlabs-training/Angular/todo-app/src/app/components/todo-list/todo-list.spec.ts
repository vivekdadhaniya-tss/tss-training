import { ComponentFixture, TestBed } from '@angular/core/testing';
import { FormsModule } from '@angular/forms';
import { TodoList } from './todo-list';
import { TodoService } from '../../services/TodoService';
import { AddTodo } from '../add-todo/add-todo';
import { TodoItem } from '../todo-item/todo-item';

describe('TodoList', () => {
  let component: TodoList;
  let fixture: ComponentFixture<TodoList>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [TodoList, AddTodo, TodoItem],
      imports: [FormsModule],
      providers: [TodoService]
    })
    .compileComponents();

    fixture = TestBed.createComponent(TodoList);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
