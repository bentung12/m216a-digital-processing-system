# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.19-s055_1 on Sat Dec 05 01:02:08 PST 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design Project_Top

create_clock -name "clk" -period 0.6 -waveform {0.0 0.3} [get_ports clk]
set_load -pin_load 0.12329999999999999 [get_ports req_ready]
set_load -pin_load 0.12329999999999999 [get_ports resp_valid]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[64]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[63]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[62]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[61]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[60]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[59]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[58]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[57]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[56]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[55]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[54]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[53]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[52]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[51]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[50]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[49]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[48]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[47]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[46]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[45]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[44]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[43]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[42]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[41]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[40]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[39]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[38]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[37]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[36]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[35]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[34]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[33]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[32]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[31]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[30]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[29]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[28]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[27]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[26]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[25]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[24]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[23]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[22]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[21]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[20]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[19]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[18]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[17]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[16]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[15]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[14]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[13]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[12]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[11]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[10]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[9]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[8]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[7]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[6]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[5]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[4]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[3]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[2]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[1]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_data[0]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_unit[1]}]
set_load -pin_load 0.12329999999999999 [get_ports {resp_unit[0]}]
set_max_delay 0.6 -through [list \
  [get_pins {u_pwr/fu_wake_done[0]}]  \
  [get_pins {u_pwr/fu_wake_done[1]}]  \
  [get_pins {u_pwr/fu_wake_done[2]}]  \
  [get_pins {u_pwr/fu_waking[0]}]  \
  [get_pins {u_pwr/fu_waking[1]}]  \
  [get_pins {u_pwr/fu_waking[2]}]  \
  [get_pins {u_pwr/fu_active[0]}]  \
  [get_pins {u_pwr/fu_active[1]}]  \
  [get_pins {u_pwr/fu_active[2]}]  \
  [get_pins {u_pwr/sleep_req[0]}]  \
  [get_pins {u_pwr/sleep_req[1]}]  \
  [get_pins {u_pwr/sleep_req[2]}]  \
  [get_pins {u_pwr/wake_req[0]}]  \
  [get_pins {u_pwr/wake_req[1]}]  \
  [get_pins {u_pwr/wake_req[2]}]  \
  [get_pins u_pwr/reset_n]  \
  [get_pins u_pwr/clk]  \
  [get_pins u_fifo/empty]  \
  [get_pins u_fifo/full]  \
  [get_pins {u_fifo/data_out[0]}]  \
  [get_pins {u_fifo/data_out[1]}]  \
  [get_pins {u_fifo/data_out[2]}]  \
  [get_pins {u_fifo/data_out[3]}]  \
  [get_pins {u_fifo/data_out[4]}]  \
  [get_pins {u_fifo/data_out[5]}]  \
  [get_pins {u_fifo/data_out[6]}]  \
  [get_pins {u_fifo/data_out[7]}]  \
  [get_pins {u_fifo/data_out[8]}]  \
  [get_pins {u_fifo/data_out[9]}]  \
  [get_pins {u_fifo/data_out[10]}]  \
  [get_pins {u_fifo/data_out[11]}]  \
  [get_pins {u_fifo/data_out[12]}]  \
  [get_pins {u_fifo/data_out[13]}]  \
  [get_pins {u_fifo/data_out[14]}]  \
  [get_pins {u_fifo/data_out[15]}]  \
  [get_pins {u_fifo/data_out[16]}]  \
  [get_pins {u_fifo/data_out[17]}]  \
  [get_pins {u_fifo/data_out[18]}]  \
  [get_pins {u_fifo/data_out[19]}]  \
  [get_pins {u_fifo/data_out[20]}]  \
  [get_pins {u_fifo/data_out[21]}]  \
  [get_pins {u_fifo/data_out[22]}]  \
  [get_pins {u_fifo/data_out[23]}]  \
  [get_pins {u_fifo/data_out[24]}]  \
  [get_pins {u_fifo/data_out[25]}]  \
  [get_pins {u_fifo/data_out[26]}]  \
  [get_pins {u_fifo/data_out[27]}]  \
  [get_pins {u_fifo/data_out[28]}]  \
  [get_pins {u_fifo/data_out[29]}]  \
  [get_pins {u_fifo/data_out[30]}]  \
  [get_pins {u_fifo/data_out[31]}]  \
  [get_pins {u_fifo/data_out[32]}]  \
  [get_pins {u_fifo/data_out[33]}]  \
  [get_pins {u_fifo/data_out[34]}]  \
  [get_pins {u_fifo/data_out[35]}]  \
  [get_pins {u_fifo/data_out[36]}]  \
  [get_pins {u_fifo/data_out[37]}]  \
  [get_pins {u_fifo/data_out[38]}]  \
  [get_pins {u_fifo/data_out[39]}]  \
  [get_pins {u_fifo/data_out[40]}]  \
  [get_pins {u_fifo/data_out[41]}]  \
  [get_pins {u_fifo/data_out[42]}]  \
  [get_pins {u_fifo/data_out[43]}]  \
  [get_pins {u_fifo/data_out[44]}]  \
  [get_pins {u_fifo/data_out[45]}]  \
  [get_pins {u_fifo/data_out[46]}]  \
  [get_pins {u_fifo/data_out[47]}]  \
  [get_pins {u_fifo/data_out[48]}]  \
  [get_pins {u_fifo/data_out[49]}]  \
  [get_pins {u_fifo/data_out[50]}]  \
  [get_pins {u_fifo/data_out[51]}]  \
  [get_pins {u_fifo/data_out[52]}]  \
  [get_pins {u_fifo/data_out[53]}]  \
  [get_pins {u_fifo/data_out[54]}]  \
  [get_pins {u_fifo/data_out[55]}]  \
  [get_pins {u_fifo/data_out[56]}]  \
  [get_pins {u_fifo/data_out[57]}]  \
  [get_pins {u_fifo/data_out[58]}]  \
  [get_pins {u_fifo/data_out[59]}]  \
  [get_pins {u_fifo/data_out[60]}]  \
  [get_pins {u_fifo/data_out[61]}]  \
  [get_pins {u_fifo/data_out[62]}]  \
  [get_pins {u_fifo/data_out[63]}]  \
  [get_pins {u_fifo/data_out[64]}]  \
  [get_pins {u_fifo/data_out[65]}]  \
  [get_pins {u_fifo/data_out[66]}]  \
  [get_pins {u_fifo/data_out[67]}]  \
  [get_pins {u_fifo/data_out[68]}]  \
  [get_pins {u_fifo/data_out[69]}]  \
  [get_pins {u_fifo/data_out[70]}]  \
  [get_pins {u_fifo/data_out[71]}]  \
  [get_pins {u_fifo/data_out[72]}]  \
  [get_pins {u_fifo/data_out[73]}]  \
  [get_pins {u_fifo/data_out[74]}]  \
  [get_pins {u_fifo/data_out[75]}]  \
  [get_pins {u_fifo/data_out[76]}]  \
  [get_pins {u_fifo/data_out[77]}]  \
  [get_pins {u_fifo/data_out[78]}]  \
  [get_pins {u_fifo/data_out[79]}]  \
  [get_pins {u_fifo/data_out[80]}]  \
  [get_pins {u_fifo/data_out[81]}]  \
  [get_pins {u_fifo/data_out[82]}]  \
  [get_pins {u_fifo/data_out[83]}]  \
  [get_pins {u_fifo/data_out[84]}]  \
  [get_pins {u_fifo/data_out[85]}]  \
  [get_pins {u_fifo/data_out[86]}]  \
  [get_pins {u_fifo/data_out[87]}]  \
  [get_pins {u_fifo/data_out[88]}]  \
  [get_pins {u_fifo/data_out[89]}]  \
  [get_pins {u_fifo/data_out[90]}]  \
  [get_pins {u_fifo/data_out[91]}]  \
  [get_pins {u_fifo/data_out[92]}]  \
  [get_pins {u_fifo/data_out[93]}]  \
  [get_pins {u_fifo/data_out[94]}]  \
  [get_pins {u_fifo/data_out[95]}]  \
  [get_pins {u_fifo/data_out[96]}]  \
  [get_pins {u_fifo/data_out[97]}]  \
  [get_pins {u_fifo/data_out[98]}]  \
  [get_pins {u_fifo/data_out[99]}]  \
  [get_pins {u_fifo/data_out[100]}]  \
  [get_pins {u_fifo/data_out[101]}]  \
  [get_pins {u_fifo/data_out[102]}]  \
  [get_pins {u_fifo/data_out[103]}]  \
  [get_pins {u_fifo/data_out[104]}]  \
  [get_pins {u_fifo/data_out[105]}]  \
  [get_pins {u_fifo/data_out[106]}]  \
  [get_pins {u_fifo/data_out[107]}]  \
  [get_pins {u_fifo/data_out[108]}]  \
  [get_pins {u_fifo/data_out[109]}]  \
  [get_pins {u_fifo/data_out[110]}]  \
  [get_pins {u_fifo/data_out[111]}]  \
  [get_pins {u_fifo/data_out[112]}]  \
  [get_pins {u_fifo/data_out[113]}]  \
  [get_pins {u_fifo/data_out[114]}]  \
  [get_pins {u_fifo/data_out[115]}]  \
  [get_pins {u_fifo/data_out[116]}]  \
  [get_pins {u_fifo/data_out[117]}]  \
  [get_pins {u_fifo/data_out[118]}]  \
  [get_pins {u_fifo/data_out[119]}]  \
  [get_pins {u_fifo/data_out[120]}]  \
  [get_pins {u_fifo/data_out[121]}]  \
  [get_pins {u_fifo/data_out[122]}]  \
  [get_pins {u_fifo/data_out[123]}]  \
  [get_pins {u_fifo/data_out[124]}]  \
  [get_pins {u_fifo/data_out[125]}]  \
  [get_pins {u_fifo/data_out[126]}]  \
  [get_pins {u_fifo/data_out[127]}]  \
  [get_pins {u_fifo/data_out[128]}]  \
  [get_pins {u_fifo/data_out[129]}]  \
  [get_pins {u_fifo/data_out[130]}]  \
  [get_pins {u_fifo/data_in[0]}]  \
  [get_pins {u_fifo/data_in[1]}]  \
  [get_pins {u_fifo/data_in[2]}]  \
  [get_pins {u_fifo/data_in[3]}]  \
  [get_pins {u_fifo/data_in[4]}]  \
  [get_pins {u_fifo/data_in[5]}]  \
  [get_pins {u_fifo/data_in[6]}]  \
  [get_pins {u_fifo/data_in[7]}]  \
  [get_pins {u_fifo/data_in[8]}]  \
  [get_pins {u_fifo/data_in[9]}]  \
  [get_pins {u_fifo/data_in[10]}]  \
  [get_pins {u_fifo/data_in[11]}]  \
  [get_pins {u_fifo/data_in[12]}]  \
  [get_pins {u_fifo/data_in[13]}]  \
  [get_pins {u_fifo/data_in[14]}]  \
  [get_pins {u_fifo/data_in[15]}]  \
  [get_pins {u_fifo/data_in[16]}]  \
  [get_pins {u_fifo/data_in[17]}]  \
  [get_pins {u_fifo/data_in[18]}]  \
  [get_pins {u_fifo/data_in[19]}]  \
  [get_pins {u_fifo/data_in[20]}]  \
  [get_pins {u_fifo/data_in[21]}]  \
  [get_pins {u_fifo/data_in[22]}]  \
  [get_pins {u_fifo/data_in[23]}]  \
  [get_pins {u_fifo/data_in[24]}]  \
  [get_pins {u_fifo/data_in[25]}]  \
  [get_pins {u_fifo/data_in[26]}]  \
  [get_pins {u_fifo/data_in[27]}]  \
  [get_pins {u_fifo/data_in[28]}]  \
  [get_pins {u_fifo/data_in[29]}]  \
  [get_pins {u_fifo/data_in[30]}]  \
  [get_pins {u_fifo/data_in[31]}]  \
  [get_pins {u_fifo/data_in[32]}]  \
  [get_pins {u_fifo/data_in[33]}]  \
  [get_pins {u_fifo/data_in[34]}]  \
  [get_pins {u_fifo/data_in[35]}]  \
  [get_pins {u_fifo/data_in[36]}]  \
  [get_pins {u_fifo/data_in[37]}]  \
  [get_pins {u_fifo/data_in[38]}]  \
  [get_pins {u_fifo/data_in[39]}]  \
  [get_pins {u_fifo/data_in[40]}]  \
  [get_pins {u_fifo/data_in[41]}]  \
  [get_pins {u_fifo/data_in[42]}]  \
  [get_pins {u_fifo/data_in[43]}]  \
  [get_pins {u_fifo/data_in[44]}]  \
  [get_pins {u_fifo/data_in[45]}]  \
  [get_pins {u_fifo/data_in[46]}]  \
  [get_pins {u_fifo/data_in[47]}]  \
  [get_pins {u_fifo/data_in[48]}]  \
  [get_pins {u_fifo/data_in[49]}]  \
  [get_pins {u_fifo/data_in[50]}]  \
  [get_pins {u_fifo/data_in[51]}]  \
  [get_pins {u_fifo/data_in[52]}]  \
  [get_pins {u_fifo/data_in[53]}]  \
  [get_pins {u_fifo/data_in[54]}]  \
  [get_pins {u_fifo/data_in[55]}]  \
  [get_pins {u_fifo/data_in[56]}]  \
  [get_pins {u_fifo/data_in[57]}]  \
  [get_pins {u_fifo/data_in[58]}]  \
  [get_pins {u_fifo/data_in[59]}]  \
  [get_pins {u_fifo/data_in[60]}]  \
  [get_pins {u_fifo/data_in[61]}]  \
  [get_pins {u_fifo/data_in[62]}]  \
  [get_pins {u_fifo/data_in[63]}]  \
  [get_pins {u_fifo/data_in[64]}]  \
  [get_pins {u_fifo/data_in[65]}]  \
  [get_pins {u_fifo/data_in[66]}]  \
  [get_pins {u_fifo/data_in[67]}]  \
  [get_pins {u_fifo/data_in[68]}]  \
  [get_pins {u_fifo/data_in[69]}]  \
  [get_pins {u_fifo/data_in[70]}]  \
  [get_pins {u_fifo/data_in[71]}]  \
  [get_pins {u_fifo/data_in[72]}]  \
  [get_pins {u_fifo/data_in[73]}]  \
  [get_pins {u_fifo/data_in[74]}]  \
  [get_pins {u_fifo/data_in[75]}]  \
  [get_pins {u_fifo/data_in[76]}]  \
  [get_pins {u_fifo/data_in[77]}]  \
  [get_pins {u_fifo/data_in[78]}]  \
  [get_pins {u_fifo/data_in[79]}]  \
  [get_pins {u_fifo/data_in[80]}]  \
  [get_pins {u_fifo/data_in[81]}]  \
  [get_pins {u_fifo/data_in[82]}]  \
  [get_pins {u_fifo/data_in[83]}]  \
  [get_pins {u_fifo/data_in[84]}]  \
  [get_pins {u_fifo/data_in[85]}]  \
  [get_pins {u_fifo/data_in[86]}]  \
  [get_pins {u_fifo/data_in[87]}]  \
  [get_pins {u_fifo/data_in[88]}]  \
  [get_pins {u_fifo/data_in[89]}]  \
  [get_pins {u_fifo/data_in[90]}]  \
  [get_pins {u_fifo/data_in[91]}]  \
  [get_pins {u_fifo/data_in[92]}]  \
  [get_pins {u_fifo/data_in[93]}]  \
  [get_pins {u_fifo/data_in[94]}]  \
  [get_pins {u_fifo/data_in[95]}]  \
  [get_pins {u_fifo/data_in[96]}]  \
  [get_pins {u_fifo/data_in[97]}]  \
  [get_pins {u_fifo/data_in[98]}]  \
  [get_pins {u_fifo/data_in[99]}]  \
  [get_pins {u_fifo/data_in[100]}]  \
  [get_pins {u_fifo/data_in[101]}]  \
  [get_pins {u_fifo/data_in[102]}]  \
  [get_pins {u_fifo/data_in[103]}]  \
  [get_pins {u_fifo/data_in[104]}]  \
  [get_pins {u_fifo/data_in[105]}]  \
  [get_pins {u_fifo/data_in[106]}]  \
  [get_pins {u_fifo/data_in[107]}]  \
  [get_pins {u_fifo/data_in[108]}]  \
  [get_pins {u_fifo/data_in[109]}]  \
  [get_pins {u_fifo/data_in[110]}]  \
  [get_pins {u_fifo/data_in[111]}]  \
  [get_pins {u_fifo/data_in[112]}]  \
  [get_pins {u_fifo/data_in[113]}]  \
  [get_pins {u_fifo/data_in[114]}]  \
  [get_pins {u_fifo/data_in[115]}]  \
  [get_pins {u_fifo/data_in[116]}]  \
  [get_pins {u_fifo/data_in[117]}]  \
  [get_pins {u_fifo/data_in[118]}]  \
  [get_pins {u_fifo/data_in[119]}]  \
  [get_pins {u_fifo/data_in[120]}]  \
  [get_pins {u_fifo/data_in[121]}]  \
  [get_pins {u_fifo/data_in[122]}]  \
  [get_pins {u_fifo/data_in[123]}]  \
  [get_pins {u_fifo/data_in[124]}]  \
  [get_pins {u_fifo/data_in[125]}]  \
  [get_pins {u_fifo/data_in[126]}]  \
  [get_pins {u_fifo/data_in[127]}]  \
  [get_pins {u_fifo/data_in[128]}]  \
  [get_pins {u_fifo/data_in[129]}]  \
  [get_pins {u_fifo/data_in[130]}]  \
  [get_pins u_fifo/pop]  \
  [get_pins u_fifo/push]  \
  [get_pins u_fifo/reset_n]  \
  [get_pins u_fifo/clk]  \
  [get_pins {u_disp/resp_unit[0]}]  \
  [get_pins {u_disp/resp_unit[1]}]  \
  [get_pins {u_disp/resp_data[0]}]  \
  [get_pins {u_disp/resp_data[1]}]  \
  [get_pins {u_disp/resp_data[2]}]  \
  [get_pins {u_disp/resp_data[3]}]  \
  [get_pins {u_disp/resp_data[4]}]  \
  [get_pins {u_disp/resp_data[5]}]  \
  [get_pins {u_disp/resp_data[6]}]  \
  [get_pins {u_disp/resp_data[7]}]  \
  [get_pins {u_disp/resp_data[8]}]  \
  [get_pins {u_disp/resp_data[9]}]  \
  [get_pins {u_disp/resp_data[10]}]  \
  [get_pins {u_disp/resp_data[11]}]  \
  [get_pins {u_disp/resp_data[12]}]  \
  [get_pins {u_disp/resp_data[13]}]  \
  [get_pins {u_disp/resp_data[14]}]  \
  [get_pins {u_disp/resp_data[15]}]  \
  [get_pins {u_disp/resp_data[16]}]  \
  [get_pins {u_disp/resp_data[17]}]  \
  [get_pins {u_disp/resp_data[18]}]  \
  [get_pins {u_disp/resp_data[19]}]  \
  [get_pins {u_disp/resp_data[20]}]  \
  [get_pins {u_disp/resp_data[21]}]  \
  [get_pins {u_disp/resp_data[22]}]  \
  [get_pins {u_disp/resp_data[23]}]  \
  [get_pins {u_disp/resp_data[24]}]  \
  [get_pins {u_disp/resp_data[25]}]  \
  [get_pins {u_disp/resp_data[26]}]  \
  [get_pins {u_disp/resp_data[27]}]  \
  [get_pins {u_disp/resp_data[28]}]  \
  [get_pins {u_disp/resp_data[29]}]  \
  [get_pins {u_disp/resp_data[30]}]  \
  [get_pins {u_disp/resp_data[31]}]  \
  [get_pins {u_disp/resp_data[32]}]  \
  [get_pins {u_disp/resp_data[33]}]  \
  [get_pins {u_disp/resp_data[34]}]  \
  [get_pins {u_disp/resp_data[35]}]  \
  [get_pins {u_disp/resp_data[36]}]  \
  [get_pins {u_disp/resp_data[37]}]  \
  [get_pins {u_disp/resp_data[38]}]  \
  [get_pins {u_disp/resp_data[39]}]  \
  [get_pins {u_disp/resp_data[40]}]  \
  [get_pins {u_disp/resp_data[41]}]  \
  [get_pins {u_disp/resp_data[42]}]  \
  [get_pins {u_disp/resp_data[43]}]  \
  [get_pins {u_disp/resp_data[44]}]  \
  [get_pins {u_disp/resp_data[45]}]  \
  [get_pins {u_disp/resp_data[46]}]  \
  [get_pins {u_disp/resp_data[47]}]  \
  [get_pins {u_disp/resp_data[48]}]  \
  [get_pins {u_disp/resp_data[49]}]  \
  [get_pins {u_disp/resp_data[50]}]  \
  [get_pins {u_disp/resp_data[51]}]  \
  [get_pins {u_disp/resp_data[52]}]  \
  [get_pins {u_disp/resp_data[53]}]  \
  [get_pins {u_disp/resp_data[54]}]  \
  [get_pins {u_disp/resp_data[55]}]  \
  [get_pins {u_disp/resp_data[56]}]  \
  [get_pins {u_disp/resp_data[57]}]  \
  [get_pins {u_disp/resp_data[58]}]  \
  [get_pins {u_disp/resp_data[59]}]  \
  [get_pins {u_disp/resp_data[60]}]  \
  [get_pins {u_disp/resp_data[61]}]  \
  [get_pins {u_disp/resp_data[62]}]  \
  [get_pins {u_disp/resp_data[63]}]  \
  [get_pins {u_disp/resp_data[64]}]  \
  [get_pins u_disp/resp_valid]  \
  [get_pins {u_disp/reg_wdata[0]}]  \
  [get_pins {u_disp/reg_wdata[1]}]  \
  [get_pins {u_disp/reg_wdata[2]}]  \
  [get_pins {u_disp/reg_wdata[3]}]  \
  [get_pins {u_disp/reg_wdata[4]}]  \
  [get_pins {u_disp/reg_wdata[5]}]  \
  [get_pins {u_disp/reg_wdata[6]}]  \
  [get_pins {u_disp/reg_wdata[7]}]  \
  [get_pins {u_disp/reg_wdata[8]}]  \
  [get_pins {u_disp/reg_wdata[9]}]  \
  [get_pins {u_disp/reg_wdata[10]}]  \
  [get_pins {u_disp/reg_wdata[11]}]  \
  [get_pins {u_disp/reg_wdata[12]}]  \
  [get_pins {u_disp/reg_wdata[13]}]  \
  [get_pins {u_disp/reg_wdata[14]}]  \
  [get_pins {u_disp/reg_wdata[15]}]  \
  [get_pins {u_disp/reg_addr[0]}]  \
  [get_pins {u_disp/reg_addr[1]}]  \
  [get_pins {u_disp/reg_addr[2]}]  \
  [get_pins {u_disp/reg_addr[3]}]  \
  [get_pins u_disp/reg_write]  \
  [get_pins {u_disp/alu_op[0]}]  \
  [get_pins {u_disp/alu_op[1]}]  \
  [get_pins {u_disp/alu_op[2]}]  \
  [get_pins {u_disp/alu_b[0]}]  \
  [get_pins {u_disp/alu_b[1]}]  \
  [get_pins {u_disp/alu_b[2]}]  \
  [get_pins {u_disp/alu_b[3]}]  \
  [get_pins {u_disp/alu_b[4]}]  \
  [get_pins {u_disp/alu_b[5]}]  \
  [get_pins {u_disp/alu_b[6]}]  \
  [get_pins {u_disp/alu_b[7]}]  \
  [get_pins {u_disp/alu_a[0]}]  \
  [get_pins {u_disp/alu_a[1]}]  \
  [get_pins {u_disp/alu_a[2]}]  \
  [get_pins {u_disp/alu_a[3]}]  \
  [get_pins {u_disp/alu_a[4]}]  \
  [get_pins {u_disp/alu_a[5]}]  \
  [get_pins {u_disp/alu_a[6]}]  \
  [get_pins {u_disp/alu_a[7]}]  \
  [get_pins u_disp/add_cin]  \
  [get_pins {u_disp/add_b[0]}]  \
  [get_pins {u_disp/add_b[1]}]  \
  [get_pins {u_disp/add_b[2]}]  \
  [get_pins {u_disp/add_b[3]}]  \
  [get_pins {u_disp/add_b[4]}]  \
  [get_pins {u_disp/add_b[5]}]  \
  [get_pins {u_disp/add_b[6]}]  \
  [get_pins {u_disp/add_b[7]}]  \
  [get_pins {u_disp/add_b[8]}]  \
  [get_pins {u_disp/add_b[9]}]  \
  [get_pins {u_disp/add_b[10]}]  \
  [get_pins {u_disp/add_b[11]}]  \
  [get_pins {u_disp/add_b[12]}]  \
  [get_pins {u_disp/add_b[13]}]  \
  [get_pins {u_disp/add_b[14]}]  \
  [get_pins {u_disp/add_b[15]}]  \
  [get_pins {u_disp/add_b[16]}]  \
  [get_pins {u_disp/add_b[17]}]  \
  [get_pins {u_disp/add_b[18]}]  \
  [get_pins {u_disp/add_b[19]}]  \
  [get_pins {u_disp/add_b[20]}]  \
  [get_pins {u_disp/add_b[21]}]  \
  [get_pins {u_disp/add_b[22]}]  \
  [get_pins {u_disp/add_b[23]}]  \
  [get_pins {u_disp/add_b[24]}]  \
  [get_pins {u_disp/add_b[25]}]  \
  [get_pins {u_disp/add_b[26]}]  \
  [get_pins {u_disp/add_b[27]}]  \
  [get_pins {u_disp/add_b[28]}]  \
  [get_pins {u_disp/add_b[29]}]  \
  [get_pins {u_disp/add_b[30]}]  \
  [get_pins {u_disp/add_b[31]}]  \
  [get_pins {u_disp/add_b[32]}]  \
  [get_pins {u_disp/add_b[33]}]  \
  [get_pins {u_disp/add_b[34]}]  \
  [get_pins {u_disp/add_b[35]}]  \
  [get_pins {u_disp/add_b[36]}]  \
  [get_pins {u_disp/add_b[37]}]  \
  [get_pins {u_disp/add_b[38]}]  \
  [get_pins {u_disp/add_b[39]}]  \
  [get_pins {u_disp/add_b[40]}]  \
  [get_pins {u_disp/add_b[41]}]  \
  [get_pins {u_disp/add_b[42]}]  \
  [get_pins {u_disp/add_b[43]}]  \
  [get_pins {u_disp/add_b[44]}]  \
  [get_pins {u_disp/add_b[45]}]  \
  [get_pins {u_disp/add_b[46]}]  \
  [get_pins {u_disp/add_b[47]}]  \
  [get_pins {u_disp/add_b[48]}]  \
  [get_pins {u_disp/add_b[49]}]  \
  [get_pins {u_disp/add_b[50]}]  \
  [get_pins {u_disp/add_b[51]}]  \
  [get_pins {u_disp/add_b[52]}]  \
  [get_pins {u_disp/add_b[53]}]  \
  [get_pins {u_disp/add_b[54]}]  \
  [get_pins {u_disp/add_b[55]}]  \
  [get_pins {u_disp/add_b[56]}]  \
  [get_pins {u_disp/add_b[57]}]  \
  [get_pins {u_disp/add_b[58]}]  \
  [get_pins {u_disp/add_b[59]}]  \
  [get_pins {u_disp/add_b[60]}]  \
  [get_pins {u_disp/add_b[61]}]  \
  [get_pins {u_disp/add_b[62]}]  \
  [get_pins {u_disp/add_b[63]}]  \
  [get_pins {u_disp/add_a[0]}]  \
  [get_pins {u_disp/add_a[1]}]  \
  [get_pins {u_disp/add_a[2]}]  \
  [get_pins {u_disp/add_a[3]}]  \
  [get_pins {u_disp/add_a[4]}]  \
  [get_pins {u_disp/add_a[5]}]  \
  [get_pins {u_disp/add_a[6]}]  \
  [get_pins {u_disp/add_a[7]}]  \
  [get_pins {u_disp/add_a[8]}]  \
  [get_pins {u_disp/add_a[9]}]  \
  [get_pins {u_disp/add_a[10]}]  \
  [get_pins {u_disp/add_a[11]}]  \
  [get_pins {u_disp/add_a[12]}]  \
  [get_pins {u_disp/add_a[13]}]  \
  [get_pins {u_disp/add_a[14]}]  \
  [get_pins {u_disp/add_a[15]}]  \
  [get_pins {u_disp/add_a[16]}]  \
  [get_pins {u_disp/add_a[17]}]  \
  [get_pins {u_disp/add_a[18]}]  \
  [get_pins {u_disp/add_a[19]}]  \
  [get_pins {u_disp/add_a[20]}]  \
  [get_pins {u_disp/add_a[21]}]  \
  [get_pins {u_disp/add_a[22]}]  \
  [get_pins {u_disp/add_a[23]}]  \
  [get_pins {u_disp/add_a[24]}]  \
  [get_pins {u_disp/add_a[25]}]  \
  [get_pins {u_disp/add_a[26]}]  \
  [get_pins {u_disp/add_a[27]}]  \
  [get_pins {u_disp/add_a[28]}]  \
  [get_pins {u_disp/add_a[29]}]  \
  [get_pins {u_disp/add_a[30]}]  \
  [get_pins {u_disp/add_a[31]}]  \
  [get_pins {u_disp/add_a[32]}]  \
  [get_pins {u_disp/add_a[33]}]  \
  [get_pins {u_disp/add_a[34]}]  \
  [get_pins {u_disp/add_a[35]}]  \
  [get_pins {u_disp/add_a[36]}]  \
  [get_pins {u_disp/add_a[37]}]  \
  [get_pins {u_disp/add_a[38]}]  \
  [get_pins {u_disp/add_a[39]}]  \
  [get_pins {u_disp/add_a[40]}]  \
  [get_pins {u_disp/add_a[41]}]  \
  [get_pins {u_disp/add_a[42]}]  \
  [get_pins {u_disp/add_a[43]}]  \
  [get_pins {u_disp/add_a[44]}]  \
  [get_pins {u_disp/add_a[45]}]  \
  [get_pins {u_disp/add_a[46]}]  \
  [get_pins {u_disp/add_a[47]}]  \
  [get_pins {u_disp/add_a[48]}]  \
  [get_pins {u_disp/add_a[49]}]  \
  [get_pins {u_disp/add_a[50]}]  \
  [get_pins {u_disp/add_a[51]}]  \
  [get_pins {u_disp/add_a[52]}]  \
  [get_pins {u_disp/add_a[53]}]  \
  [get_pins {u_disp/add_a[54]}]  \
  [get_pins {u_disp/add_a[55]}]  \
  [get_pins {u_disp/add_a[56]}]  \
  [get_pins {u_disp/add_a[57]}]  \
  [get_pins {u_disp/add_a[58]}]  \
  [get_pins {u_disp/add_a[59]}]  \
  [get_pins {u_disp/add_a[60]}]  \
  [get_pins {u_disp/add_a[61]}]  \
  [get_pins {u_disp/add_a[62]}]  \
  [get_pins {u_disp/add_a[63]}]  \
  [get_pins {u_disp/fu_start[0]}]  \
  [get_pins {u_disp/fu_start[1]}]  \
  [get_pins {u_disp/fu_start[2]}]  \
  [get_pins {u_disp/sleep_req[0]}]  \
  [get_pins {u_disp/sleep_req[1]}]  \
  [get_pins {u_disp/sleep_req[2]}]  \
  [get_pins {u_disp/wake_req[0]}]  \
  [get_pins {u_disp/wake_req[1]}]  \
  [get_pins {u_disp/wake_req[2]}]  \
  [get_pins u_disp/fifo_pop]  \
  [get_pins {u_disp/reg_result[0]}]  \
  [get_pins {u_disp/reg_result[1]}]  \
  [get_pins {u_disp/reg_result[2]}]  \
  [get_pins {u_disp/reg_result[3]}]  \
  [get_pins {u_disp/reg_result[4]}]  \
  [get_pins {u_disp/reg_result[5]}]  \
  [get_pins {u_disp/reg_result[6]}]  \
  [get_pins {u_disp/reg_result[7]}]  \
  [get_pins {u_disp/reg_result[8]}]  \
  [get_pins {u_disp/reg_result[9]}]  \
  [get_pins {u_disp/reg_result[10]}]  \
  [get_pins {u_disp/reg_result[11]}]  \
  [get_pins {u_disp/reg_result[12]}]  \
  [get_pins {u_disp/reg_result[13]}]  \
  [get_pins {u_disp/reg_result[14]}]  \
  [get_pins {u_disp/reg_result[15]}]  \
  [get_pins {u_disp/alu_result[0]}]  \
  [get_pins {u_disp/alu_result[1]}]  \
  [get_pins {u_disp/alu_result[2]}]  \
  [get_pins {u_disp/alu_result[3]}]  \
  [get_pins {u_disp/alu_result[4]}]  \
  [get_pins {u_disp/alu_result[5]}]  \
  [get_pins {u_disp/alu_result[6]}]  \
  [get_pins {u_disp/alu_result[7]}]  \
  [get_pins {u_disp/alu_result[8]}]  \
  [get_pins {u_disp/alu_result[9]}]  \
  [get_pins {u_disp/alu_result[10]}]  \
  [get_pins {u_disp/alu_result[11]}]  \
  [get_pins {u_disp/alu_result[12]}]  \
  [get_pins {u_disp/alu_result[13]}]  \
  [get_pins {u_disp/alu_result[14]}]  \
  [get_pins {u_disp/alu_result[15]}]  \
  [get_pins {u_disp/add_result[0]}]  \
  [get_pins {u_disp/add_result[1]}]  \
  [get_pins {u_disp/add_result[2]}]  \
  [get_pins {u_disp/add_result[3]}]  \
  [get_pins {u_disp/add_result[4]}]  \
  [get_pins {u_disp/add_result[5]}]  \
  [get_pins {u_disp/add_result[6]}]  \
  [get_pins {u_disp/add_result[7]}]  \
  [get_pins {u_disp/add_result[8]}]  \
  [get_pins {u_disp/add_result[9]}]  \
  [get_pins {u_disp/add_result[10]}]  \
  [get_pins {u_disp/add_result[11]}]  \
  [get_pins {u_disp/add_result[12]}]  \
  [get_pins {u_disp/add_result[13]}]  \
  [get_pins {u_disp/add_result[14]}]  \
  [get_pins {u_disp/add_result[15]}]  \
  [get_pins {u_disp/add_result[16]}]  \
  [get_pins {u_disp/add_result[17]}]  \
  [get_pins {u_disp/add_result[18]}]  \
  [get_pins {u_disp/add_result[19]}]  \
  [get_pins {u_disp/add_result[20]}]  \
  [get_pins {u_disp/add_result[21]}]  \
  [get_pins {u_disp/add_result[22]}]  \
  [get_pins {u_disp/add_result[23]}]  \
  [get_pins {u_disp/add_result[24]}]  \
  [get_pins {u_disp/add_result[25]}]  \
  [get_pins {u_disp/add_result[26]}]  \
  [get_pins {u_disp/add_result[27]}]  \
  [get_pins {u_disp/add_result[28]}]  \
  [get_pins {u_disp/add_result[29]}]  \
  [get_pins {u_disp/add_result[30]}]  \
  [get_pins {u_disp/add_result[31]}]  \
  [get_pins {u_disp/add_result[32]}]  \
  [get_pins {u_disp/add_result[33]}]  \
  [get_pins {u_disp/add_result[34]}]  \
  [get_pins {u_disp/add_result[35]}]  \
  [get_pins {u_disp/add_result[36]}]  \
  [get_pins {u_disp/add_result[37]}]  \
  [get_pins {u_disp/add_result[38]}]  \
  [get_pins {u_disp/add_result[39]}]  \
  [get_pins {u_disp/add_result[40]}]  \
  [get_pins {u_disp/add_result[41]}]  \
  [get_pins {u_disp/add_result[42]}]  \
  [get_pins {u_disp/add_result[43]}]  \
  [get_pins {u_disp/add_result[44]}]  \
  [get_pins {u_disp/add_result[45]}]  \
  [get_pins {u_disp/add_result[46]}]  \
  [get_pins {u_disp/add_result[47]}]  \
  [get_pins {u_disp/add_result[48]}]  \
  [get_pins {u_disp/add_result[49]}]  \
  [get_pins {u_disp/add_result[50]}]  \
  [get_pins {u_disp/add_result[51]}]  \
  [get_pins {u_disp/add_result[52]}]  \
  [get_pins {u_disp/add_result[53]}]  \
  [get_pins {u_disp/add_result[54]}]  \
  [get_pins {u_disp/add_result[55]}]  \
  [get_pins {u_disp/add_result[56]}]  \
  [get_pins {u_disp/add_result[57]}]  \
  [get_pins {u_disp/add_result[58]}]  \
  [get_pins {u_disp/add_result[59]}]  \
  [get_pins {u_disp/add_result[60]}]  \
  [get_pins {u_disp/add_result[61]}]  \
  [get_pins {u_disp/add_result[62]}]  \
  [get_pins {u_disp/add_result[63]}]  \
  [get_pins {u_disp/add_result[64]}]  \
  [get_pins {u_disp/fu_done[0]}]  \
  [get_pins {u_disp/fu_done[1]}]  \
  [get_pins {u_disp/fu_done[2]}]  \
  [get_pins {u_disp/fu_wake_done[0]}]  \
  [get_pins {u_disp/fu_wake_done[1]}]  \
  [get_pins {u_disp/fu_wake_done[2]}]  \
  [get_pins {u_disp/fu_active[0]}]  \
  [get_pins {u_disp/fu_active[1]}]  \
  [get_pins {u_disp/fu_active[2]}]  \
  [get_pins {u_disp/fifo_head[0]}]  \
  [get_pins {u_disp/fifo_head[1]}]  \
  [get_pins {u_disp/fifo_head[2]}]  \
  [get_pins {u_disp/fifo_head[3]}]  \
  [get_pins {u_disp/fifo_head[4]}]  \
  [get_pins {u_disp/fifo_head[5]}]  \
  [get_pins {u_disp/fifo_head[6]}]  \
  [get_pins {u_disp/fifo_head[7]}]  \
  [get_pins {u_disp/fifo_head[8]}]  \
  [get_pins {u_disp/fifo_head[9]}]  \
  [get_pins {u_disp/fifo_head[10]}]  \
  [get_pins {u_disp/fifo_head[11]}]  \
  [get_pins {u_disp/fifo_head[12]}]  \
  [get_pins {u_disp/fifo_head[13]}]  \
  [get_pins {u_disp/fifo_head[14]}]  \
  [get_pins {u_disp/fifo_head[15]}]  \
  [get_pins {u_disp/fifo_head[16]}]  \
  [get_pins {u_disp/fifo_head[17]}]  \
  [get_pins {u_disp/fifo_head[18]}]  \
  [get_pins {u_disp/fifo_head[19]}]  \
  [get_pins {u_disp/fifo_head[20]}]  \
  [get_pins {u_disp/fifo_head[21]}]  \
  [get_pins {u_disp/fifo_head[22]}]  \
  [get_pins {u_disp/fifo_head[23]}]  \
  [get_pins {u_disp/fifo_head[24]}]  \
  [get_pins {u_disp/fifo_head[25]}]  \
  [get_pins {u_disp/fifo_head[26]}]  \
  [get_pins {u_disp/fifo_head[27]}]  \
  [get_pins {u_disp/fifo_head[28]}]  \
  [get_pins {u_disp/fifo_head[29]}]  \
  [get_pins {u_disp/fifo_head[30]}]  \
  [get_pins {u_disp/fifo_head[31]}]  \
  [get_pins {u_disp/fifo_head[32]}]  \
  [get_pins {u_disp/fifo_head[33]}]  \
  [get_pins {u_disp/fifo_head[34]}]  \
  [get_pins {u_disp/fifo_head[35]}]  \
  [get_pins {u_disp/fifo_head[36]}]  \
  [get_pins {u_disp/fifo_head[37]}]  \
  [get_pins {u_disp/fifo_head[38]}]  \
  [get_pins {u_disp/fifo_head[39]}]  \
  [get_pins {u_disp/fifo_head[40]}]  \
  [get_pins {u_disp/fifo_head[41]}]  \
  [get_pins {u_disp/fifo_head[42]}]  \
  [get_pins {u_disp/fifo_head[43]}]  \
  [get_pins {u_disp/fifo_head[44]}]  \
  [get_pins {u_disp/fifo_head[45]}]  \
  [get_pins {u_disp/fifo_head[46]}]  \
  [get_pins {u_disp/fifo_head[47]}]  \
  [get_pins {u_disp/fifo_head[48]}]  \
  [get_pins {u_disp/fifo_head[49]}]  \
  [get_pins {u_disp/fifo_head[50]}]  \
  [get_pins {u_disp/fifo_head[51]}]  \
  [get_pins {u_disp/fifo_head[52]}]  \
  [get_pins {u_disp/fifo_head[53]}]  \
  [get_pins {u_disp/fifo_head[54]}]  \
  [get_pins {u_disp/fifo_head[55]}]  \
  [get_pins {u_disp/fifo_head[56]}]  \
  [get_pins {u_disp/fifo_head[57]}]  \
  [get_pins {u_disp/fifo_head[58]}]  \
  [get_pins {u_disp/fifo_head[59]}]  \
  [get_pins {u_disp/fifo_head[60]}]  \
  [get_pins {u_disp/fifo_head[61]}]  \
  [get_pins {u_disp/fifo_head[62]}]  \
  [get_pins {u_disp/fifo_head[63]}]  \
  [get_pins {u_disp/fifo_head[64]}]  \
  [get_pins {u_disp/fifo_head[65]}]  \
  [get_pins {u_disp/fifo_head[66]}]  \
  [get_pins {u_disp/fifo_head[67]}]  \
  [get_pins {u_disp/fifo_head[68]}]  \
  [get_pins {u_disp/fifo_head[69]}]  \
  [get_pins {u_disp/fifo_head[70]}]  \
  [get_pins {u_disp/fifo_head[71]}]  \
  [get_pins {u_disp/fifo_head[72]}]  \
  [get_pins {u_disp/fifo_head[73]}]  \
  [get_pins {u_disp/fifo_head[74]}]  \
  [get_pins {u_disp/fifo_head[75]}]  \
  [get_pins {u_disp/fifo_head[76]}]  \
  [get_pins {u_disp/fifo_head[77]}]  \
  [get_pins {u_disp/fifo_head[78]}]  \
  [get_pins {u_disp/fifo_head[79]}]  \
  [get_pins {u_disp/fifo_head[80]}]  \
  [get_pins {u_disp/fifo_head[81]}]  \
  [get_pins {u_disp/fifo_head[82]}]  \
  [get_pins {u_disp/fifo_head[83]}]  \
  [get_pins {u_disp/fifo_head[84]}]  \
  [get_pins {u_disp/fifo_head[85]}]  \
  [get_pins {u_disp/fifo_head[86]}]  \
  [get_pins {u_disp/fifo_head[87]}]  \
  [get_pins {u_disp/fifo_head[88]}]  \
  [get_pins {u_disp/fifo_head[89]}]  \
  [get_pins {u_disp/fifo_head[90]}]  \
  [get_pins {u_disp/fifo_head[91]}]  \
  [get_pins {u_disp/fifo_head[92]}]  \
  [get_pins {u_disp/fifo_head[93]}]  \
  [get_pins {u_disp/fifo_head[94]}]  \
  [get_pins {u_disp/fifo_head[95]}]  \
  [get_pins {u_disp/fifo_head[96]}]  \
  [get_pins {u_disp/fifo_head[97]}]  \
  [get_pins {u_disp/fifo_head[98]}]  \
  [get_pins {u_disp/fifo_head[99]}]  \
  [get_pins {u_disp/fifo_head[100]}]  \
  [get_pins {u_disp/fifo_head[101]}]  \
  [get_pins {u_disp/fifo_head[102]}]  \
  [get_pins {u_disp/fifo_head[103]}]  \
  [get_pins {u_disp/fifo_head[104]}]  \
  [get_pins {u_disp/fifo_head[105]}]  \
  [get_pins {u_disp/fifo_head[106]}]  \
  [get_pins {u_disp/fifo_head[107]}]  \
  [get_pins {u_disp/fifo_head[108]}]  \
  [get_pins {u_disp/fifo_head[109]}]  \
  [get_pins {u_disp/fifo_head[110]}]  \
  [get_pins {u_disp/fifo_head[111]}]  \
  [get_pins {u_disp/fifo_head[112]}]  \
  [get_pins {u_disp/fifo_head[113]}]  \
  [get_pins {u_disp/fifo_head[114]}]  \
  [get_pins {u_disp/fifo_head[115]}]  \
  [get_pins {u_disp/fifo_head[116]}]  \
  [get_pins {u_disp/fifo_head[117]}]  \
  [get_pins {u_disp/fifo_head[118]}]  \
  [get_pins {u_disp/fifo_head[119]}]  \
  [get_pins {u_disp/fifo_head[120]}]  \
  [get_pins {u_disp/fifo_head[121]}]  \
  [get_pins {u_disp/fifo_head[122]}]  \
  [get_pins {u_disp/fifo_head[123]}]  \
  [get_pins {u_disp/fifo_head[124]}]  \
  [get_pins {u_disp/fifo_head[125]}]  \
  [get_pins {u_disp/fifo_head[126]}]  \
  [get_pins {u_disp/fifo_head[127]}]  \
  [get_pins {u_disp/fifo_head[128]}]  \
  [get_pins {u_disp/fifo_head[129]}]  \
  [get_pins {u_disp/fifo_head[130]}]  \
  [get_pins u_disp/fifo_empty]  \
  [get_pins u_disp/reset_n]  \
  [get_pins u_disp/clk]  \
  [get_pins {u_disp/g3/A[2]}]  \
  [get_pins {u_disp/g3/A[1]}]  \
  [get_pins {u_disp/g3/A[0]}]  \
  [get_pins {u_disp/g3/B[2]}]  \
  [get_pins {u_disp/g3/B[1]}]  \
  [get_pins {u_disp/g3/B[0]}]  \
  [get_pins {u_disp/g3/Z[2]}]  \
  [get_pins {u_disp/g3/Z[1]}]  \
  [get_pins {u_disp/g3/Z[0]}]  \
  [get_pins {u_disp/g4/A[2]}]  \
  [get_pins {u_disp/g4/A[1]}]  \
  [get_pins {u_disp/g4/A[0]}]  \
  [get_pins {u_disp/g4/B[2]}]  \
  [get_pins {u_disp/g4/B[1]}]  \
  [get_pins {u_disp/g4/B[0]}]  \
  [get_pins {u_disp/g4/Z[2]}]  \
  [get_pins {u_disp/g4/Z[1]}]  \
  [get_pins {u_disp/g4/Z[0]}]  \
  [get_pins {u_disp/g5/A[2]}]  \
  [get_pins {u_disp/g5/A[1]}]  \
  [get_pins {u_disp/g5/A[0]}]  \
  [get_pins u_disp/g5/Z]  \
  [get_pins {u_disp/g6/A[2]}]  \
  [get_pins {u_disp/g6/A[1]}]  \
  [get_pins {u_disp/g6/A[0]}]  \
  [get_pins {u_disp/g6/B[2]}]  \
  [get_pins {u_disp/g6/B[1]}]  \
  [get_pins {u_disp/g6/B[0]}]  \
  [get_pins {u_disp/g6/Z[2]}]  \
  [get_pins {u_disp/g6/Z[1]}]  \
  [get_pins {u_disp/g6/Z[0]}]  \
  [get_pins {u_disp/g7/A[2]}]  \
  [get_pins {u_disp/g7/A[1]}]  \
  [get_pins {u_disp/g7/A[0]}]  \
  [get_pins u_disp/g7/Z]  \
  [get_pins {u_disp/g10/A[15]}]  \
  [get_pins {u_disp/g10/A[14]}]  \
  [get_pins {u_disp/g10/A[13]}]  \
  [get_pins {u_disp/g10/A[12]}]  \
  [get_pins {u_disp/g10/A[11]}]  \
  [get_pins {u_disp/g10/A[10]}]  \
  [get_pins {u_disp/g10/A[9]}]  \
  [get_pins {u_disp/g10/A[8]}]  \
  [get_pins {u_disp/g10/A[7]}]  \
  [get_pins {u_disp/g10/A[6]}]  \
  [get_pins {u_disp/g10/A[5]}]  \
  [get_pins {u_disp/g10/A[4]}]  \
  [get_pins {u_disp/g10/A[3]}]  \
  [get_pins {u_disp/g10/A[2]}]  \
  [get_pins {u_disp/g10/A[1]}]  \
  [get_pins {u_disp/g10/A[0]}]  \
  [get_pins {u_disp/g10/B[15]}]  \
  [get_pins {u_disp/g10/B[14]}]  \
  [get_pins {u_disp/g10/B[13]}]  \
  [get_pins {u_disp/g10/B[12]}]  \
  [get_pins {u_disp/g10/B[11]}]  \
  [get_pins {u_disp/g10/B[10]}]  \
  [get_pins {u_disp/g10/B[9]}]  \
  [get_pins {u_disp/g10/B[8]}]  \
  [get_pins {u_disp/g10/B[7]}]  \
  [get_pins {u_disp/g10/B[6]}]  \
  [get_pins {u_disp/g10/B[5]}]  \
  [get_pins {u_disp/g10/B[4]}]  \
  [get_pins {u_disp/g10/B[3]}]  \
  [get_pins {u_disp/g10/B[2]}]  \
  [get_pins {u_disp/g10/B[1]}]  \
  [get_pins {u_disp/g10/B[0]}]  \
  [get_pins {u_disp/g10/Z[15]}]  \
  [get_pins {u_disp/g10/Z[14]}]  \
  [get_pins {u_disp/g10/Z[13]}]  \
  [get_pins {u_disp/g10/Z[12]}]  \
  [get_pins {u_disp/g10/Z[11]}]  \
  [get_pins {u_disp/g10/Z[10]}]  \
  [get_pins {u_disp/g10/Z[9]}]  \
  [get_pins {u_disp/g10/Z[8]}]  \
  [get_pins {u_disp/g10/Z[7]}]  \
  [get_pins {u_disp/g10/Z[6]}]  \
  [get_pins {u_disp/g10/Z[5]}]  \
  [get_pins {u_disp/g10/Z[4]}]  \
  [get_pins {u_disp/g10/Z[3]}]  \
  [get_pins {u_disp/g10/Z[2]}]  \
  [get_pins {u_disp/g10/Z[1]}]  \
  [get_pins {u_disp/g10/Z[0]}]  \
  [get_pins {u_disp/g11/A[10]}]  \
  [get_pins {u_disp/g11/A[9]}]  \
  [get_pins {u_disp/g11/A[8]}]  \
  [get_pins {u_disp/g11/A[7]}]  \
  [get_pins {u_disp/g11/A[6]}]  \
  [get_pins {u_disp/g11/A[5]}]  \
  [get_pins {u_disp/g11/A[4]}]  \
  [get_pins {u_disp/g11/A[3]}]  \
  [get_pins {u_disp/g11/A[2]}]  \
  [get_pins {u_disp/g11/A[1]}]  \
  [get_pins {u_disp/g11/A[0]}]  \
  [get_pins {u_disp/g11/B[10]}]  \
  [get_pins {u_disp/g11/B[9]}]  \
  [get_pins {u_disp/g11/B[8]}]  \
  [get_pins {u_disp/g11/B[7]}]  \
  [get_pins {u_disp/g11/B[6]}]  \
  [get_pins {u_disp/g11/B[5]}]  \
  [get_pins {u_disp/g11/B[4]}]  \
  [get_pins {u_disp/g11/B[3]}]  \
  [get_pins {u_disp/g11/B[2]}]  \
  [get_pins {u_disp/g11/B[1]}]  \
  [get_pins {u_disp/g11/B[0]}]  \
  [get_pins {u_disp/g11/Z[10]}]  \
  [get_pins {u_disp/g11/Z[9]}]  \
  [get_pins {u_disp/g11/Z[8]}]  \
  [get_pins {u_disp/g11/Z[7]}]  \
  [get_pins {u_disp/g11/Z[6]}]  \
  [get_pins {u_disp/g11/Z[5]}]  \
  [get_pins {u_disp/g11/Z[4]}]  \
  [get_pins {u_disp/g11/Z[3]}]  \
  [get_pins {u_disp/g11/Z[2]}]  \
  [get_pins {u_disp/g11/Z[1]}]  \
  [get_pins {u_disp/g11/Z[0]}]  \
  [get_pins {u_disp/g13/A[7]}]  \
  [get_pins {u_disp/g13/A[6]}]  \
  [get_pins {u_disp/g13/A[5]}]  \
  [get_pins {u_disp/g13/A[4]}]  \
  [get_pins {u_disp/g13/A[3]}]  \
  [get_pins {u_disp/g13/A[2]}]  \
  [get_pins {u_disp/g13/A[1]}]  \
  [get_pins {u_disp/g13/A[0]}]  \
  [get_pins {u_disp/g13/B[7]}]  \
  [get_pins {u_disp/g13/B[6]}]  \
  [get_pins {u_disp/g13/B[5]}]  \
  [get_pins {u_disp/g13/B[4]}]  \
  [get_pins {u_disp/g13/B[3]}]  \
  [get_pins {u_disp/g13/B[2]}]  \
  [get_pins {u_disp/g13/B[1]}]  \
  [get_pins {u_disp/g13/B[0]}]  \
  [get_pins {u_disp/g13/Z[7]}]  \
  [get_pins {u_disp/g13/Z[6]}]  \
  [get_pins {u_disp/g13/Z[5]}]  \
  [get_pins {u_disp/g13/Z[4]}]  \
  [get_pins {u_disp/g13/Z[3]}]  \
  [get_pins {u_disp/g13/Z[2]}]  \
  [get_pins {u_disp/g13/Z[1]}]  \
  [get_pins {u_disp/g13/Z[0]}]  \
  [get_pins {u_disp/g14/A[7]}]  \
  [get_pins {u_disp/g14/A[6]}]  \
  [get_pins {u_disp/g14/A[5]}]  \
  [get_pins {u_disp/g14/A[4]}]  \
  [get_pins {u_disp/g14/A[3]}]  \
  [get_pins {u_disp/g14/A[2]}]  \
  [get_pins {u_disp/g14/A[1]}]  \
  [get_pins {u_disp/g14/A[0]}]  \
  [get_pins {u_disp/g14/B[7]}]  \
  [get_pins {u_disp/g14/B[6]}]  \
  [get_pins {u_disp/g14/B[5]}]  \
  [get_pins {u_disp/g14/B[4]}]  \
  [get_pins {u_disp/g14/B[3]}]  \
  [get_pins {u_disp/g14/B[2]}]  \
  [get_pins {u_disp/g14/B[1]}]  \
  [get_pins {u_disp/g14/B[0]}]  \
  [get_pins {u_disp/g14/Z[7]}]  \
  [get_pins {u_disp/g14/Z[6]}]  \
  [get_pins {u_disp/g14/Z[5]}]  \
  [get_pins {u_disp/g14/Z[4]}]  \
  [get_pins {u_disp/g14/Z[3]}]  \
  [get_pins {u_disp/g14/Z[2]}]  \
  [get_pins {u_disp/g14/Z[1]}]  \
  [get_pins {u_disp/g14/Z[0]}]  \
  [get_pins {u_disp/g15/A[3]}]  \
  [get_pins {u_disp/g15/A[2]}]  \
  [get_pins {u_disp/g15/A[1]}]  \
  [get_pins {u_disp/g15/A[0]}]  \
  [get_pins {u_disp/g15/B[3]}]  \
  [get_pins {u_disp/g15/B[2]}]  \
  [get_pins {u_disp/g15/B[1]}]  \
  [get_pins {u_disp/g15/B[0]}]  \
  [get_pins {u_disp/g15/Z[3]}]  \
  [get_pins {u_disp/g15/Z[2]}]  \
  [get_pins {u_disp/g15/Z[1]}]  \
  [get_pins {u_disp/g15/Z[0]}]  \
  [get_pins {u_disp/g16/A[15]}]  \
  [get_pins {u_disp/g16/A[14]}]  \
  [get_pins {u_disp/g16/A[13]}]  \
  [get_pins {u_disp/g16/A[12]}]  \
  [get_pins {u_disp/g16/A[11]}]  \
  [get_pins {u_disp/g16/A[10]}]  \
  [get_pins {u_disp/g16/A[9]}]  \
  [get_pins {u_disp/g16/A[8]}]  \
  [get_pins {u_disp/g16/A[7]}]  \
  [get_pins {u_disp/g16/A[6]}]  \
  [get_pins {u_disp/g16/A[5]}]  \
  [get_pins {u_disp/g16/A[4]}]  \
  [get_pins {u_disp/g16/A[3]}]  \
  [get_pins {u_disp/g16/A[2]}]  \
  [get_pins {u_disp/g16/A[1]}]  \
  [get_pins {u_disp/g16/A[0]}]  \
  [get_pins {u_disp/g16/B[15]}]  \
  [get_pins {u_disp/g16/B[14]}]  \
  [get_pins {u_disp/g16/B[13]}]  \
  [get_pins {u_disp/g16/B[12]}]  \
  [get_pins {u_disp/g16/B[11]}]  \
  [get_pins {u_disp/g16/B[10]}]  \
  [get_pins {u_disp/g16/B[9]}]  \
  [get_pins {u_disp/g16/B[8]}]  \
  [get_pins {u_disp/g16/B[7]}]  \
  [get_pins {u_disp/g16/B[6]}]  \
  [get_pins {u_disp/g16/B[5]}]  \
  [get_pins {u_disp/g16/B[4]}]  \
  [get_pins {u_disp/g16/B[3]}]  \
  [get_pins {u_disp/g16/B[2]}]  \
  [get_pins {u_disp/g16/B[1]}]  \
  [get_pins {u_disp/g16/B[0]}]  \
  [get_pins {u_disp/g16/Z[15]}]  \
  [get_pins {u_disp/g16/Z[14]}]  \
  [get_pins {u_disp/g16/Z[13]}]  \
  [get_pins {u_disp/g16/Z[12]}]  \
  [get_pins {u_disp/g16/Z[11]}]  \
  [get_pins {u_disp/g16/Z[10]}]  \
  [get_pins {u_disp/g16/Z[9]}]  \
  [get_pins {u_disp/g16/Z[8]}]  \
  [get_pins {u_disp/g16/Z[7]}]  \
  [get_pins {u_disp/g16/Z[6]}]  \
  [get_pins {u_disp/g16/Z[5]}]  \
  [get_pins {u_disp/g16/Z[4]}]  \
  [get_pins {u_disp/g16/Z[3]}]  \
  [get_pins {u_disp/g16/Z[2]}]  \
  [get_pins {u_disp/g16/Z[1]}]  \
  [get_pins {u_disp/g16/Z[0]}]  \
  [get_pins {u_disp/g19/A[64]}]  \
  [get_pins {u_disp/g19/A[63]}]  \
  [get_pins {u_disp/g19/A[62]}]  \
  [get_pins {u_disp/g19/A[61]}]  \
  [get_pins {u_disp/g19/A[60]}]  \
  [get_pins {u_disp/g19/A[59]}]  \
  [get_pins {u_disp/g19/A[58]}]  \
  [get_pins {u_disp/g19/A[57]}]  \
  [get_pins {u_disp/g19/A[56]}]  \
  [get_pins {u_disp/g19/A[55]}]  \
  [get_pins {u_disp/g19/A[54]}]  \
  [get_pins {u_disp/g19/A[53]}]  \
  [get_pins {u_disp/g19/A[52]}]  \
  [get_pins {u_disp/g19/A[51]}]  \
  [get_pins {u_disp/g19/A[50]}]  \
  [get_pins {u_disp/g19/A[49]}]  \
  [get_pins {u_disp/g19/A[48]}]  \
  [get_pins {u_disp/g19/A[47]}]  \
  [get_pins {u_disp/g19/A[46]}]  \
  [get_pins {u_disp/g19/A[45]}]  \
  [get_pins {u_disp/g19/A[44]}]  \
  [get_pins {u_disp/g19/A[43]}]  \
  [get_pins {u_disp/g19/A[42]}]  \
  [get_pins {u_disp/g19/A[41]}]  \
  [get_pins {u_disp/g19/A[40]}]  \
  [get_pins {u_disp/g19/A[39]}]  \
  [get_pins {u_disp/g19/A[38]}]  \
  [get_pins {u_disp/g19/A[37]}]  \
  [get_pins {u_disp/g19/A[36]}]  \
  [get_pins {u_disp/g19/A[35]}]  \
  [get_pins {u_disp/g19/A[34]}]  \
  [get_pins {u_disp/g19/A[33]}]  \
  [get_pins {u_disp/g19/A[32]}]  \
  [get_pins {u_disp/g19/A[31]}]  \
  [get_pins {u_disp/g19/A[30]}]  \
  [get_pins {u_disp/g19/A[29]}]  \
  [get_pins {u_disp/g19/A[28]}]  \
  [get_pins {u_disp/g19/A[27]}]  \
  [get_pins {u_disp/g19/A[26]}]  \
  [get_pins {u_disp/g19/A[25]}]  \
  [get_pins {u_disp/g19/A[24]}]  \
  [get_pins {u_disp/g19/A[23]}]  \
  [get_pins {u_disp/g19/A[22]}]  \
  [get_pins {u_disp/g19/A[21]}]  \
  [get_pins {u_disp/g19/A[20]}]  \
  [get_pins {u_disp/g19/A[19]}]  \
  [get_pins {u_disp/g19/A[18]}]  \
  [get_pins {u_disp/g19/A[17]}]  \
  [get_pins {u_disp/g19/A[16]}]  \
  [get_pins {u_disp/g19/A[15]}]  \
  [get_pins {u_disp/g19/A[14]}]  \
  [get_pins {u_disp/g19/A[13]}]  \
  [get_pins {u_disp/g19/A[12]}]  \
  [get_pins {u_disp/g19/A[11]}]  \
  [get_pins {u_disp/g19/A[10]}]  \
  [get_pins {u_disp/g19/A[9]}]  \
  [get_pins {u_disp/g19/A[8]}]  \
  [get_pins {u_disp/g19/A[7]}]  \
  [get_pins {u_disp/g19/A[6]}]  \
  [get_pins {u_disp/g19/A[5]}]  \
  [get_pins {u_disp/g19/A[4]}]  \
  [get_pins {u_disp/g19/A[3]}]  \
  [get_pins {u_disp/g19/A[2]}]  \
  [get_pins {u_disp/g19/A[1]}]  \
  [get_pins {u_disp/g19/A[0]}]  \
  [get_pins {u_disp/g19/B[64]}]  \
  [get_pins {u_disp/g19/B[63]}]  \
  [get_pins {u_disp/g19/B[62]}]  \
  [get_pins {u_disp/g19/B[61]}]  \
  [get_pins {u_disp/g19/B[60]}]  \
  [get_pins {u_disp/g19/B[59]}]  \
  [get_pins {u_disp/g19/B[58]}]  \
  [get_pins {u_disp/g19/B[57]}]  \
  [get_pins {u_disp/g19/B[56]}]  \
  [get_pins {u_disp/g19/B[55]}]  \
  [get_pins {u_disp/g19/B[54]}]  \
  [get_pins {u_disp/g19/B[53]}]  \
  [get_pins {u_disp/g19/B[52]}]  \
  [get_pins {u_disp/g19/B[51]}]  \
  [get_pins {u_disp/g19/B[50]}]  \
  [get_pins {u_disp/g19/B[49]}]  \
  [get_pins {u_disp/g19/B[48]}]  \
  [get_pins {u_disp/g19/B[47]}]  \
  [get_pins {u_disp/g19/B[46]}]  \
  [get_pins {u_disp/g19/B[45]}]  \
  [get_pins {u_disp/g19/B[44]}]  \
  [get_pins {u_disp/g19/B[43]}]  \
  [get_pins {u_disp/g19/B[42]}]  \
  [get_pins {u_disp/g19/B[41]}]  \
  [get_pins {u_disp/g19/B[40]}]  \
  [get_pins {u_disp/g19/B[39]}]  \
  [get_pins {u_disp/g19/B[38]}]  \
  [get_pins {u_disp/g19/B[37]}]  \
  [get_pins {u_disp/g19/B[36]}]  \
  [get_pins {u_disp/g19/B[35]}]  \
  [get_pins {u_disp/g19/B[34]}]  \
  [get_pins {u_disp/g19/B[33]}]  \
  [get_pins {u_disp/g19/B[32]}]  \
  [get_pins {u_disp/g19/B[31]}]  \
  [get_pins {u_disp/g19/B[30]}]  \
  [get_pins {u_disp/g19/B[29]}]  \
  [get_pins {u_disp/g19/B[28]}]  \
  [get_pins {u_disp/g19/B[27]}]  \
  [get_pins {u_disp/g19/B[26]}]  \
  [get_pins {u_disp/g19/B[25]}]  \
  [get_pins {u_disp/g19/B[24]}]  \
  [get_pins {u_disp/g19/B[23]}]  \
  [get_pins {u_disp/g19/B[22]}]  \
  [get_pins {u_disp/g19/B[21]}]  \
  [get_pins {u_disp/g19/B[20]}]  \
  [get_pins {u_disp/g19/B[19]}]  \
  [get_pins {u_disp/g19/B[18]}]  \
  [get_pins {u_disp/g19/B[17]}]  \
  [get_pins {u_disp/g19/B[16]}]  \
  [get_pins {u_disp/g19/B[15]}]  \
  [get_pins {u_disp/g19/B[14]}]  \
  [get_pins {u_disp/g19/B[13]}]  \
  [get_pins {u_disp/g19/B[12]}]  \
  [get_pins {u_disp/g19/B[11]}]  \
  [get_pins {u_disp/g19/B[10]}]  \
  [get_pins {u_disp/g19/B[9]}]  \
  [get_pins {u_disp/g19/B[8]}]  \
  [get_pins {u_disp/g19/B[7]}]  \
  [get_pins {u_disp/g19/B[6]}]  \
  [get_pins {u_disp/g19/B[5]}]  \
  [get_pins {u_disp/g19/B[4]}]  \
  [get_pins {u_disp/g19/B[3]}]  \
  [get_pins {u_disp/g19/B[2]}]  \
  [get_pins {u_disp/g19/B[1]}]  \
  [get_pins {u_disp/g19/B[0]}]  \
  [get_pins {u_disp/g19/Z[64]}]  \
  [get_pins {u_disp/g19/Z[63]}]  \
  [get_pins {u_disp/g19/Z[62]}]  \
  [get_pins {u_disp/g19/Z[61]}]  \
  [get_pins {u_disp/g19/Z[60]}]  \
  [get_pins {u_disp/g19/Z[59]}]  \
  [get_pins {u_disp/g19/Z[58]}]  \
  [get_pins {u_disp/g19/Z[57]}]  \
  [get_pins {u_disp/g19/Z[56]}]  \
  [get_pins {u_disp/g19/Z[55]}]  \
  [get_pins {u_disp/g19/Z[54]}]  \
  [get_pins {u_disp/g19/Z[53]}]  \
  [get_pins {u_disp/g19/Z[52]}]  \
  [get_pins {u_disp/g19/Z[51]}]  \
  [get_pins {u_disp/g19/Z[50]}]  \
  [get_pins {u_disp/g19/Z[49]}]  \
  [get_pins {u_disp/g19/Z[48]}]  \
  [get_pins {u_disp/g19/Z[47]}]  \
  [get_pins {u_disp/g19/Z[46]}]  \
  [get_pins {u_disp/g19/Z[45]}]  \
  [get_pins {u_disp/g19/Z[44]}]  \
  [get_pins {u_disp/g19/Z[43]}]  \
  [get_pins {u_disp/g19/Z[42]}]  \
  [get_pins {u_disp/g19/Z[41]}]  \
  [get_pins {u_disp/g19/Z[40]}]  \
  [get_pins {u_disp/g19/Z[39]}]  \
  [get_pins {u_disp/g19/Z[38]}]  \
  [get_pins {u_disp/g19/Z[37]}]  \
  [get_pins {u_disp/g19/Z[36]}]  \
  [get_pins {u_disp/g19/Z[35]}]  \
  [get_pins {u_disp/g19/Z[34]}]  \
  [get_pins {u_disp/g19/Z[33]}]  \
  [get_pins {u_disp/g19/Z[32]}]  \
  [get_pins {u_disp/g19/Z[31]}]  \
  [get_pins {u_disp/g19/Z[30]}]  \
  [get_pins {u_disp/g19/Z[29]}]  \
  [get_pins {u_disp/g19/Z[28]}]  \
  [get_pins {u_disp/g19/Z[27]}]  \
  [get_pins {u_disp/g19/Z[26]}]  \
  [get_pins {u_disp/g19/Z[25]}]  \
  [get_pins {u_disp/g19/Z[24]}]  \
  [get_pins {u_disp/g19/Z[23]}]  \
  [get_pins {u_disp/g19/Z[22]}]  \
  [get_pins {u_disp/g19/Z[21]}]  \
  [get_pins {u_disp/g19/Z[20]}]  \
  [get_pins {u_disp/g19/Z[19]}]  \
  [get_pins {u_disp/g19/Z[18]}]  \
  [get_pins {u_disp/g19/Z[17]}]  \
  [get_pins {u_disp/g19/Z[16]}]  \
  [get_pins {u_disp/g19/Z[15]}]  \
  [get_pins {u_disp/g19/Z[14]}]  \
  [get_pins {u_disp/g19/Z[13]}]  \
  [get_pins {u_disp/g19/Z[12]}]  \
  [get_pins {u_disp/g19/Z[11]}]  \
  [get_pins {u_disp/g19/Z[10]}]  \
  [get_pins {u_disp/g19/Z[9]}]  \
  [get_pins {u_disp/g19/Z[8]}]  \
  [get_pins {u_disp/g19/Z[7]}]  \
  [get_pins {u_disp/g19/Z[6]}]  \
  [get_pins {u_disp/g19/Z[5]}]  \
  [get_pins {u_disp/g19/Z[4]}]  \
  [get_pins {u_disp/g19/Z[3]}]  \
  [get_pins {u_disp/g19/Z[2]}]  \
  [get_pins {u_disp/g19/Z[1]}]  \
  [get_pins {u_disp/g19/Z[0]}]  \
  [get_pins {u_disp/g20/A[15]}]  \
  [get_pins {u_disp/g20/A[14]}]  \
  [get_pins {u_disp/g20/A[13]}]  \
  [get_pins {u_disp/g20/A[12]}]  \
  [get_pins {u_disp/g20/A[11]}]  \
  [get_pins {u_disp/g20/A[10]}]  \
  [get_pins {u_disp/g20/A[9]}]  \
  [get_pins {u_disp/g20/A[8]}]  \
  [get_pins {u_disp/g20/A[7]}]  \
  [get_pins {u_disp/g20/A[6]}]  \
  [get_pins {u_disp/g20/A[5]}]  \
  [get_pins {u_disp/g20/A[4]}]  \
  [get_pins {u_disp/g20/A[3]}]  \
  [get_pins {u_disp/g20/A[2]}]  \
  [get_pins {u_disp/g20/A[1]}]  \
  [get_pins {u_disp/g20/A[0]}]  \
  [get_pins {u_disp/g20/B[15]}]  \
  [get_pins {u_disp/g20/B[14]}]  \
  [get_pins {u_disp/g20/B[13]}]  \
  [get_pins {u_disp/g20/B[12]}]  \
  [get_pins {u_disp/g20/B[11]}]  \
  [get_pins {u_disp/g20/B[10]}]  \
  [get_pins {u_disp/g20/B[9]}]  \
  [get_pins {u_disp/g20/B[8]}]  \
  [get_pins {u_disp/g20/B[7]}]  \
  [get_pins {u_disp/g20/B[6]}]  \
  [get_pins {u_disp/g20/B[5]}]  \
  [get_pins {u_disp/g20/B[4]}]  \
  [get_pins {u_disp/g20/B[3]}]  \
  [get_pins {u_disp/g20/B[2]}]  \
  [get_pins {u_disp/g20/B[1]}]  \
  [get_pins {u_disp/g20/B[0]}]  \
  [get_pins {u_disp/g20/Z[15]}]  \
  [get_pins {u_disp/g20/Z[14]}]  \
  [get_pins {u_disp/g20/Z[13]}]  \
  [get_pins {u_disp/g20/Z[12]}]  \
  [get_pins {u_disp/g20/Z[11]}]  \
  [get_pins {u_disp/g20/Z[10]}]  \
  [get_pins {u_disp/g20/Z[9]}]  \
  [get_pins {u_disp/g20/Z[8]}]  \
  [get_pins {u_disp/g20/Z[7]}]  \
  [get_pins {u_disp/g20/Z[6]}]  \
  [get_pins {u_disp/g20/Z[5]}]  \
  [get_pins {u_disp/g20/Z[4]}]  \
  [get_pins {u_disp/g20/Z[3]}]  \
  [get_pins {u_disp/g20/Z[2]}]  \
  [get_pins {u_disp/g20/Z[1]}]  \
  [get_pins {u_disp/g20/Z[0]}]  \
  [get_pins {u_disp/g21/A[15]}]  \
  [get_pins {u_disp/g21/A[14]}]  \
  [get_pins {u_disp/g21/A[13]}]  \
  [get_pins {u_disp/g21/A[12]}]  \
  [get_pins {u_disp/g21/A[11]}]  \
  [get_pins {u_disp/g21/A[10]}]  \
  [get_pins {u_disp/g21/A[9]}]  \
  [get_pins {u_disp/g21/A[8]}]  \
  [get_pins {u_disp/g21/A[7]}]  \
  [get_pins {u_disp/g21/A[6]}]  \
  [get_pins {u_disp/g21/A[5]}]  \
  [get_pins {u_disp/g21/A[4]}]  \
  [get_pins {u_disp/g21/A[3]}]  \
  [get_pins {u_disp/g21/A[2]}]  \
  [get_pins {u_disp/g21/A[1]}]  \
  [get_pins {u_disp/g21/A[0]}]  \
  [get_pins {u_disp/g21/B[15]}]  \
  [get_pins {u_disp/g21/B[14]}]  \
  [get_pins {u_disp/g21/B[13]}]  \
  [get_pins {u_disp/g21/B[12]}]  \
  [get_pins {u_disp/g21/B[11]}]  \
  [get_pins {u_disp/g21/B[10]}]  \
  [get_pins {u_disp/g21/B[9]}]  \
  [get_pins {u_disp/g21/B[8]}]  \
  [get_pins {u_disp/g21/B[7]}]  \
  [get_pins {u_disp/g21/B[6]}]  \
  [get_pins {u_disp/g21/B[5]}]  \
  [get_pins {u_disp/g21/B[4]}]  \
  [get_pins {u_disp/g21/B[3]}]  \
  [get_pins {u_disp/g21/B[2]}]  \
  [get_pins {u_disp/g21/B[1]}]  \
  [get_pins {u_disp/g21/B[0]}]  \
  [get_pins {u_disp/g21/Z[15]}]  \
  [get_pins {u_disp/g21/Z[14]}]  \
  [get_pins {u_disp/g21/Z[13]}]  \
  [get_pins {u_disp/g21/Z[12]}]  \
  [get_pins {u_disp/g21/Z[11]}]  \
  [get_pins {u_disp/g21/Z[10]}]  \
  [get_pins {u_disp/g21/Z[9]}]  \
  [get_pins {u_disp/g21/Z[8]}]  \
  [get_pins {u_disp/g21/Z[7]}]  \
  [get_pins {u_disp/g21/Z[6]}]  \
  [get_pins {u_disp/g21/Z[5]}]  \
  [get_pins {u_disp/g21/Z[4]}]  \
  [get_pins {u_disp/g21/Z[3]}]  \
  [get_pins {u_disp/g21/Z[2]}]  \
  [get_pins {u_disp/g21/Z[1]}]  \
  [get_pins {u_disp/g21/Z[0]}]  \
  [get_pins {u_disp/g22/A[15]}]  \
  [get_pins {u_disp/g22/A[14]}]  \
  [get_pins {u_disp/g22/A[13]}]  \
  [get_pins {u_disp/g22/A[12]}]  \
  [get_pins {u_disp/g22/A[11]}]  \
  [get_pins {u_disp/g22/A[10]}]  \
  [get_pins {u_disp/g22/A[9]}]  \
  [get_pins {u_disp/g22/A[8]}]  \
  [get_pins {u_disp/g22/A[7]}]  \
  [get_pins {u_disp/g22/A[6]}]  \
  [get_pins {u_disp/g22/A[5]}]  \
  [get_pins {u_disp/g22/A[4]}]  \
  [get_pins {u_disp/g22/A[3]}]  \
  [get_pins {u_disp/g22/A[2]}]  \
  [get_pins {u_disp/g22/A[1]}]  \
  [get_pins {u_disp/g22/A[0]}]  \
  [get_pins {u_disp/g22/B[15]}]  \
  [get_pins {u_disp/g22/B[14]}]  \
  [get_pins {u_disp/g22/B[13]}]  \
  [get_pins {u_disp/g22/B[12]}]  \
  [get_pins {u_disp/g22/B[11]}]  \
  [get_pins {u_disp/g22/B[10]}]  \
  [get_pins {u_disp/g22/B[9]}]  \
  [get_pins {u_disp/g22/B[8]}]  \
  [get_pins {u_disp/g22/B[7]}]  \
  [get_pins {u_disp/g22/B[6]}]  \
  [get_pins {u_disp/g22/B[5]}]  \
  [get_pins {u_disp/g22/B[4]}]  \
  [get_pins {u_disp/g22/B[3]}]  \
  [get_pins {u_disp/g22/B[2]}]  \
  [get_pins {u_disp/g22/B[1]}]  \
  [get_pins {u_disp/g22/B[0]}]  \
  [get_pins {u_disp/g22/Z[15]}]  \
  [get_pins {u_disp/g22/Z[14]}]  \
  [get_pins {u_disp/g22/Z[13]}]  \
  [get_pins {u_disp/g22/Z[12]}]  \
  [get_pins {u_disp/g22/Z[11]}]  \
  [get_pins {u_disp/g22/Z[10]}]  \
  [get_pins {u_disp/g22/Z[9]}]  \
  [get_pins {u_disp/g22/Z[8]}]  \
  [get_pins {u_disp/g22/Z[7]}]  \
  [get_pins {u_disp/g22/Z[6]}]  \
  [get_pins {u_disp/g22/Z[5]}]  \
  [get_pins {u_disp/g22/Z[4]}]  \
  [get_pins {u_disp/g22/Z[3]}]  \
  [get_pins {u_disp/g22/Z[2]}]  \
  [get_pins {u_disp/g22/Z[1]}]  \
  [get_pins {u_disp/g22/Z[0]}]  \
  [get_pins {u_disp/mux_state_128_19/ctl[3]}]  \
  [get_pins {u_disp/mux_state_128_19/ctl[2]}]  \
  [get_pins {u_disp/mux_state_128_19/ctl[1]}]  \
  [get_pins {u_disp/mux_state_128_19/ctl[0]}]  \
  [get_pins {u_disp/mux_state_128_19/in_0[1]}]  \
  [get_pins {u_disp/mux_state_128_19/in_0[0]}]  \
  [get_pins {u_disp/mux_state_128_19/in_1[1]}]  \
  [get_pins {u_disp/mux_state_128_19/in_1[0]}]  \
  [get_pins {u_disp/mux_state_128_19/in_2[1]}]  \
  [get_pins {u_disp/mux_state_128_19/in_2[0]}]  \
  [get_pins {u_disp/mux_state_128_19/in_3[1]}]  \
  [get_pins {u_disp/mux_state_128_19/in_3[0]}]  \
  [get_pins {u_disp/mux_state_128_19/z[1]}]  \
  [get_pins {u_disp/mux_state_128_19/z[0]}]  \
  [get_pins u_pwr/g1/Z]  \
  [get_pins {u_pwr/g11/Z[2]}]  \
  [get_pins {u_pwr/g11/Z[1]}]  \
  [get_pins {u_pwr/g11/Z[0]}]  \
  [get_pins {u_pwr/g8/Z[2]}]  \
  [get_pins {u_pwr/g8/Z[1]}]  \
  [get_pins {u_pwr/g8/Z[0]}]  \
  [get_pins {u_pwr/g7/Z[2]}]  \
  [get_pins {u_pwr/g7/Z[1]}]  \
  [get_pins {u_pwr/g7/Z[0]}]  \
  [get_pins {u_pwr/g10/Z[2]}]  \
  [get_pins {u_pwr/g10/Z[1]}]  \
  [get_pins {u_pwr/g10/Z[0]}]  \
  [get_pins {u_pwr/g9/Z[2]}]  \
  [get_pins {u_pwr/g9/Z[1]}]  \
  [get_pins {u_pwr/g9/Z[0]}]  \
  [get_pins {u_pwr/g15/Z[2]}]  \
  [get_pins {u_pwr/g15/Z[1]}]  \
  [get_pins {u_pwr/g15/Z[0]}]  \
  [get_pins {u_pwr/g14/Z[2]}]  \
  [get_pins {u_pwr/g14/Z[1]}]  \
  [get_pins {u_pwr/g14/Z[0]}]  \
  [get_pins {u_pwr/g5/Z[2]}]  \
  [get_pins {u_pwr/g5/Z[1]}]  \
  [get_pins {u_pwr/g5/Z[0]}]  \
  [get_pins {u_pwr/g3/Z[2]}]  \
  [get_pins {u_pwr/g3/Z[1]}]  \
  [get_pins {u_pwr/g3/Z[0]}]  \
  [get_pins {u_pwr/g2/Z[2]}]  \
  [get_pins {u_pwr/g2/Z[1]}]  \
  [get_pins {u_pwr/g2/Z[0]}]  \
  [get_pins {u_pwr/g4/Z[2]}]  \
  [get_pins {u_pwr/g4/Z[1]}]  \
  [get_pins {u_pwr/g4/Z[0]}]  \
  [get_pins u_pwr/g18/Z]  \
  [get_pins {u_pwr/g20/Z[2]}]  \
  [get_pins {u_pwr/g20/Z[1]}]  \
  [get_pins {u_pwr/g20/Z[0]}]  \
  [get_pins u_fifo/g5742/Z]  \
  [get_pins u_fifo/g5743/Z]  \
  [get_pins u_fifo/g5744/Z]  \
  [get_pins u_fifo/g5401/ZN]  \
  [get_pins u_fifo/g3349/ZN]  \
  [get_pins u_fifo/g5402/ZN]  \
  [get_pins u_fifo/g5745/Z]  \
  [get_pins u_fifo/g5746/Z]  \
  [get_pins u_pwr/g285/ZN]  \
  [get_pins u_pwr/g284/Z]  \
  [get_pins u_pwr/g283/ZN]  \
  [get_pins u_pwr/g304/Z] ]
