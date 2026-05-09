import { ComponentFixture, TestBed } from '@angular/core/testing';
import { FormsModule } from '@angular/forms';
import { TodoItem } from './todo-item';
import { TodoService } from '../../services/TodoService';
import { Todo } from '../../models/todo';

describe('TodoItem', () => {
  let component: TodoItem;
  let fixture: ComponentFixture<TodoItem>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [TodoItem],
      imports: [FormsModule],
      providers: [TodoService]
    })
    .compileComponents();

    fixture = TestBed.createComponent(TodoItem);
    component = fixture.componentInstance;

    // Provide a required @Input() before detectChanges to prevent runtime error
    const mockTodo: Todo = { id: 1, title: 'Test todo', completed: false };
    component.todo = mockTodo;

    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
