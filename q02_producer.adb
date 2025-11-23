with Ada.Text_IO; use Ada.Text_IO;

procedure Q02_Producer is

   -- Tarefa produtora única
   task Producer is
      entry Order
        (Ch        : in Character;
         Times     : in Positive;
         Delay_Sec : in Duration);
      entry Stop;
   end Producer;

   task body Producer is
   begin
      loop
         select
            -- Entrada de parada
            accept Stop do
               null;
            end Stop;
            exit;

         or

            accept Order
              (Ch        : in Character;
               Times     : in Positive;
               Delay_Sec : in Duration)
            do
               for I in 1 .. Times loop
                  Put (Ch);
                  if Delay_Sec > 0.0 then
                     delay Delay_Sec;
                  end if;
               end loop;
               New_Line;
            end Order;

         or
            terminate;
         end select;
      end loop;
   end Producer;

begin
   Put_Line ("Q02:");

   Producer.Order ('A', 10, 0.0);

   Producer.Order ('B', 10, 1.0);

   Producer.Order ('A', 100, 0.0);

   Producer.Stop;
end Q02_Producer;
