with Ada.Text_IO;   use Ada.Text_IO;
with Ada.Real_Time; use Ada.Real_Time;
with DataTypes;     use DataTypes;
with IO;
with ControlAlgorithms;

procedure Q03_Tasks is

   protected Shared is
      procedure Set_Temp (T : TemperatureValue);
      procedure Set_Pres (P : PressureValue);
      procedure Get      (T : out TemperatureValue; P : out PressureValue);
   private
      TV : TemperatureValue := 200;
      PV : PressureValue    := 300;
   end Shared;

   protected body Shared is
      procedure Set_Temp (T : TemperatureValue) is
      begin
         TV := T;
      end Set_Temp;

      procedure Set_Pres (P : PressureValue) is
      begin
         PV := P;
      end Set_Pres;

      procedure Get (T : out TemperatureValue; P : out PressureValue) is
      begin
         T := TV;
         P := PV;
      end Get;
   end Shared;

   task T_Task;
   task P_Task;
   task S_Task;

   task body T_Task is
      Period : constant Time_Span := Milliseconds (150);
      TV     : TemperatureValue;
      HP     : HeatingPosition;
   begin
      for I in 1 .. 15 loop
         IO.Read_Temp (TV);
         ControlAlgorithms.Calculate_Heating_Setpoint (TV, HP);
         IO.Set_Heating (HP);
         Shared.Set_Temp (TV);
         delay until Clock + Period;
      end loop;
   end T_Task;

   task body P_Task is
      Period : constant Time_Span := Milliseconds (180);
      PV     : PressureValue;
      VP     : ValvePosition;
   begin
      for I in 1 .. 15 loop
         IO.Read_Pressure (PV);
         ControlAlgorithms.Calculate_Valve_Setpoint (PV, VP);
         IO.Set_Valve (VP);
         Shared.Set_Pres (PV);
         delay until Clock + Period;
      end loop;
   end P_Task;

   task body S_Task is
      Period : constant Time_Span := Milliseconds (200);
      TV     : TemperatureValue;
      PV     : PressureValue;
   begin
      for I in 1 .. 15 loop
         Shared.Get (TV, PV);
         IO.Show_Temp (TV);
         IO.Show_Pressure (PV);
         delay until Clock + Period;
      end loop;
   end S_Task;

begin
   Put_Line ("Q03 - Concorrente (tarefas):");
   null;
end Q03_Tasks;
