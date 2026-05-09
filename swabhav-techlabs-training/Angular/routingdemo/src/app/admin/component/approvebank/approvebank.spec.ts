import { ComponentFixture, TestBed } from '@angular/core/testing';

import { Approvebank } from './approvebank';

describe('Approvebank', () => {
  let component: Approvebank;
  let fixture: ComponentFixture<Approvebank>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      declarations: [Approvebank]
    })
    .compileComponents();

    fixture = TestBed.createComponent(Approvebank);
    component = fixture.componentInstance;
    fixture.detectChanges();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
