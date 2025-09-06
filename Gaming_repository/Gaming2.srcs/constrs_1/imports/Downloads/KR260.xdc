# PMOD Definition
# +---+---+---+---+-----+-----+
# | 1 | 2 | 3 | 4 | GND | 3V3 |
# +---+---+---+---+-----+-----+
# | 5 | 6 | 7 | 8 | GND | 3V3 |
# +---+---+---+---+-----+-----+

######################## PMOD 1 Upper ########################
set_property PACKAGE_PIN H12      [get_ports {vga_color_0[4]}] ;# Bank  45 VCCO - som240_1_b13 - IO_L4N_AD12N_45  PMOD1_1
set_property IOSTANDARD LVCMOS33 [get_ports {vga_color_0[4]}] ;

set_property PACKAGE_PIN E10      [get_ports {vga_color_0[5]}] ;# Bank  45 VCCO - som240_1_b13 - IO_L7P_HDGC_45   PMOD1_2
set_property IOSTANDARD LVCMOS33 [get_ports {vga_color_0[5]}] ;

set_property PACKAGE_PIN D10      [get_ports {vga_color_0[6]}] ;# Bank  45 VCCO - som240_1_b13 - IO_L7N_HDGC_45   PMOD1_3
set_property IOSTANDARD LVCMOS33 [get_ports {vga_color_0[6]}] ;

set_property PACKAGE_PIN C11      [get_ports {vga_color_0[7]}] ;# Bank  45 VCCO - som240_1_b13 - IO_L9P_AD11P_45  PMOD1_4
set_property IOSTANDARD LVCMOS33 [get_ports {vga_color_0[7]}] ;

######################## PMOD 1 Lower ########################
set_property PACKAGE_PIN B10      [get_ports {hsync_out_0}] ;# Bank  45 VCCO - som240_1_b13 - IO_L9N_AD11N_45    PMOD1_5
set_property IOSTANDARD LVCMOS33 [get_ports {hsync_out_0}] ;

set_property PACKAGE_PIN E12      [get_ports {vsync_out_0}] ;# Bank  45 VCCO - som240_1_b13 - IO_L8P_HDGC_45     PMOD1_6
set_property IOSTANDARD LVCMOS33 [get_ports {vsync_out_0}] ;

#set_property PACKAGE_PIN D11      [get_ports "som240_1_b22"] ;# Bank  45 VCCO - som240_1_b13 - IO_L8N_HDGC_45 PMOD1_7

#set_property PACKAGE_PIN B11      [get_ports "som240_1_c22"] ;# Bank  45 VCCO - som240_1_b13 - IO_L10P_AD10P_45 PMOD1_8

######################## PMOD 2 Upper ########################
set_property PACKAGE_PIN J11      [get_ports {vga_color_0[0]}] ;# Bank  45 VCCO - som240_1_b13 - IO_L1P_AD15P_45  PMOD2_1
set_property IOSTANDARD LVCMOS33 [get_ports {vga_color_0[0]}] ;

set_property PACKAGE_PIN J10      [get_ports {vga_color_0[1]}] ;# Bank  45 VCCO - som240_1_b13 - IO_L1N_AD15N_45  PMOD2_2
set_property IOSTANDARD LVCMOS33 [get_ports {vga_color_0[1]}] ;

set_property PACKAGE_PIN K13      [get_ports {vga_color_0[2]}] ;# Bank  45 VCCO - som240_1_b13 - IO_L2P_AD14P_45  PMOD2_3
set_property IOSTANDARD LVCMOS33 [get_ports {vga_color_0[2]}] ;

set_property PACKAGE_PIN K12      [get_ports {vga_color_0[3]}] ;# Bank  45 VCCO - som240_1_b13 - IO_L2N_AD14N_45  PMOD2_4
set_property IOSTANDARD LVCMOS33 [get_ports {vga_color_0[3]}] ;

######################## PMOD 2 Lower ########################
set_property PACKAGE_PIN H11      [get_ports {vga_color_0[8]}] ;# Bank  45 VCCO - som240_1_b13 - IO_L3P_AD13P_45  PMOD2_5
set_property IOSTANDARD LVCMOS33 [get_ports {vga_color_0[8]}] ;

