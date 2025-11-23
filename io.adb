with Ada.Text_IO;         use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

package body IO is
   package R_Temp is new Ada.Numerics.Discrete_Random (TemperatureValue);
   package R_Pres is new Ada.Numerics.Discrete_Random (PressureValue);

   Gt : R_Temp.Generator;
   Gp : R_Pres.Generator;

   procedure Read_Temp (TV : out TemperatureValue) is
   begin
      TV := R_Temp.Random (Gt);
   end Read_Temp;

   procedure Read_Pressure (PV : out PressureValue) is
   begin
      PV := R_Pres.Random (Gp);
   end Read_Pressure;

   procedure Set_Heating (HP : HeatingPosition) is
   begin
      Put_Line ("[HW] Heating => " &
        (if HP = On then "On" else "Off"));
   end Set_Heating;

   procedure Set_Valve (VP : ValvePosition) is
   begin
      Put_Line ("[HW] Valve   => " &
        Integer'Image (Integer (VP)));
   end Set_Valve;

   procedure Show_Temp (TV : TemperatureValue) is
   begin
      Put_Line ("[LCD] Temp   = " &
        Integer'Image (Integer (TV)));
   end Show_Temp;

   procedure Show_Pressure (PV : PressureValue) is
   begin
      Put_Line ("[LCD] Press  = " &
        Integer'Image (Integer (PV)));
   end Show_Pressure;
end IO;
