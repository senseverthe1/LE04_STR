with Ada.Text_IO;   use Ada.Text_IO;
with Ada.Real_Time; use Ada.Real_Time;
with DataTypes;     use DataTypes;
with IO;
with ControlAlgorithms;

procedure Q03_Seq is
   Period : constant Time_Span := Milliseconds (200);
   TV : TemperatureValue;
   PV : PressureValue;
   HP : HeatingPosition;
   VP : ValvePosition;
begin
   Put_Line ("Q03 - Sequencial:");

   for K in 1 .. 10 loop
      IO.Read_Temp (TV);
      IO.Read_Pressure (PV);

      ControlAlgorithms.Calculate_Heating_Setpoint (TV, HP);
      ControlAlgorithms.Calculate_Valve_Setpoint   (PV, VP);

      IO.Set_Heating (HP);
      IO.Set_Valve   (VP);

      IO.Show_Temp     (TV);
      IO.Show_Pressure (PV);

      delay until Clock + Period;
   end loop;
end Q03_Seq;