set_max_delay 0.33 -through [list \
  [get_pins u_alu/clk]  \
  [get_pins u_alu/reset_n]  \
  [get_pins u_alu/start]  \
  [get_pins {u_alu/a[7]}]  \
  [get_pins {u_alu/a[6]}]  \
  [get_pins {u_alu/a[5]}]  \
  [get_pins {u_alu/a[4]}]  \
  [get_pins {u_alu/a[3]}]  \
  [get_pins {u_alu/a[2]}]  \
  [get_pins {u_alu/a[1]}]  \
  [get_pins {u_alu/a[0]}]  \
  [get_pins {u_alu/b[7]}]  \
  [get_pins {u_alu/b[6]}]  \
  [get_pins {u_alu/b[5]}]  \
  [get_pins {u_alu/b[4]}]  \
  [get_pins {u_alu/b[3]}]  \
  [get_pins {u_alu/b[2]}]  \
  [get_pins {u_alu/b[1]}]  \
  [get_pins {u_alu/b[0]}]  \
  [get_pins {u_alu/opcode[2]}]  \
  [get_pins {u_alu/opcode[1]}]  \
  [get_pins {u_alu/opcode[0]}]  \
  [get_pins u_alu/done]  \
  [get_pins {u_alu/result[15]}]  \
  [get_pins {u_alu/result[14]}]  \
  [get_pins {u_alu/result[13]}]  \
  [get_pins {u_alu/result[12]}]  \
  [get_pins {u_alu/result[11]}]  \
  [get_pins {u_alu/result[10]}]  \
  [get_pins {u_alu/result[9]}]  \
  [get_pins {u_alu/result[8]}]  \
  [get_pins {u_alu/result[7]}]  \
  [get_pins {u_alu/result[6]}]  \
  [get_pins {u_alu/result[5]}]  \
  [get_pins {u_alu/result[4]}]  \
  [get_pins {u_alu/result[3]}]  \
  [get_pins {u_alu/result[2]}]  \
  [get_pins {u_alu/result[1]}]  \
  [get_pins {u_alu/result[0]}]  \
  [get_pins {u_alu/mul_64_36/Z[15]}]  \
  [get_pins {u_alu/mul_64_36/Z[14]}]  \
  [get_pins {u_alu/mul_64_36/Z[13]}]  \
  [get_pins {u_alu/mul_64_36/Z[12]}]  \
  [get_pins {u_alu/mul_64_36/Z[11]}]  \
  [get_pins {u_alu/mul_64_36/Z[10]}]  \
  [get_pins {u_alu/mul_64_36/Z[9]}]  \
  [get_pins {u_alu/mul_64_36/Z[8]}]  \
  [get_pins {u_alu/mul_64_36/Z[7]}]  \
  [get_pins {u_alu/mul_64_36/Z[6]}]  \
  [get_pins {u_alu/mul_64_36/Z[5]}]  \
  [get_pins {u_alu/mul_64_36/Z[4]}]  \
  [get_pins {u_alu/mul_64_36/Z[3]}]  \
  [get_pins {u_alu/mul_64_36/Z[2]}]  \
  [get_pins {u_alu/mul_64_36/Z[1]}]  \
  [get_pins {u_alu/mul_64_36/Z[0]}]  \
  [get_pins {u_alu/g1/Z[7]}]  \
  [get_pins {u_alu/g1/Z[6]}]  \
  [get_pins {u_alu/g1/Z[5]}]  \
  [get_pins {u_alu/g1/Z[4]}]  \
  [get_pins {u_alu/g1/Z[3]}]  \
  [get_pins {u_alu/g1/Z[2]}]  \
  [get_pins {u_alu/g1/Z[1]}]  \
  [get_pins {u_alu/g1/Z[0]}]  \
  [get_pins {u_alu/g2/Z[7]}]  \
  [get_pins {u_alu/g2/Z[6]}]  \
  [get_pins {u_alu/g2/Z[5]}]  \
  [get_pins {u_alu/g2/Z[4]}]  \
  [get_pins {u_alu/g2/Z[3]}]  \
  [get_pins {u_alu/g2/Z[2]}]  \
  [get_pins {u_alu/g2/Z[1]}]  \
  [get_pins {u_alu/g2/Z[0]}]  \
  [get_pins u_alu/g1051__2883/ZN]  \
  [get_pins u_alu/g1605__6161/ZN]  \
  [get_pins u_alu/g1602__7482/ZN]  \
  [get_pins u_alu/g1599__6131/ZN]  \
  [get_pins u_alu/g1595__5122/ZN]  \
  [get_pins u_alu/g1591__1617/ZN]  \
  [get_pins u_alu/g1590__3680/S]  \
  [get_pins u_alu/g1589__6783/S]  \
  [get_pins u_alu/g1588__5526/S]  \
  [get_pins u_alu/g1587__8428/ZN] ]
