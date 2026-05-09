package com.tss.springcore;

import com.tss.springcore.config.AppBeanConfig;
import com.tss.springcore.config.AppConfig;
import com.tss.springcore.model.Computer;
import com.tss.springcore.model.Harddisk;
import com.tss.springcore.model.Student;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;

@SpringBootApplication
public class SpringCoreAppApplication {

	public static void main(String[] args) {
		SpringApplication.run(SpringCoreAppApplication.class, args);

		/*
		1.) manual way - general way
		*/
//		Harddisk harddisk = new Harddisk(256);
//		System.out.println(harddisk);
//		Computer computer = new Computer("apple",harddisk);
//		System.out.println(computer);

		/*
		2.) using component with ApplicationContext
		*/
//		ApplicationContext context = new AnnotationConfigApplicationContext(AppConfig.class);
//		Harddisk harddisk = context.getBean(Harddisk.class);
//		System.out.println(harddisk);
//
//		Computer computer = context.getBean(Computer.class);
//		System.out.println(computer);

		/*
		3.) using bean
		*/
//		ApplicationContext context = new AnnotationConfigApplicationContext(AppBeanConfig.class);
//
//		Harddisk harddisk = context.getBean(Harddisk.class);
//		System.out.println(harddisk);
//
//		Computer computer = context.getBean(Computer.class);
//		System.out.println(computer);
//
//		Student student = context.getBean(Student.class);
//		System.out.println(student);

	}

}