set_property PACKAGE_PIN G10      [get_ports {vga_color_0[9]}] ;# Bank  45 VCCO - som240_1_b13 - IO_L3N_AD13N_45  PMOD2_6
set_property IOSTANDARD LVCMOS33 [get_ports {vga_color_0[9]}] ;

set_property PACKAGE_PIN F12      [get_ports {vga_color_0[10]}] ;# Bank  45 VCCO - som240_1_b13 - IO_L6P_HDGC_45   PMOD2_7
set_property IOSTANDARD LVCMOS33 [get_ports {vga_color_0[10]}] ;

set_property PACKAGE_PIN F11      [get_ports {vga_color_0[11]}] ;# Bank  45 VCCO - som240_1_b13 - IO_L6N_HDGC_45   PMOD2_8
set_property IOSTANDARD LVCMOS33 [get_ports {vga_color_0[11]}] ;

######################## PMOD 3 Upper ########################
set_property PACKAGE_PIN AE12     [get_ports {sel_color}] ;# Bank  43 VCCO - som240_2_b59 - IO_L5P_HDGC_AD7P_43 PMOD3_1
set_property IOSTANDARD LVCMOS33 [get_ports {sel_color}] ;

#set_property PACKAGE_PIN AF12     [get_ports {parada_pie_0}] ;# Bank  43 VCCO - som240_2_b59 - IO_L5N_HDGC_AD7N_43 PMOD3_2
#set_property IOSTANDARD LVCMOS33 [get_ports {parada_pie_0}] ;

#set_property PACKAGE_PIN AG10     [get_ports "som240_2_d46"] ;# Bank  43 VCCO - som240_2_b59 - IO_L1P_AD11P_43     PMOD3_3
#set_property PACKAGE_PIN AH10     [get_ports "som240_2_d48"] ;# Bank  43 VCCO - som240_2_b59 - IO_L1N_AD11N_43     PMOD3_4

#set_property PACKAGE_PIN AF11     [get_ports "som240_2_d49"] ;# Bank  43 VCCO - som240_2_b59 - IO_L2P_AD10P_43     PMOD3_5
#set_property PACKAGE_PIN AG11     [get_ports "som240_2_d50"] ;# Bank  43 VCCO - som240_2_b59 - IO_L2N_AD10N_43     PMOD3_6
#set_property PACKAGE_PIN AH12     [get_ports "som240_2_c46"] ;# Bank  43 VCCO - som240_2_b59 - IO_L3P_AD9P_43      PMOD3_7
#set_property PACKAGE_PIN AH11     [get_ports "som240_2_c47"] ;# Bank  43 VCCO - som240_2_b59 - IO_L3N_AD9N_43      PMOD3_8

#set_property PACKAGE_PIN AC12     [get_ports "som240_2_c48"] ;# Bank  43 VCCO - som240_2_b59 - IO_L6P_HDGC_AD6P_43 PMOD4_1
#set_property PACKAGE_PIN AD12     [get_ports "som240_2_c50"] ;# Bank  43 VCCO - som240_2_b59 - IO_L6N_HDGC_AD6N_43 PMOD4_2
#set_property PACKAGE_PIN AE10     [get_ports "som240_2_c51"] ;# Bank  43 VCCO - som240_2_b59 - IO_L4P_AD8P_43      PMOD4_3
#set_property PACKAGE_PIN AF10     [get_ports "som240_2_c52"] ;# Bank  43 VCCO - som240_2_b59 - IO_L4N_AD8N_43      PMOD4_4
#set_property PACKAGE_PIN AD11     [get_ports "som240_2_b44"] ;# Bank  43 VCCO - som240_2_b59 - IO_L7P_HDGC_AD5P_43 PMOD4_5
#set_property PACKAGE_PIN AD10     [get_ports "som240_2_b45"] ;# Bank  43 VCCO - som240_2_b59 - IO_L7N_HDGC_AD5N_43 PMOD4_6
#set_property PACKAGE_PIN AA11     [get_ports "som240_2_b46"] ;# Bank  43 VCCO - som240_2_b59 - IO_L9P_AD3P_43      PMOD4_7
#set_property PACKAGE_PIN AA10     [get_ports "som240_2_b48"] ;# Bank  43 VCCO - som240_2_b59 - IO_L9N_AD3N_43      PMOD4_8