set_max_delay 0.3 -through [list \
  [get_pins {u_reg/rdata[0]}]  \
  [get_pins {u_reg/rdata[1]}]  \
  [get_pins {u_reg/rdata[2]}]  \
  [get_pins {u_reg/rdata[3]}]  \
  [get_pins {u_reg/rdata[4]}]  \
  [get_pins {u_reg/rdata[5]}]  \
  [get_pins {u_reg/rdata[6]}]  \
  [get_pins {u_reg/rdata[7]}]  \
  [get_pins {u_reg/rdata[8]}]  \
  [get_pins {u_reg/rdata[9]}]  \
  [get_pins {u_reg/rdata[10]}]  \
  [get_pins {u_reg/rdata[11]}]  \
  [get_pins {u_reg/rdata[12]}]  \
  [get_pins {u_reg/rdata[13]}]  \
  [get_pins {u_reg/rdata[14]}]  \
  [get_pins {u_reg/rdata[15]}]  \
  [get_pins u_reg/done]  \
  [get_pins {u_reg/wdata[0]}]  \
  [get_pins {u_reg/wdata[1]}]  \
  [get_pins {u_reg/wdata[2]}]  \
  [get_pins {u_reg/wdata[3]}]  \
  [get_pins {u_reg/wdata[4]}]  \
  [get_pins {u_reg/wdata[5]}]  \
  [get_pins {u_reg/wdata[6]}]  \
  [get_pins {u_reg/wdata[7]}]  \
  [get_pins {u_reg/wdata[8]}]  \
  [get_pins {u_reg/wdata[9]}]  \
  [get_pins {u_reg/wdata[10]}]  \
  [get_pins {u_reg/wdata[11]}]  \
  [get_pins {u_reg/wdata[12]}]  \
  [get_pins {u_reg/wdata[13]}]  \
  [get_pins {u_reg/wdata[14]}]  \
  [get_pins {u_reg/wdata[15]}]  \
  [get_pins {u_reg/addr[0]}]  \
  [get_pins {u_reg/addr[1]}]  \
  [get_pins {u_reg/addr[2]}]  \
  [get_pins {u_reg/addr[3]}]  \
  [get_pins u_reg/write]  \
  [get_pins u_reg/start]  \
  [get_pins u_reg/reset_n]  \
  [get_pins u_reg/clk]  \
  [get_pins u_adder/cout]  \
  [get_pins {u_adder/sum[0]}]  \
  [get_pins {u_adder/sum[1]}]  \
  [get_pins {u_adder/sum[2]}]  \
  [get_pins {u_adder/sum[3]}]  \
  [get_pins {u_adder/sum[4]}]  \
  [get_pins {u_adder/sum[5]}]  \
  [get_pins {u_adder/sum[6]}]  \
  [get_pins {u_adder/sum[7]}]  \
  [get_pins {u_adder/sum[8]}]  \
  [get_pins {u_adder/sum[9]}]  \
  [get_pins {u_adder/sum[10]}]  \
  [get_pins {u_adder/sum[11]}]  \
  [get_pins {u_adder/sum[12]}]  \
  [get_pins {u_adder/sum[13]}]  \
  [get_pins {u_adder/sum[14]}]  \
  [get_pins {u_adder/sum[15]}]  \
  [get_pins {u_adder/sum[16]}]  \
  [get_pins {u_adder/sum[17]}]  \
  [get_pins {u_adder/sum[18]}]  \
  [get_pins {u_adder/sum[19]}]  \
  [get_pins {u_adder/sum[20]}]  \
  [get_pins {u_adder/sum[21]}]  \
  [get_pins {u_adder/sum[22]}]  \
  [get_pins {u_adder/sum[23]}]  \
  [get_pins {u_adder/sum[24]}]  \
  [get_pins {u_adder/sum[25]}]  \
  [get_pins {u_adder/sum[26]}]  \
  [get_pins {u_adder/sum[27]}]  \
  [get_pins {u_adder/sum[28]}]  \
  [get_pins {u_adder/sum[29]}]  \
  [get_pins {u_adder/sum[30]}]  \
  [get_pins {u_adder/sum[31]}]  \
  [get_pins {u_adder/sum[32]}]  \
  [get_pins {u_adder/sum[33]}]  \
  [get_pins {u_adder/sum[34]}]  \
  [get_pins {u_adder/sum[35]}]  \
  [get_pins {u_adder/sum[36]}]  \
  [get_pins {u_adder/sum[37]}]  \
  [get_pins {u_adder/sum[38]}]  \
  [get_pins {u_adder/sum[39]}]  \
  [get_pins {u_adder/sum[40]}]  \
  [get_pins {u_adder/sum[41]}]  \
  [get_pins {u_adder/sum[42]}]  \
  [get_pins {u_adder/sum[43]}]  \
  [get_pins {u_adder/sum[44]}]  \
  [get_pins {u_adder/sum[45]}]  \
  [get_pins {u_adder/sum[46]}]  \
  [get_pins {u_adder/sum[47]}]  \
  [get_pins {u_adder/sum[48]}]  \
  [get_pins {u_adder/sum[49]}]  \
  [get_pins {u_adder/sum[50]}]  \
  [get_pins {u_adder/sum[51]}]  \
  [get_pins {u_adder/sum[52]}]  \
  [get_pins {u_adder/sum[53]}]  \
  [get_pins {u_adder/sum[54]}]  \
  [get_pins {u_adder/sum[55]}]  \
  [get_pins {u_adder/sum[56]}]  \
  [get_pins {u_adder/sum[57]}]  \
  [get_pins {u_adder/sum[58]}]  \
  [get_pins {u_adder/sum[59]}]  \
  [get_pins {u_adder/sum[60]}]  \
  [get_pins {u_adder/sum[61]}]  \
  [get_pins {u_adder/sum[62]}]  \
  [get_pins {u_adder/sum[63]}]  \
  [get_pins u_adder/done]  \
  [get_pins u_adder/cin]  \
  [get_pins {u_adder/b[0]}]  \
  [get_pins {u_adder/b[1]}]  \
  [get_pins {u_adder/b[2]}]  \
  [get_pins {u_adder/b[3]}]  \
  [get_pins {u_adder/b[4]}]  \
  [get_pins {u_adder/b[5]}]  \
  [get_pins {u_adder/b[6]}]  \
  [get_pins {u_adder/b[7]}]  \
  [get_pins {u_adder/b[8]}]  \
  [get_pins {u_adder/b[9]}]  \
  [get_pins {u_adder/b[10]}]  \
  [get_pins {u_adder/b[11]}]  \
  [get_pins {u_adder/b[12]}]  \
  [get_pins {u_adder/b[13]}]  \
  [get_pins {u_adder/b[14]}]  \
  [get_pins {u_adder/b[15]}]  \
  [get_pins {u_adder/b[16]}]  \
  [get_pins {u_adder/b[17]}]  \
  [get_pins {u_adder/b[18]}]  \
  [get_pins {u_adder/b[19]}]  \
  [get_pins {u_adder/b[20]}]  \
  [get_pins {u_adder/b[21]}]  \
  [get_pins {u_adder/b[22]}]  \
  [get_pins {u_adder/b[23]}]  \
  [get_pins {u_adder/b[24]}]  \
  [get_pins {u_adder/b[25]}]  \
  [get_pins {u_adder/b[26]}]  \
  [get_pins {u_adder/b[27]}]  \
  [get_pins {u_adder/b[28]}]  \
  [get_pins {u_adder/b[29]}]  \
  [get_pins {u_adder/b[30]}]  \
  [get_pins {u_adder/b[31]}]  \
  [get_pins {u_adder/b[32]}]  \
  [get_pins {u_adder/b[33]}]  \
  [get_pins {u_adder/b[34]}]  \
  [get_pins {u_adder/b[35]}]  \
  [get_pins {u_adder/b[36]}]  \
  [get_pins {u_adder/b[37]}]  \
  [get_pins {u_adder/b[38]}]  \
  [get_pins {u_adder/b[39]}]  \
  [get_pins {u_adder/b[40]}]  \
  [get_pins {u_adder/b[41]}]  \
  [get_pins {u_adder/b[42]}]  \
  [get_pins {u_adder/b[43]}]  \
  [get_pins {u_adder/b[44]}]  \
  [get_pins {u_adder/b[45]}]  \
  [get_pins {u_adder/b[46]}]  \
  [get_pins {u_adder/b[47]}]  \
  [get_pins {u_adder/b[48]}]  \
  [get_pins {u_adder/b[49]}]  \
  [get_pins {u_adder/b[50]}]  \
  [get_pins {u_adder/b[51]}]  \
  [get_pins {u_adder/b[52]}]  \
  [get_pins {u_adder/b[53]}]  \
  [get_pins {u_adder/b[54]}]  \
  [get_pins {u_adder/b[55]}]  \
  [get_pins {u_adder/b[56]}]  \
  [get_pins {u_adder/b[57]}]  \
  [get_pins {u_adder/b[58]}]  \
  [get_pins {u_adder/b[59]}]  \
  [get_pins {u_adder/b[60]}]  \
  [get_pins {u_adder/b[61]}]  \
  [get_pins {u_adder/b[62]}]  \
  [get_pins {u_adder/b[63]}]  \
  [get_pins {u_adder/a[0]}]  \
  [get_pins {u_adder/a[1]}]  \
  [get_pins {u_adder/a[2]}]  \
  [get_pins {u_adder/a[3]}]  \
  [get_pins {u_adder/a[4]}]  \
  [get_pins {u_adder/a[5]}]  \
  [get_pins {u_adder/a[6]}]  \
  [get_pins {u_adder/a[7]}]  \
  [get_pins {u_adder/a[8]}]  \
  [get_pins {u_adder/a[9]}]  \
  [get_pins {u_adder/a[10]}]  \
  [get_pins {u_adder/a[11]}]  \
  [get_pins {u_adder/a[12]}]  \
  [get_pins {u_adder/a[13]}]  \
  [get_pins {u_adder/a[14]}]  \
  [get_pins {u_adder/a[15]}]  \
  [get_pins {u_adder/a[16]}]  \
  [get_pins {u_adder/a[17]}]  \
  [get_pins {u_adder/a[18]}]  \
  [get_pins {u_adder/a[19]}]  \
  [get_pins {u_adder/a[20]}]  \
  [get_pins {u_adder/a[21]}]  \
  [get_pins {u_adder/a[22]}]  \
  [get_pins {u_adder/a[23]}]  \
  [get_pins {u_adder/a[24]}]  \
  [get_pins {u_adder/a[25]}]  \
  [get_pins {u_adder/a[26]}]  \
  [get_pins {u_adder/a[27]}]  \
  [get_pins {u_adder/a[28]}]  \
  [get_pins {u_adder/a[29]}]  \
  [get_pins {u_adder/a[30]}]  \
  [get_pins {u_adder/a[31]}]  \
  [get_pins {u_adder/a[32]}]  \
  [get_pins {u_adder/a[33]}]  \
  [get_pins {u_adder/a[34]}]  \
  [get_pins {u_adder/a[35]}]  \
  [get_pins {u_adder/a[36]}]  \
  [get_pins {u_adder/a[37]}]  \
  [get_pins {u_adder/a[38]}]  \
  [get_pins {u_adder/a[39]}]  \
  [get_pins {u_adder/a[40]}]  \
  [get_pins {u_adder/a[41]}]  \
  [get_pins {u_adder/a[42]}]  \
  [get_pins {u_adder/a[43]}]  \
  [get_pins {u_adder/a[44]}]  \
  [get_pins {u_adder/a[45]}]  \
  [get_pins {u_adder/a[46]}]  \
  [get_pins {u_adder/a[47]}]  \
  [get_pins {u_adder/a[48]}]  \
  [get_pins {u_adder/a[49]}]  \
  [get_pins {u_adder/a[50]}]  \
  [get_pins {u_adder/a[51]}]  \
  [get_pins {u_adder/a[52]}]  \
  [get_pins {u_adder/a[53]}]  \
  [get_pins {u_adder/a[54]}]  \
  [get_pins {u_adder/a[55]}]  \
  [get_pins {u_adder/a[56]}]  \
  [get_pins {u_adder/a[57]}]  \
  [get_pins {u_adder/a[58]}]  \
  [get_pins {u_adder/a[59]}]  \
  [get_pins {u_adder/a[60]}]  \
  [get_pins {u_adder/a[61]}]  \
  [get_pins {u_adder/a[62]}]  \
  [get_pins {u_adder/a[63]}]  \
  [get_pins u_adder/start]  \
  [get_pins u_adder/reset_n]  \
  [get_pins u_adder/clk]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[64]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[63]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[62]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[61]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[60]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[59]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[58]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[57]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[56]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[55]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[54]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[53]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[52]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[51]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[50]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[49]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[48]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[47]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[46]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[45]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[44]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[43]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[42]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[41]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[40]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[39]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[38]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[37]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[36]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[35]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[34]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[33]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[32]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[31]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[30]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[29]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[28]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[27]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[26]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[25]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[24]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[23]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[22]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[21]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[20]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[19]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[18]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[17]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[16]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[15]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[14]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[13]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[12]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[11]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[10]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[9]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[8]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[7]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[6]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[5]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[4]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[3]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[2]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[1]}]  \
  [get_pins {u_adder/csa_tree_ADD_TC_OP_2_groupi/out_0[0]}]  \
  [get_pins {u_reg/g2/Z[15]}]  \
  [get_pins {u_reg/g2/Z[14]}]  \
  [get_pins {u_reg/g2/Z[13]}]  \
  [get_pins {u_reg/g2/Z[12]}]  \
  [get_pins {u_reg/g2/Z[11]}]  \
  [get_pins {u_reg/g2/Z[10]}]  \
  [get_pins {u_reg/g2/Z[9]}]  \
  [get_pins {u_reg/g2/Z[8]}]  \
  [get_pins {u_reg/g2/Z[7]}]  \
  [get_pins {u_reg/g2/Z[6]}]  \
  [get_pins {u_reg/g2/Z[5]}]  \
  [get_pins {u_reg/g2/Z[4]}]  \
  [get_pins {u_reg/g2/Z[3]}]  \
  [get_pins {u_reg/g2/Z[2]}]  \
  [get_pins {u_reg/g2/Z[1]}]  \
  [get_pins {u_reg/g2/Z[0]}]  \
  [get_pins {u_reg/sll_41_55/Z[15]}]  \
  [get_pins {u_reg/sll_41_55/Z[14]}]  \
  [get_pins {u_reg/sll_41_55/Z[13]}]  \
  [get_pins {u_reg/sll_41_55/Z[12]}]  \
  [get_pins {u_reg/sll_41_55/Z[11]}]  \
  [get_pins {u_reg/sll_41_55/Z[10]}]  \
  [get_pins {u_reg/sll_41_55/Z[9]}]  \
  [get_pins {u_reg/sll_41_55/Z[8]}]  \
  [get_pins {u_reg/sll_41_55/Z[7]}]  \
  [get_pins {u_reg/sll_41_55/Z[6]}]  \
  [get_pins {u_reg/sll_41_55/Z[5]}]  \
  [get_pins {u_reg/sll_41_55/Z[4]}]  \
  [get_pins {u_reg/sll_41_55/Z[3]}]  \
  [get_pins {u_reg/sll_41_55/Z[2]}]  \
  [get_pins {u_reg/sll_41_55/Z[1]}]  \
  [get_pins {u_reg/sll_41_55/Z[0]}] ]
