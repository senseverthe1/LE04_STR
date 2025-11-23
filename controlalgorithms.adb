
package body ControlAlgorithms is

   procedure Calculate_Heating_Setpoint
     (TV : TemperatureValue; HP : out HeatingPosition) is
   begin
      if TV < 200 then
         HP := On;
      else
         HP := Off;
      end if;
   end Calculate_Heating_Setpoint;

   procedure Calculate_Valve_Setpoint
     (PV : PressureValue; VP : out ValvePosition) is
   begin
      VP := ValvePosition (Integer (PV) / 75);
   end Calculate_Valve_Setpoint;

end ControlAlgorithms;
