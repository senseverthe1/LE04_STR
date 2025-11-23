with Ada.Text_IO;   use Ada.Text_IO;
with Ada.Real_Time; use Ada.Real_Time;

procedure Q01_One_Task is

   task type Hello_Task (Message : Character; Amount : Positive) is
      entry Start;
   end Hello_Task;

   task body Hello_Task is
      Period : constant Time_Span := Milliseconds (50);
   begin
      accept Start;
      for I in 1 .. Amount loop
         Put_Line ("Hello, I am Task " & Message);
         delay until Clock + Period;
      end loop;
   end Hello_Task;

   Task_A : Hello_Task (Message => 'A', Amount => 5);
   Task_B : Hello_Task (Message => 'B', Amount => 7);

begin
   Put_Line ("Q01:");
   Task_A.Start;
   Task_B.Start;
end Q01_One_Task;
