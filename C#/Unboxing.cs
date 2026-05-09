using System;
class Unboxing
{
   public static void Main() {
        int a;
	Object o = 10;
	a = (int) o;
	Console.WriteLine(a);
   }
}