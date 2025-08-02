# File saved with Nlview 7.8.0 2024-04-26 e1825d835c VDI=44 GEI=38 GUI=JA:21.0 threadsafe
# 
# non-default properties - (restore without -noprops)
property -colorscheme classic
property attrcolor #000000
property attrfontsize 8
property autobundle 1
property backgroundcolor #ffffff
property boxcolor0 #000000
property boxcolor1 #000000
property boxcolor2 #000000
property boxinstcolor #000000
property boxpincolor #000000
property buscolor #008000
property closeenough 5
property createnetattrdsp 2048
property decorate 1
property elidetext 40
property fillcolor1 #ffffcc
property fillcolor2 #dfebf8
property fillcolor3 #f0f0f0
property gatecellname 2
property instattrmax 30
property instdrag 15
property instorder 1
property marksize 12
property maxfontsize 15
property maxzoom 6.25
property netcolor #19b400
property objecthighlight0 #ff00ff
property objecthighlight1 #ffff00
property objecthighlight2 #00ff00
property objecthighlight3 #0095ff
property objecthighlight4 #8000ff
property objecthighlight5 #ffc800
property objecthighlight7 #00ffff
property objecthighlight8 #ff00ff
property objecthighlight9 #ccccff
property objecthighlight10 #0ead00
property objecthighlight11 #cefc00
property objecthighlight12 #9e2dbe
property objecthighlight13 #ba6a29
property objecthighlight14 #fc0188
property objecthighlight15 #02f990
property objecthighlight16 #f1b0fb
property objecthighlight17 #fec004
property objecthighlight18 #149bff
property objecthighlight19 #eb591b
property overlaycolor #19b400
property pbuscolor #000000
property pbusnamecolor #000000
property pinattrmax 20
property pinorder 2
property pinpermute 0
property portcolor #000000
property portnamecolor #000000
property ripindexfontsize 4
property rippercolor #000000
property rubberbandcolor #000000
property rubberbandfontsize 15
property selectattr 0
property selectionappearance 2
property selectioncolor #0000ff
property sheetheight 44
property sheetwidth 68
property showmarks 1
property shownetname 0
property showpagenumbers 1
property showripindex 1
property timelimit 1
#
module new traffic_sig_controller work:traffic_sig_controller:NOFILE -nosplit
load symbol RTL_ROM work GEN pinBus A input.left [2:0] pinBus O output.right [1:0] fillcolor 1
load symbol RTL_MUX0 work MUX pin S input.bot pinBus I0 input.left [1:0] pinBus I1 input.left [1:0] pinBus O output.right [1:0] fillcolor 1
load symbol RTL_MUX1 work MUX pin S input.bot pinBus I0 input.left [2:0] pinBus I1 input.left [2:0] pinBus O output.right [2:0] fillcolor 1
load symbol RTL_MUX work MUX pinBus I0 input.left [1:0] pinBus I1 input.left [2:0] pinBus I2 input.left [2:0] pinBus I3 input.left [2:0] pinBus I4 input.left [2:0] pinBus I5 input.left [2:0] pinBus O output.right [2:0] pinBus S input.bot [2:0] fillcolor 1
load symbol RTL_REG_SYNC__BREG_1 work[2:0]swws GEN pin C input.clk.left pinBus D input.left [2:0] pinBus Q output.right [2:0] pin RST input.top fillcolor 1 sandwich 3 prop @bundle 3
load port X input -pg 1 -lvl 0 -x 0 -y 130
load port clear input -pg 1 -lvl 0 -x 0 -y 280
load port clk input -pg 1 -lvl 0 -x 0 -y 330
load portBus cntry output [1:0] -attr @name cntry[1:0] -pg 1 -lvl 5 -x 1080 -y 250
load portBus hwy output [1:0] -attr @name hwy[1:0] -pg 1 -lvl 5 -x 1080 -y 340
load inst cntry_i RTL_ROM work -attr @cell(#000000) RTL_ROM -pinBusAttr A @name A[2:0] -pinBusAttr O @name O[1:0] -pg 1 -lvl 4 -x 950 -y 250
load inst hwy_i RTL_ROM work -attr @cell(#000000) RTL_ROM -pinBusAttr A @name A[2:0] -pinBusAttr O @name O[1:0] -pg 1 -lvl 4 -x 950 -y 340
load inst next_state0_i RTL_MUX0 work -attr @cell(#000000) RTL_MUX -pinBusAttr I0 @name I0[1:0] -pinBusAttr I0 @attr V=B\"01\",\ S=1'b1 -pinBusAttr I1 @name I1[1:0] -pinBusAttr I1 @attr S=default -pinBusAttr O @name O[1:0] -pg 1 -lvl 1 -x 230 -y 70
load inst next_state0_i__0 RTL_MUX1 work -attr @cell(#000000) RTL_MUX -pinBusAttr I0 @name I0[2:0] -pinBusAttr I0 @attr V=B\"011\",\ S=1'b1 -pinBusAttr I1 @name I1[2:0] -pinBusAttr I1 @attr V=B\"100\",\ S=default -pinBusAttr O @name O[2:0] -pg 1 -lvl 1 -x 230 -y 190
load inst next_state_i RTL_MUX work -attr @cell(#000000) RTL_MUX -pinBusAttr I0 @name I0[1:0] -pinBusAttr I0 @attr S=3'b000 -pinBusAttr I1 @name I1[2:0] -pinBusAttr I1 @attr V=B\"010\",\ S=3'b001 -pinBusAttr I2 @name I2[2:0] -pinBusAttr I2 @attr V=B\"011\",\ S=3'b010 -pinBusAttr I3 @name I3[2:0] -pinBusAttr I3 @attr S=3'b011 -pinBusAttr I4 @name I4[2:0] -pinBusAttr I4 @attr S=3'b100 -pinBusAttr I5 @name I5[2:0] -pinBusAttr I5 @attr S=default -pinBusAttr O @name O[2:0] -pinBusAttr S @name S[2:0] -pg 1 -lvl 2 -x 560 -y 150
load inst prest_state_reg[2:0] RTL_REG_SYNC__BREG_1 work[2:0]swws -attr @cell(#000000) RTL_REG_SYNC -pg 1 -lvl 3 -x 730 -y 340
load net <const0> -ground -pin next_state0_i I0[1] -pin next_state0_i I1[1] -pin next_state0_i I1[0] -pin next_state0_i__0 I0[2] -pin next_state0_i__0 I1[1] -pin next_state0_i__0 I1[0] -pin next_state_i I1[2] -pin next_state_i I1[0] -pin next_state_i I2[2] -pin next_state_i I4[2] -pin next_state_i I4[1] -pin next_state_i I4[0] -pin next_state_i I5[2] -pin next_state_i I5[1] -pin next_state_i I5[0]
load net <const1> -power -pin next_state0_i I0[0] -pin next_state0_i__0 I0[1] -pin next_state0_i__0 I0[0] -pin next_state0_i__0 I1[2] -pin next_state_i I1[1] -pin next_state_i I2[1] -pin next_state_i I2[0]
load net X -port X -pin next_state0_i S -pin next_state0_i__0 S
netloc X 1 0 1 20 130n
load net clear -port clear -pin prest_state_reg[2:0] RST
netloc clear 1 0 3 NJ 280 NJ 280 NJ
load net clk -port clk -pin prest_state_reg[2:0] C
netloc clk 1 0 3 NJ 330 NJ 330 NJ
load net cntry[0] -attr @rip(#000000) O[0] -port cntry[0] -pin cntry_i O[0]
load net cntry[1] -attr @rip(#000000) O[1] -port cntry[1] -pin cntry_i O[1]
load net hwy[0] -attr @rip(#000000) O[0] -port hwy[0] -pin hwy_i O[0]
load net hwy[1] -attr @rip(#000000) O[1] -port hwy[1] -pin hwy_i O[1]
load net next_state0_i__0_n_0 -attr @rip(#000000) O[2] -pin next_state0_i__0 O[2] -pin next_state_i I3[2]
load net next_state0_i__0_n_1 -attr @rip(#000000) O[1] -pin next_state0_i__0 O[1] -pin next_state_i I3[1]
load net next_state0_i__0_n_2 -attr @rip(#000000) O[0] -pin next_state0_i__0 O[0] -pin next_state_i I3[0]
load net next_state0_i_n_0 -attr @rip(#000000) O[1] -pin next_state0_i O[1] -pin next_state_i I0[1]
load net next_state0_i_n_1 -attr @rip(#000000) O[0] -pin next_state0_i O[0] -pin next_state_i I0[0]
load net next_state[0] -attr @rip(#000000) O[0] -pin next_state_i O[0] -pin prest_state_reg[2:0] D[0]
load net next_state[1] -attr @rip(#000000) O[1] -pin next_state_i O[1] -pin prest_state_reg[2:0] D[1]
load net next_state[2] -attr @rip(#000000) O[2] -pin next_state_i O[2] -pin prest_state_reg[2:0] D[2]
load net prest_state[0] -attr @rip(#000000) 0 -pin cntry_i A[0] -pin hwy_i A[0] -pin next_state_i S[0] -pin prest_state_reg[2:0] Q[0]
load net prest_state[1] -attr @rip(#000000) 1 -pin cntry_i A[1] -pin hwy_i A[1] -pin next_state_i S[1] -pin prest_state_reg[2:0] Q[1]
load net prest_state[2] -attr @rip(#000000) 2 -pin cntry_i A[2] -pin hwy_i A[2] -pin next_state_i S[2] -pin prest_state_reg[2:0] Q[2]
load netBundle @cntry 2 cntry[1] cntry[0] -autobundled
netbloc @cntry 1 4 1 NJ 250
load netBundle @hwy 2 hwy[1] hwy[0] -autobundled
netbloc @hwy 1 4 1 NJ 340
load netBundle @next_state0_i_n_ 2 next_state0_i_n_0 next_state0_i_n_1 -autobundled
netbloc @next_state0_i_n_ 1 1 1 350J 70n
load netBundle @next_state0_i__0_n_ 3 next_state0_i__0_n_0 next_state0_i__0_n_1 next_state0_i__0_n_2 -autobundled
netbloc @next_state0_i__0_n_ 1 1 1 350J 160n
load netBundle @next_state 3 next_state[2] next_state[1] next_state[0] -autobundled
netbloc @next_state 1 2 1 680 150n
load netBundle @prest_state 3 prest_state[2] prest_state[1] prest_state[0] -autobundled
netbloc @prest_state 1 2 2 N 250 920
levelinfo -pg 1 0 230 560 730 950 1080
pagesize -pg 1 -db -bbox -sgen -80 0 1190 410
show
fullfit
#
# initialize ictrl to current module traffic_sig_controller work:traffic_sig_controller:NOFILE
ictrl init topinfo |
