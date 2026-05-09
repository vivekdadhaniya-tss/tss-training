import { NgModule, provideBrowserGlobalErrorListeners, provideZonelessChangeDetection } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';

import { AppRoutingModule } from './app-routing-module';
import { App } from './app';
import { AddTodo } from './components/add-todo/add-todo';
import { TodoList } from './components/todo-list/todo-list';
import { TodoItem } from './components/todo-item/todo-item';
import { FormsModule } from '@angular/forms';

@NgModule({
  declarations: [
    App,
    AddTodo,
    TodoList,
    TodoItem
  ],
  imports: [
    BrowserModule,
    AppRoutingModule,
    FormsModule
  ],
  providers: [
    provideBrowserGlobalErrorListeners(),
    provideZonelessChangeDetection()
  ],
  bootstrap: [App]
})
export class AppModule { }