group_path -weight 1.000000 -name cg_enable_group_clk -through [list \
  [get_pins u_adder/RC_CG_HIER_INST0/enable]  \
  [get_pins u_adder/RC_CG_HIER_INST0/RC_CGIC_INST/E]  \
  [get_pins u_alu/RC_CG_HIER_INST1/enable]  \
  [get_pins u_alu/RC_CG_HIER_INST1/RC_CGIC_INST/E]  \
  [get_pins u_alu/RC_CG_HIER_INST2/enable]  \
  [get_pins u_alu/RC_CG_HIER_INST2/RC_CGIC_INST/E]  \
  [get_pins u_disp/RC_CG_HIER_INST3/enable]  \
  [get_pins u_disp/RC_CG_HIER_INST3/RC_CGIC_INST/E]  \
  [get_pins u_disp/RC_CG_HIER_INST4/enable]  \
  [get_pins u_disp/RC_CG_HIER_INST4/RC_CGIC_INST/E]  \
  [get_pins u_fifo/RC_CG_HIER_INST5/enable]  \
  [get_pins u_fifo/RC_CG_HIER_INST5/RC_CGIC_INST/E]  \
  [get_pins u_fifo/RC_CG_HIER_INST6/enable]  \
  [get_pins u_fifo/RC_CG_HIER_INST6/RC_CGIC_INST/E]  \
  [get_pins u_fifo/RC_CG_HIER_INST7/enable]  \
  [get_pins u_fifo/RC_CG_HIER_INST7/RC_CGIC_INST/E]  \
  [get_pins u_fifo/RC_CG_HIER_INST8/enable]  \
  [get_pins u_fifo/RC_CG_HIER_INST8/RC_CGIC_INST/E]  \
  [get_pins u_pwr/RC_CG_HIER_INST9/enable]  \
  [get_pins u_pwr/RC_CG_HIER_INST9/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST10/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST10/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST11/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST11/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST12/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST12/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST13/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST13/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST14/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST14/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST15/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST15/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST16/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST16/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST17/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST17/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST18/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST18/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST19/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST19/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST20/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST20/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST21/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST21/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST22/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST22/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST23/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST23/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST24/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST24/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST25/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST25/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST26/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST26/RC_CGIC_INST/E]  \
  [get_pins u_adder/RC_CG_HIER_INST0/enable]  \
  [get_pins u_adder/RC_CG_HIER_INST0/RC_CGIC_INST/E]  \
  [get_pins u_alu/RC_CG_HIER_INST1/enable]  \
  [get_pins u_alu/RC_CG_HIER_INST1/RC_CGIC_INST/E]  \
  [get_pins u_alu/RC_CG_HIER_INST2/enable]  \
  [get_pins u_alu/RC_CG_HIER_INST2/RC_CGIC_INST/E]  \
  [get_pins u_disp/RC_CG_HIER_INST3/enable]  \
  [get_pins u_disp/RC_CG_HIER_INST3/RC_CGIC_INST/E]  \
  [get_pins u_disp/RC_CG_HIER_INST4/enable]  \
  [get_pins u_disp/RC_CG_HIER_INST4/RC_CGIC_INST/E]  \
  [get_pins u_fifo/RC_CG_HIER_INST5/enable]  \
  [get_pins u_fifo/RC_CG_HIER_INST5/RC_CGIC_INST/E]  \
  [get_pins u_fifo/RC_CG_HIER_INST6/enable]  \
  [get_pins u_fifo/RC_CG_HIER_INST6/RC_CGIC_INST/E]  \
  [get_pins u_fifo/RC_CG_HIER_INST7/enable]  \
  [get_pins u_fifo/RC_CG_HIER_INST7/RC_CGIC_INST/E]  \
  [get_pins u_fifo/RC_CG_HIER_INST8/enable]  \
  [get_pins u_fifo/RC_CG_HIER_INST8/RC_CGIC_INST/E]  \
  [get_pins u_pwr/RC_CG_HIER_INST9/enable]  \
  [get_pins u_pwr/RC_CG_HIER_INST9/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST10/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST10/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST11/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST11/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST12/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST12/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST13/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST13/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST14/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST14/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST15/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST15/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST16/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST16/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST17/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST17/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST18/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST18/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST19/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST19/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST20/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST20/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST21/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST21/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST22/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST22/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST23/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST23/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST24/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST24/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST25/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST25/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST26/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST26/RC_CGIC_INST/E]  \
  [get_pins u_adder/RC_CG_HIER_INST0/enable]  \
  [get_pins u_adder/RC_CG_HIER_INST0/RC_CGIC_INST/E]  \
  [get_pins u_alu/RC_CG_HIER_INST1/enable]  \
  [get_pins u_alu/RC_CG_HIER_INST1/RC_CGIC_INST/E]  \
  [get_pins u_alu/RC_CG_HIER_INST2/enable]  \
  [get_pins u_alu/RC_CG_HIER_INST2/RC_CGIC_INST/E]  \
  [get_pins u_disp/RC_CG_HIER_INST3/enable]  \
  [get_pins u_disp/RC_CG_HIER_INST3/RC_CGIC_INST/E]  \
  [get_pins u_disp/RC_CG_HIER_INST4/enable]  \
  [get_pins u_disp/RC_CG_HIER_INST4/RC_CGIC_INST/E]  \
  [get_pins u_fifo/RC_CG_HIER_INST5/enable]  \
  [get_pins u_fifo/RC_CG_HIER_INST5/RC_CGIC_INST/E]  \
  [get_pins u_fifo/RC_CG_HIER_INST6/enable]  \
  [get_pins u_fifo/RC_CG_HIER_INST6/RC_CGIC_INST/E]  \
  [get_pins u_fifo/RC_CG_HIER_INST7/enable]  \
  [get_pins u_fifo/RC_CG_HIER_INST7/RC_CGIC_INST/E]  \
  [get_pins u_fifo/RC_CG_HIER_INST8/enable]  \
  [get_pins u_fifo/RC_CG_HIER_INST8/RC_CGIC_INST/E]  \
  [get_pins u_pwr/RC_CG_HIER_INST9/enable]  \
  [get_pins u_pwr/RC_CG_HIER_INST9/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST10/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST10/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST11/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST11/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST12/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST12/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST13/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST13/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST14/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST14/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST15/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST15/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST16/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST16/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST17/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST17/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST18/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST18/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST19/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST19/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST20/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST20/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST21/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST21/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST22/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST22/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST23/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST23/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST24/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST24/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST25/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST25/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST26/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST26/RC_CGIC_INST/E]  \
  [get_pins u_adder/RC_CG_HIER_INST0/enable]  \
  [get_pins u_adder/RC_CG_HIER_INST0/RC_CGIC_INST/E]  \
  [get_pins u_alu/RC_CG_HIER_INST1/enable]  \
  [get_pins u_alu/RC_CG_HIER_INST1/RC_CGIC_INST/E]  \
  [get_pins u_alu/RC_CG_HIER_INST2/enable]  \
  [get_pins u_alu/RC_CG_HIER_INST2/RC_CGIC_INST/E]  \
  [get_pins u_disp/RC_CG_HIER_INST3/enable]  \
  [get_pins u_disp/RC_CG_HIER_INST3/RC_CGIC_INST/E]  \
  [get_pins u_disp/RC_CG_HIER_INST4/enable]  \
  [get_pins u_disp/RC_CG_HIER_INST4/RC_CGIC_INST/E]  \
  [get_pins u_fifo/RC_CG_HIER_INST5/enable]  \
  [get_pins u_fifo/RC_CG_HIER_INST5/RC_CGIC_INST/E]  \
  [get_pins u_fifo/RC_CG_HIER_INST6/enable]  \
  [get_pins u_fifo/RC_CG_HIER_INST6/RC_CGIC_INST/E]  \
  [get_pins u_fifo/RC_CG_HIER_INST7/enable]  \
  [get_pins u_fifo/RC_CG_HIER_INST7/RC_CGIC_INST/E]  \
  [get_pins u_fifo/RC_CG_HIER_INST8/enable]  \
  [get_pins u_fifo/RC_CG_HIER_INST8/RC_CGIC_INST/E]  \
  [get_pins u_pwr/RC_CG_HIER_INST9/enable]  \
  [get_pins u_pwr/RC_CG_HIER_INST9/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST10/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST10/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST11/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST11/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST12/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST12/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST13/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST13/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST14/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST14/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST15/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST15/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST16/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST16/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST17/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST17/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST18/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST18/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST19/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST19/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST20/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST20/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST21/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST21/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST22/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST22/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST23/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST23/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST24/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST24/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST25/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST25/RC_CGIC_INST/E]  \
  [get_pins u_reg/RC_CG_HIER_INST26/enable]  \
  [get_pins u_reg/RC_CG_HIER_INST26/RC_CGIC_INST/E] ]
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports reset_n]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports req_valid]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_unit[1]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_unit[0]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_opcode[2]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_opcode[1]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_opcode[0]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[63]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[62]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[61]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[60]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[59]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[58]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[57]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[56]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[55]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[54]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[53]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[52]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[51]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[50]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[49]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[48]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[47]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[46]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[45]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[44]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[43]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[42]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[41]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[40]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[39]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[38]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[37]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[36]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[35]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[34]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[33]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[32]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[31]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[30]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[29]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[28]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[27]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[26]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[25]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[24]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[23]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[22]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[21]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[20]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[19]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[18]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[17]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[16]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[15]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[14]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[13]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[12]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[11]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[10]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[9]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[8]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[7]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[6]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[5]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[4]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[3]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[2]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[1]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_a[0]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[63]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[62]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[61]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[60]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[59]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[58]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[57]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[56]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[55]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[54]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[53]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[52]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[51]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[50]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[49]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[48]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[47]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[46]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[45]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[44]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[43]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[42]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[41]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[40]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[39]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[38]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[37]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[36]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[35]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[34]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[33]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[32]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[31]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[30]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[29]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[28]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[27]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[26]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[25]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[24]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[23]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[22]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[21]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[20]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[19]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[18]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[17]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[16]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[15]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[14]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[13]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[12]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[11]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[10]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[9]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[8]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[7]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[6]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[5]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[4]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[3]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[2]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[1]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_b[0]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_addr[3]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_addr[2]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_addr[1]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {req_addr[0]}]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports req_cin]
set_input_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports req_write]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports reset_n]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports req_valid]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_unit[1]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_unit[0]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_opcode[2]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_opcode[1]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_opcode[0]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[63]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[62]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[61]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[60]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[59]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[58]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[57]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[56]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[55]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[54]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[53]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[52]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[51]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[50]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[49]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[48]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[47]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[46]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[45]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[44]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[43]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[42]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[41]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[40]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[39]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[38]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[37]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[36]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[35]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[34]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[33]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[32]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[31]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[30]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[29]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[28]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[27]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[26]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[25]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[24]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[23]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[22]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[21]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[20]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[19]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[18]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[17]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[16]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[15]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[14]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[13]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[12]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[11]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[10]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[9]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[8]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[7]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[6]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[5]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[4]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[3]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[2]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[1]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_a[0]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[63]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[62]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[61]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[60]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[59]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[58]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[57]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[56]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[55]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[54]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[53]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[52]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[51]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[50]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[49]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[48]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[47]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[46]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[45]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[44]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[43]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[42]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[41]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[40]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[39]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[38]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[37]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[36]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[35]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[34]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[33]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[32]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[31]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[30]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[29]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[28]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[27]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[26]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[25]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[24]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[23]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[22]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[21]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[20]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[19]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[18]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[17]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[16]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[15]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[14]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[13]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[12]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[11]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[10]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[9]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[8]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[7]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[6]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[5]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[4]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[3]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[2]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[1]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_b[0]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_addr[3]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_addr[2]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_addr[1]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {req_addr[0]}]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports req_cin]
set_input_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports req_write]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports req_ready]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports resp_valid]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[64]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[63]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[62]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[61]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[60]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[59]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[58]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[57]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[56]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[55]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[54]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[53]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[52]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[51]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[50]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[49]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[48]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[47]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[46]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[45]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[44]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[43]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[42]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[41]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[40]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[39]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[38]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[37]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[36]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[35]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[34]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[33]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[32]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[31]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[30]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[29]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[28]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[27]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[26]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[25]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[24]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[23]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[22]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[21]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[20]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[19]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[18]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[17]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[16]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[15]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[14]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[13]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[12]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[11]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[10]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[9]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[8]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[7]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[6]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[5]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[4]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[3]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[2]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[1]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_data[0]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_unit[1]}]
set_output_delay -clock [get_clocks clk] -add_delay -max 0.05 [get_ports {resp_unit[0]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports req_ready]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports resp_valid]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[64]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[63]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[62]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[61]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[60]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[59]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[58]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[57]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[56]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[55]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[54]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[53]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[52]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[51]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[50]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[49]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[48]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[47]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[46]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[45]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[44]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[43]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[42]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[41]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[40]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[39]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[38]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[37]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[36]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[35]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[34]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[33]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[32]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[31]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[30]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[29]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[28]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[27]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[26]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[25]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[24]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[23]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[22]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[21]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[20]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[19]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[18]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[17]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[16]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[15]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[14]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[13]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[12]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[11]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[10]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[9]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[8]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[7]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[6]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[5]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[4]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[3]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[2]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[1]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_data[0]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_unit[1]}]
set_output_delay -clock [get_clocks clk] -add_delay -min 0.03 [get_ports {resp_unit[0]}]
set_max_dynamic_power 0.0
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports reset_n]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports req_valid]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_unit[1]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_unit[0]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_opcode[2]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_opcode[1]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_opcode[0]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[63]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[62]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[61]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[60]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[59]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[58]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[57]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[56]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[55]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[54]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[53]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[52]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[51]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[50]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[49]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[48]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[47]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[46]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[45]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[44]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[43]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[42]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[41]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[40]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[39]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[38]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[37]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[36]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[35]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[34]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[33]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[32]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[31]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[30]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[29]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[28]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[27]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[26]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[25]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[24]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[23]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[22]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[21]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[20]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[19]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[18]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[17]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[16]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[15]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[14]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[13]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[12]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[11]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[10]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[9]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[8]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[7]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[6]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[5]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[4]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[3]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[2]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[1]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_a[0]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[63]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[62]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[61]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[60]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[59]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[58]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[57]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[56]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[55]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[54]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[53]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[52]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[51]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[50]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[49]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[48]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[47]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[46]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[45]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[44]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[43]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[42]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[41]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[40]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[39]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[38]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[37]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[36]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[35]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[34]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[33]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[32]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[31]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[30]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[29]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[28]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[27]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[26]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[25]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[24]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[23]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[22]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[21]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[20]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[19]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[18]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[17]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[16]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[15]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[14]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[13]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[12]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[11]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[10]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[9]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[8]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[7]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[6]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[5]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[4]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[3]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[2]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[1]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_b[0]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_addr[3]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_addr[2]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_addr[1]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports {req_addr[0]}]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports req_cin]
set_driving_cell -lib_cell INVD12BWP16P90 -library N16ADFP_StdCellss0p72v125c -pin "ZN" [get_ports req_write]
set_wire_load_mode "segmented"
set_clock_uncertainty -setup 0.02 [get_clocks clk]
set_clock_uncertainty -hold 0.02 [get_clocks clk]
