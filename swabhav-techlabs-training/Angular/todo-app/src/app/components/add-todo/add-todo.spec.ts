import { ComponentFixture, TestBed } from '@angular/core/testing';
import { FormsModule } from '@angular/forms';
import { AddTodo } from './add-todo';
import { TodoService } from '../../services/TodoService';

describe('AddTodo', () => {
  let component: AddTodo;
  let fixture: ComponentFixture<AddTodo>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [AddTodo],
      imports: [FormsModule],
      providers: [TodoService]
    })
    .compileComponents();

    fixture = TestBed.createComponent(AddTodo);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
