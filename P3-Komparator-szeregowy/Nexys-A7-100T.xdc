## Taktowanie środkowym przyciskiem BTNC (N17)
set_property -dict { PACKAGE_PIN N17   IOSTANDARD LVCMOS33 } [get_ports { clk }];
set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets clk_IBUF];

## Przełączniki wejściowe
set_property -dict { PACKAGE_PIN J15   IOSTANDARD LVCMOS33 } [get_ports { a }];   # SW0 -> bit liczby A
set_property -dict { PACKAGE_PIN L16   IOSTANDARD LVCMOS33 } [get_ports { b }];   # SW1 -> bit liczby B
set_property -dict { PACKAGE_PIN V10   IOSTANDARD LVCMOS33 } [get_ports { rst }]; # SW15 -> reset

## Diody wyjściowe
set_property -dict { PACKAGE_PIN H17   IOSTANDARD LVCMOS33 } [get_ports { eq }];  # LED0 -> A == B
set_property -dict { PACKAGE_PIN K15   IOSTANDARD LVCMOS33 } [get_ports { gt }];  # LED1 -> A > B
set_property -dict { PACKAGE_PIN J13   IOSTANDARD LVCMOS33 } [get_ports { lt }];  # LED2 -> A < B
