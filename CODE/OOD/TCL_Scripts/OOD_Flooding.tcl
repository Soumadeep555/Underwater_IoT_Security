set opt(chan)		Channel/UnderwaterChannel
set opt(prop)		Propagation/UnderwaterPropagation
set opt(netif)		Phy/UnderwaterPhy
set opt(mac)		Mac/UnderwaterMac/BroadcastMac
set opt(ifq)		Queue/DropTail
set opt(ll)		LL
set opt(energy)         EnergyModel
set opt(txpower)        1
set opt(rxpower)        1
set opt(initialenergy)  10000
set opt(idlepower)      0
set opt(ant)            Antenna/OmniAntenna  
set opt(filters)        GradientFilter    ;# options can be one or more of 
                                ;# TPP/OPP/Gear/Rmst/SourceRoute/Log/TagFilter

set opt(ifqlen)		50	;# max packet in ifq
set opt(nn)		65	;# number of nodes in each layer
set opt(x)		100	;# X dimension of the topography
set opt(y)	        100  ;# Y dimension of the topography
set opt(z)              100
set opt(datarate)       0.1
set opt(seed)		0        ;# random seed
set opt(stop)		600	;# simulation time
set opt(tr)		"OOD_Flooding.tr"	;# trace file
set opt(nam)            "OOD_Flooding.nam"  ;# nam file
set opt(datafile)	 "OOD_Flooding.data";# data file
set opt(adhocRouting)   Vectorbasedforward
set opt(width)          100

# ==================================================================

LL set mindelay_		50us
LL set delay_			25us


# unity gain, omni-directional antennas
# set up the antennas to be centered in the node and 1.5 meters above it
Antenna/OmniAntenna set X_ 0
Antenna/OmniAntenna set Y_ 0
Antenna/OmniAntenna set Z_ 0.05
Antenna/OmniAntenna set Gt_ 1.0
Antenna/OmniAntenna set Gr_ 1.0

Mac/UnderwaterMac set bit_rate_  1.0e4
Mac/UnderwaterMac set encoding_efficiency_  1
Mac/UnderwaterMac/BroadcastMac set packet_size_  568

# Initialize the SharedMedia interface with parameters to make
# it work like the 914MHz Lucent WaveLAN DSSS radio interface
Phy/UnderwaterPhy set CPThresh_ 100  ;#10.0
Phy/UnderwaterPhy set CSThresh_ 0  ;#1.559e-11
Phy/UnderwaterPhy set RXThresh_ 0   ;#3.652e-10
Phy/UnderwaterPhy set Pt_ 0.2818
Phy/UnderwaterPhy set freq_ 25  ;#frequency range in khz 
Phy/UnderwaterPhy set K_ 2.0   ;#spherical spreading

Agent/Vectorbasedforward set hop_by_hop_ 1

# ==================================================================
# Main Program
# =================================================================

#
# Initialize Global Variables
# 
#set sink_ 1


remove-all-packet-headers 
#remove-packet-header AODV ARP TORA  IMEP TFRC
add-packet-header IP Mac LL  ARP  UWVB RMAC

set ns_ [new Simulator]
set topo  [new Topography]

$topo load_cubicgrid $opt(x) $opt(y) $opt(z)
set tracefd	[open $opt(tr) w]
$ns_ trace-all $tracefd

set nf [open $opt(nam) w]
$ns_ namtrace-all-wireless $nf $opt(x) $opt(y)

set data [open $opt(datafile) a]

set god_ [create-god $opt(nn)]

set chan_1_ [new $opt(chan)]

$ns_ at 0.0 "$god_  set_filename $opt(datafile)"


global defaultRNG
$defaultRNG seed $opt(seed)

$ns_ node-config -adhocRouting $opt(adhocRouting) \
		 -llType $opt(ll) \
		 -macType $opt(mac) \
		 -ifqType $opt(ifq) \
		 -ifqLen $opt(ifqlen) \
		 -antType $opt(ant) \
		 -propType $opt(prop) \
		 -phyType $opt(netif) \
		 -agentTrace ON \
                 -routerTrace ON \
                 -macTrace ON\
                 -topoInstance $topo\
                 -energyModel $opt(energy)\
                 -txpower $opt(txpower)\
                 -rxpower $opt(rxpower)\
                 -initialEnergy $opt(initialenergy)\
                 -idlePower $opt(idlepower)\
                 -channel $chan_1_


set node_(0) [$ns_  node 0]
$node_(0) set sinkStatus_ 1
$god_ new_node $node_(0)
$node_(0) set X_  0
$node_(0) set Y_  0
$node_(0) set Z_   0.0
$node_(0) set passive 1
set a_(0) [new Agent/UWSink]
$ns_ attach-agent $node_(0) $a_(0)
$a_(0) attach-vectorbasedforward $opt(width)
$a_(0) cmd set-range 20
$a_(0) cmd set-target-x -2
$a_(0) cmd set-target-y -1
$a_(0) cmd set-target-z -2
$a_(0) cmd set-filename $opt(datafile)



set node_(1) [$ns_  node 1]
$node_(1) set sinkStatus_ 1
$god_ new_node $node_(1)
$node_(1) set X_  0
$node_(1) set Y_  70
$node_(1) set Z_   0
$node_(1) set-cx  0
$node_(1) set-cy  70
$node_(1) set-cz  0
set a_(1) [new Agent/UWSink]
$ns_ attach-agent $node_(1) $a_(1)
$a_(1) attach-vectorbasedforward $opt(width)
 $a_(1) cmd set-range 20
 $a_(1) cmd set-target-x   0
 $a_(1) cmd set-target-y   0
 $a_(1) cmd set-target-z   0
 $a_(1) set data_rate_ 0.05
$a_(1) cmd set-filename $opt(datafile)


set node_(2) [$ns_  node 2]
$node_(2) set sinkStatus_ 1
$god_ new_node $node_(2)
$node_(2) set X_  0
$node_(2) set Y_  140
$node_(2) set Z_   0
$node_(2) set-cx  0
$node_(2) set-cy  140
$node_(2) set-cz  0
set a_(2) [new Agent/UWSink]
$ns_ attach-agent $node_(2) $a_(2)
$a_(2) attach-vectorbasedforward $opt(width)
 $a_(2) cmd set-range 20
 $a_(2) cmd set-target-x   0
 $a_(2) cmd set-target-y   0
 $a_(2) cmd set-target-z   0
 $a_(2) set data_rate_ 0.05
$a_(2) cmd set-filename $opt(datafile)


set node_(3) [$ns_  node 3]
$node_(3) set sinkStatus_ 1
$god_ new_node $node_(3)
$node_(3) set X_  0
$node_(3) set Y_  180
$node_(3) set Z_   0
$node_(3) set-cx  0
$node_(3) set-cy  0
$node_(3) set-cz  0
set a_(3) [new Agent/UWSink]
$ns_ attach-agent $node_(3) $a_(3)
$a_(3) attach-vectorbasedforward $opt(width)
 $a_(3) cmd set-range 30
 $a_(3) cmd set-target-x   0
 $a_(3) cmd set-target-y   0
 $a_(3) cmd set-target-z   0
 $a_(3) set data_rate_ 0.05
$a_(3) cmd set-filename $opt(datafile)


set node_(4) [$ns_  node 4]
$node_(4) set sinkStatus_ 1
$god_ new_node $node_(4)
$node_(4) set X_  50
$node_(4) set Y_  210
$node_(4) set Z_   0
$node_(4) set-cx  50
$node_(4) set-cy  210
$node_(4) set-cz  0
set a_(4) [new Agent/UWSink]
$ns_ attach-agent $node_(4) $a_(4)
$a_(4) attach-vectorbasedforward $opt(width)
 $a_(4) cmd set-range 20
 $a_(4) cmd set-target-x   0
 $a_(4) cmd set-target-y   0
 $a_(4) cmd set-target-z   0
 $a_(4) set data_rate_ 0.05
$a_(4) cmd set-filename $opt(datafile)



set node_(5) [$ns_  node 5]
$node_(5) set sinkStatus_ 1
$god_ new_node $node_(5)
$node_(5) set X_  -50
$node_(5) set Y_  210
$node_(5) set Z_   0
$node_(5) set-cx  -50
$node_(5) set-cy  210
$node_(5) set-cz  0
set a_(5) [new Agent/UWSink]
$ns_ attach-agent $node_(5) $a_(5)
$a_(5) attach-vectorbasedforward $opt(width)
 $a_(5) cmd set-range 20
 $a_(5) cmd set-target-x   0
 $a_(5) cmd set-target-y   0
 $a_(5) cmd set-target-z   0
 $a_(5) set data_rate_ 0.05
$a_(5) cmd set-filename $opt(datafile)

set node_(6) [$ns_  node 6]
$node_(6) set sinkStatus_ 1
$god_ new_node $node_(6)
$node_(6) set X_  50
$node_(6) set Y_  280
$node_(6) set Z_   0
$node_(6) set-cx  50
$node_(6) set-cy  280
$node_(6) set-cz  0
set a_(6) [new Agent/UWSink]
$ns_ attach-agent $node_(6) $a_(6)
$a_(6) attach-vectorbasedforward $opt(width)
 $a_(6) cmd set-range 20
 $a_(6) cmd set-target-x   0
 $a_(6) cmd set-target-y   0
 $a_(6) cmd set-target-z   0
 $a_(6) set data_rate_ 0.8
$a_(6) cmd set-filename $opt(datafile)

set node_(7) [$ns_  node 7]
$node_(7) set sinkStatus_ 1
$god_ new_node $node_(7)
$node_(7) set X_  80
$node_(7) set Y_  280
$node_(7) set Z_   0
$node_(7) set-cx  80
$node_(7) set-cy  280
$node_(7) set-cz  0
set a_(7) [new Agent/UWSink]
$ns_ attach-agent $node_(7) $a_(7)
$a_(7) attach-vectorbasedforward $opt(width)
 $a_(7) cmd set-range 20
 $a_(7) cmd set-target-x   0
 $a_(7) cmd set-target-y   0
 $a_(7) cmd set-target-z   0
 $a_(7) set data_rate_ 0.05
$a_(7) cmd set-filename $opt(datafile)

set node_(8) [$ns_  node 8]
$node_(8) set sinkStatus_ 1
$god_ new_node $node_(8)
$node_(8) set X_  110
$node_(8) set Y_  280
$node_(8) set Z_   0
$node_(8) set-cx  110
$node_(8) set-cy  280
$node_(8) set-cz  0
set a_(8) [new Agent/UWSink]
$ns_ attach-agent $node_(8) $a_(8)
$a_(8) attach-vectorbasedforward $opt(width)
 $a_(8) cmd set-range 20
 $a_(8) cmd set-target-x   0
 $a_(8) cmd set-target-y   0
 $a_(8) cmd set-target-z   0
 $a_(8) set data_rate_ 0.8
$a_(8) cmd set-filename $opt(datafile)

set node_(9) [$ns_  node 9]
$node_(9) set sinkStatus_ 1
$god_ new_node $node_(9)
$node_(9) set X_  50
$node_(9) set Y_  310
$node_(9) set Z_   0
$node_(9) set-cx  50
$node_(9) set-cy  310
$node_(9) set-cz  0
set a_(9) [new Agent/UWSink]
$ns_ attach-agent $node_(9) $a_(9)
$a_(9) attach-vectorbasedforward $opt(width)
 $a_(9) cmd set-range 20
 $a_(9) cmd set-target-x   0
 $a_(9) cmd set-target-y   0
 $a_(9) cmd set-target-z   0
 $a_(9) set data_rate_ 0.05
$a_(9) cmd set-filename $opt(datafile)

set node_(10) [$ns_  node 10]
$node_(10) set sinkStatus_ 1
$god_ new_node $node_(10)
$node_(10) set X_  80
$node_(10) set Y_  310
$node_(10) set Z_   0
$node_(10) set-cx  80
$node_(10) set-cy  310
$node_(10) set-cz  0
set a_(10) [new Agent/UWSink]
$ns_ attach-agent $node_(10) $a_(10)
$a_(10) attach-vectorbasedforward $opt(width)
 $a_(10) cmd set-range 20
 $a_(10) cmd set-target-x   0
 $a_(10) cmd set-target-y   0
 $a_(10) cmd set-target-z   0
 $a_(10) set data_rate_ 0.05
$a_(10) cmd set-filename $opt(datafile)

set node_(11) [$ns_  node 11]
$node_(11) set sinkStatus_ 1
$god_ new_node $node_(11)
$node_(11) set X_  110
$node_(11) set Y_  310
$node_(11) set Z_   0
$node_(11) set-cx  110
$node_(11) set-cy  310
$node_(11) set-cz  0
set a_(11) [new Agent/UWSink]
$ns_ attach-agent $node_(11) $a_(11)
$a_(11) attach-vectorbasedforward $opt(width)
 $a_(11) cmd set-range 20
 $a_(11) cmd set-target-x   0
 $a_(11) cmd set-target-y   0
 $a_(11) cmd set-target-z   0
 $a_(11) set data_rate_ 0.05
$a_(11) cmd set-filename $opt(datafile)

set node_(12) [$ns_  node 12]
$node_(12) set sinkStatus_ 1
$god_ new_node $node_(12)
$node_(12) set X_  -50
$node_(12) set Y_  280
$node_(12) set Z_   0
$node_(12) set-cx  -50
$node_(12) set-cy  280
$node_(12) set-cz  0
set a_(12) [new Agent/UWSink]
$ns_ attach-agent $node_(12) $a_(12)
$a_(12) attach-vectorbasedforward $opt(width)
 $a_(12) cmd set-range 20
 $a_(12) cmd set-target-x   0
 $a_(12) cmd set-target-y   0
 $a_(12) cmd set-target-z   0
 $a_(12) set data_rate_ 0.05
$a_(12) cmd set-filename $opt(datafile)

set node_(13) [$ns_  node 13]
$node_(13) set sinkStatus_ 1
$god_ new_node $node_(13)
$node_(13) set X_  -80
$node_(13) set Y_  280
$node_(13) set Z_   0
$node_(13) set-cx  -80
$node_(13) set-cy  280
$node_(13) set-cz  0
set a_(13) [new Agent/UWSink]
$ns_ attach-agent $node_(13) $a_(13)
$a_(13) attach-vectorbasedforward $opt(width)
 $a_(13) cmd set-range 20
 $a_(13) cmd set-target-x   0
 $a_(13) cmd set-target-y   0
 $a_(13) cmd set-target-z   0
 $a_(13) set data_rate_ 0.05
$a_(13) cmd set-filename $opt(datafile)

set node_(14) [$ns_  node 14]
$node_(14) set sinkStatus_ 1
$god_ new_node $node_(14)
$node_(14) set X_  -110
$node_(14) set Y_  280
$node_(14) set Z_   0
$node_(14) set-cx  -110
$node_(14) set-cy  280
$node_(14) set-cz  0
set a_(14) [new Agent/UWSink]
$ns_ attach-agent $node_(14) $a_(14)
$a_(14) attach-vectorbasedforward $opt(width)
 $a_(14) cmd set-range 20
 $a_(14) cmd set-target-x   0
 $a_(14) cmd set-target-y   0
 $a_(14) cmd set-target-z   0
 $a_(14) set data_rate_ 0.05
$a_(14) cmd set-filename $opt(datafile)

set node_(15) [$ns_  node 15]
$node_(15) set sinkStatus_ 1
$god_ new_node $node_(15)
$node_(15) set X_  -50
$node_(15) set Y_  310
$node_(15) set Z_   0
$node_(15) set-cx  -50
$node_(15) set-cy  310
$node_(15) set-cz  0
set a_(15) [new Agent/UWSink]
$ns_ attach-agent $node_(15) $a_(15)
$a_(15) attach-vectorbasedforward $opt(width)
 $a_(15) cmd set-range 20
 $a_(15) cmd set-target-x   0
 $a_(15) cmd set-target-y   0
 $a_(15) cmd set-target-z   0
 $a_(15) set data_rate_ 0.05
$a_(15) cmd set-filename $opt(datafile)

set node_(16) [$ns_  node 16]
$node_(16) set sinkStatus_ 1
$god_ new_node $node_(16)
$node_(16) set X_  -80
$node_(16) set Y_  310
$node_(16) set Z_   0
$node_(16) set-cx  -80
$node_(16) set-cy  310
$node_(16) set-cz  0
set a_(16) [new Agent/UWSink]
$ns_ attach-agent $node_(16) $a_(16)
$a_(16) attach-vectorbasedforward $opt(width)
 $a_(16) cmd set-range 20
 $a_(16) cmd set-target-x   0
 $a_(16) cmd set-target-y   0
 $a_(16) cmd set-target-z   0
 $a_(16) set data_rate_ 0.05
$a_(16) cmd set-filename $opt(datafile)

set node_(17) [$ns_  node 17]
$node_(17) set sinkStatus_ 1
$god_ new_node $node_(17)
$node_(17) set X_  -110
$node_(17) set Y_  310
$node_(17) set Z_   0
$node_(17) set-cx  -110
$node_(17) set-cy  310
$node_(17) set-cz  0
set a_(17) [new Agent/UWSink]
$ns_ attach-agent $node_(17) $a_(17)
$a_(17) attach-vectorbasedforward $opt(width)
 $a_(17) cmd set-range 20
 $a_(17) cmd set-target-x   0
 $a_(17) cmd set-target-y   0
 $a_(17) cmd set-target-z   0
 $a_(17) set data_rate_ 0.05
$a_(17) cmd set-filename $opt(datafile)

set node_(18) [$ns_  node 18]
$node_(18) set sinkStatus_ 1
$god_ new_node $node_(18)
$node_(18) set X_  -110
$node_(18) set Y_  340
$node_(18) set Z_   0
$node_(18) set-cx  -110
$node_(18) set-cy  340
$node_(18) set-cz  0
set a_(18) [new Agent/UWSink]
$ns_ attach-agent $node_(18) $a_(18)
$a_(18) attach-vectorbasedforward $opt(width)
 $a_(18) cmd set-range 20
 $a_(18) cmd set-target-x   0
 $a_(18) cmd set-target-y   0
 $a_(18) cmd set-target-z   0
 $a_(18) set data_rate_ 0.05
$a_(18) cmd set-filename $opt(datafile)

set node_(19) [$ns_  node 19]
$node_(19) set sinkStatus_ 1
$god_ new_node $node_(19)
$node_(19) set X_  -80
$node_(19) set Y_  340
$node_(19) set Z_   0
$node_(19) set-cx  -80
$node_(19) set-cy  340
$node_(19) set-cz  0
set a_(19) [new Agent/UWSink]
$ns_ attach-agent $node_(19) $a_(19)
$a_(19) attach-vectorbasedforward $opt(width)
 $a_(19) cmd set-range 20
 $a_(19) cmd set-target-x   0
 $a_(19) cmd set-target-y   0
 $a_(19) cmd set-target-z   0
 $a_(19) set data_rate_ 0.05
$a_(19) cmd set-filename $opt(datafile)

set node_(20) [$ns_  node 20]
$node_(20) set sinkStatus_ 1
$god_ new_node $node_(20)
$node_(20) set X_  -50
$node_(20) set Y_  340
$node_(20) set Z_   0
$node_(20) set-cx  -50
$node_(20) set-cy  340
$node_(20) set-cz  0
set a_(20) [new Agent/UWSink]
$ns_ attach-agent $node_(20) $a_(20)
$a_(20) attach-vectorbasedforward $opt(width)
 $a_(20) cmd set-range 20
 $a_(20) cmd set-target-x   0
 $a_(20) cmd set-target-y   0
 $a_(20) cmd set-target-z   0
 $a_(20) set data_rate_ 0.05
$a_(20) cmd set-filename $opt(datafile)

set node_(21) [$ns_  node 21]
$node_(21) set sinkStatus_ 1
$god_ new_node $node_(21)
$node_(21) set X_  -30
$node_(21) set Y_  340
$node_(21) set Z_   0
$node_(21) set-cx  -30
$node_(21) set-cy  340
$node_(21) set-cz  0
set a_(21) [new Agent/UWSink]
$ns_ attach-agent $node_(21) $a_(21)
$a_(21) attach-vectorbasedforward $opt(width)
 $a_(21) cmd set-range 20
 $a_(21) cmd set-target-x   0
 $a_(21) cmd set-target-y   0
 $a_(21) cmd set-target-z   0
 $a_(21) set data_rate_ 0.05
$a_(21) cmd set-filename $opt(datafile)

set node_(22) [$ns_  node 22]
$node_(22) set sinkStatus_ 1
$god_ new_node $node_(22)
$node_(22) set X_  -10
$node_(22) set Y_  340
$node_(22) set Z_   0
$node_(22) set-cx  -10
$node_(22) set-cy  340
$node_(22) set-cz  0
set a_(22) [new Agent/UWSink]
$ns_ attach-agent $node_(22) $a_(22)
$a_(22) attach-vectorbasedforward $opt(width)
 $a_(22) cmd set-range 20
 $a_(22) cmd set-target-x   0
 $a_(22) cmd set-target-y   0
 $a_(22) cmd set-target-z   0
 $a_(22) set data_rate_ 0.05
$a_(22) cmd set-filename $opt(datafile)

set node_(23) [$ns_  node 23]
$node_(23) set sinkStatus_ 1
$god_ new_node $node_(23)
$node_(23) set X_  20
$node_(23) set Y_  340
$node_(23) set Z_   0
$node_(23) set-cx  20
$node_(23) set-cy  340
$node_(23) set-cz  0
set a_(23) [new Agent/UWSink]
$ns_ attach-agent $node_(23) $a_(23)
$a_(23) attach-vectorbasedforward $opt(width)
 $a_(23) cmd set-range 20
 $a_(23) cmd set-target-x   0
 $a_(23) cmd set-target-y   0
 $a_(23) cmd set-target-z   0
 $a_(23) set data_rate_ 0.05
$a_(23) cmd set-filename $opt(datafile)

set node_(24) [$ns_  node 24]
$node_(24) set sinkStatus_ 1
$god_ new_node $node_(24)
$node_(24) set X_  50
$node_(24) set Y_  340
$node_(24) set Z_   0
$node_(24) set-cx  50
$node_(24) set-cy  340
$node_(24) set-cz  0
set a_(24) [new Agent/UWSink]
$ns_ attach-agent $node_(24) $a_(24)
$a_(24) attach-vectorbasedforward $opt(width)
 $a_(24) cmd set-range 20
 $a_(24) cmd set-target-x   0
 $a_(24) cmd set-target-y   0
 $a_(24) cmd set-target-z   0
 $a_(24) set data_rate_ 0.05
$a_(24) cmd set-filename $opt(datafile)

set node_(25) [$ns_  node 25]
$node_(25) set sinkStatus_ 1
$god_ new_node $node_(25)
$node_(25) set X_  80
$node_(25) set Y_  340
$node_(25) set Z_   0
$node_(25) set-cx  80
$node_(25) set-cy  340
$node_(25) set-cz  0
set a_(25) [new Agent/UWSink]
$ns_ attach-agent $node_(25) $a_(25)
$a_(25) attach-vectorbasedforward $opt(width)
 $a_(25) cmd set-range 20
 $a_(25) cmd set-target-x   0
 $a_(25) cmd set-target-y   0
 $a_(25) cmd set-target-z   0
 $a_(25) set data_rate_ 0.05
$a_(25) cmd set-filename $opt(datafile)

set node_(26) [$ns_  node 26]
$node_(26) set sinkStatus_ 1
$god_ new_node $node_(26)
$node_(26) set X_  110
$node_(26) set Y_  340
$node_(26) set Z_   0
$node_(26) set-cx  110
$node_(26) set-cy  340
$node_(26) set-cz  0
set a_(26) [new Agent/UWSink]
$ns_ attach-agent $node_(26) $a_(26)
$a_(26) attach-vectorbasedforward $opt(width)
 $a_(26) cmd set-range 20
 $a_(26) cmd set-target-x   0
 $a_(26) cmd set-target-y   0
 $a_(26) cmd set-target-z   0
 $a_(26) set data_rate_ 0.05
$a_(26) cmd set-filename $opt(datafile)

set node_(27) [$ns_  node 27]
$node_(27) set sinkStatus_ 1
$god_ new_node $node_(27)
$node_(27) set X_  110
$node_(27) set Y_  370
$node_(27) set Z_   0
$node_(27) set-cx  110
$node_(27) set-cy  370
$node_(27) set-cz  0
set a_(27) [new Agent/UWSink]
$ns_ attach-agent $node_(27) $a_(27)
$a_(27) attach-vectorbasedforward $opt(width)
 $a_(27) cmd set-range 20
 $a_(27) cmd set-target-x   0
 $a_(27) cmd set-target-y   0
 $a_(27) cmd set-target-z   0
 $a_(27) set data_rate_ 0.05
$a_(27) cmd set-filename $opt(datafile)

set node_(28) [$ns_  node 28]
$node_(28) set sinkStatus_ 1
$god_ new_node $node_(28)
$node_(28) set X_  80
$node_(28) set Y_  370
$node_(28) set Z_   0
$node_(28) set-cx  80
$node_(28) set-cy  370
$node_(28) set-cz  0
set a_(28) [new Agent/UWSink]
$ns_ attach-agent $node_(28) $a_(28)
$a_(28) attach-vectorbasedforward $opt(width)
 $a_(28) cmd set-range 20
 $a_(28) cmd set-target-x   0
 $a_(28) cmd set-target-y   0
 $a_(28) cmd set-target-z   0
 $a_(28) set data_rate_ 0.05
$a_(28) cmd set-filename $opt(datafile)

set node_(29) [$ns_  node 29]
$node_(29) set sinkStatus_ 1
$god_ new_node $node_(29)
$node_(29) set X_  50
$node_(29) set Y_  370
$node_(29) set Z_   0
$node_(29) set-cx  50
$node_(29) set-cy  370
$node_(29) set-cz  0
set a_(29) [new Agent/UWSink]
$ns_ attach-agent $node_(29) $a_(29)
$a_(29) attach-vectorbasedforward $opt(width)
 $a_(29) cmd set-range 20
 $a_(29) cmd set-target-x   0
 $a_(29) cmd set-target-y   0
 $a_(29) cmd set-target-z   0
 $a_(29) set data_rate_ 0.05
$a_(29) cmd set-filename $opt(datafile)

set node_(30) [$ns_  node 30]
$node_(30) set sinkStatus_ 1
$god_ new_node $node_(30)
$node_(30) set X_  20
$node_(30) set Y_  370
$node_(30) set Z_   0
$node_(30) set-cx  20
$node_(30) set-cy  370
$node_(30) set-cz  0
set a_(30) [new Agent/UWSink]
$ns_ attach-agent $node_(30) $a_(30)
$a_(30) attach-vectorbasedforward $opt(width)
 $a_(30) cmd set-range 20
 $a_(30) cmd set-target-x   0
 $a_(30) cmd set-target-y   0
 $a_(30) cmd set-target-z   0
 $a_(30) set data_rate_ 0.05
$a_(30) cmd set-filename $opt(datafile)

set node_(31) [$ns_  node 31]
$node_(31) set sinkStatus_ 1
$god_ new_node $node_(31)
$node_(31) set X_  -10
$node_(31) set Y_  370
$node_(31) set Z_   0
$node_(31) set-cx  -10
$node_(31) set-cy  370
$node_(31) set-cz  0
set a_(31) [new Agent/UWSink]
$ns_ attach-agent $node_(31) $a_(31)
$a_(31) attach-vectorbasedforward $opt(width)
 $a_(31) cmd set-range 20
 $a_(31) cmd set-target-x   0
 $a_(31) cmd set-target-y   0
 $a_(31) cmd set-target-z   0
 $a_(31) set data_rate_ 0.05
$a_(31) cmd set-filename $opt(datafile)

set node_(32) [$ns_  node 32]
$node_(32) set sinkStatus_ 1
$god_ new_node $node_(32)
$node_(32) set X_  -30
$node_(32) set Y_  370
$node_(32) set Z_   0
$node_(32) set-cx  -30
$node_(32) set-cy  370
$node_(32) set-cz  0
set a_(32) [new Agent/UWSink]
$ns_ attach-agent $node_(32) $a_(32)
$a_(32) attach-vectorbasedforward $opt(width)
 $a_(32) cmd set-range 20
 $a_(32) cmd set-target-x   0
 $a_(32) cmd set-target-y   0
 $a_(32) cmd set-target-z   0
 $a_(32) set data_rate_ 0.05
$a_(32) cmd set-filename $opt(datafile)

set node_(33) [$ns_  node 33]
$node_(33) set sinkStatus_ 1
$god_ new_node $node_(33)
$node_(33) set X_  -50
$node_(33) set Y_  370
$node_(33) set Z_   0
$node_(33) set-cx  -50
$node_(33) set-cy  370
$node_(33) set-cz  0
set a_(33) [new Agent/UWSink]
$ns_ attach-agent $node_(33) $a_(33)
$a_(33) attach-vectorbasedforward $opt(width)
 $a_(33) cmd set-range 20
 $a_(33) cmd set-target-x   0
 $a_(33) cmd set-target-y   0
 $a_(33) cmd set-target-z   0
 $a_(33) set data_rate_ 0.05
$a_(33) cmd set-filename $opt(datafile)

set node_(34) [$ns_  node 34]
$node_(34) set sinkStatus_ 1
$god_ new_node $node_(34)
$node_(34) set X_  -80
$node_(34) set Y_  370
$node_(34) set Z_   0
$node_(34) set-cx  -80
$node_(34) set-cy  370
$node_(34) set-cz  0
set a_(34) [new Agent/UWSink]
$ns_ attach-agent $node_(34) $a_(34)
$a_(34) attach-vectorbasedforward $opt(width)
 $a_(34) cmd set-range 20
 $a_(34) cmd set-target-x   0
 $a_(34) cmd set-target-y   0
 $a_(34) cmd set-target-z   0
 $a_(34) set data_rate_ 0.05
$a_(34) cmd set-filename $opt(datafile)

set node_(35) [$ns_  node 35]
$node_(35) set sinkStatus_ 1
$god_ new_node $node_(35)
$node_(35) set X_  -110
$node_(35) set Y_  370
$node_(35) set Z_   0
$node_(35) set-cx  -110
$node_(35) set-cy  370
$node_(35) set-cz  0
set a_(35) [new Agent/UWSink]
$ns_ attach-agent $node_(35) $a_(35)
$a_(35) attach-vectorbasedforward $opt(width)
 $a_(35) cmd set-range 20
 $a_(35) cmd set-target-x   0
 $a_(35) cmd set-target-y   0
 $a_(35) cmd set-target-z   0
 $a_(35) set data_rate_ 0.05
$a_(35) cmd set-filename $opt(datafile)

set node_(36) [$ns_  node 36]
$node_(36) set sinkStatus_ 1
$god_ new_node $node_(36)
$node_(36) set X_  -110
$node_(36) set Y_  400
$node_(36) set Z_   0
$node_(36) set-cx  -110
$node_(36) set-cy  400
$node_(36) set-cz  0
set a_(36) [new Agent/UWSink]
$ns_ attach-agent $node_(36) $a_(36)
$a_(36) attach-vectorbasedforward $opt(width)
 $a_(36) cmd set-range 20
 $a_(36) cmd set-target-x   0
 $a_(36) cmd set-target-y   0
 $a_(36) cmd set-target-z   0
 $a_(36) set data_rate_ 0.05
$a_(36) cmd set-filename $opt(datafile)

set node_(37) [$ns_  node 37]
$node_(37) set sinkStatus_ 1
$god_ new_node $node_(37)
$node_(37) set X_  -80
$node_(37) set Y_  400
$node_(37) set Z_   0
$node_(37) set-cx  -80
$node_(37) set-cy  400
$node_(37) set-cz  0
set a_(37) [new Agent/UWSink]
$ns_ attach-agent $node_(37) $a_(37)
$a_(37) attach-vectorbasedforward $opt(width)
 $a_(37) cmd set-range 20
 $a_(37) cmd set-target-x   0
 $a_(37) cmd set-target-y   0
 $a_(37) cmd set-target-z   0
 $a_(37) set data_rate_ 0.05
$a_(37) cmd set-filename $opt(datafile)

set node_(38) [$ns_  node 38]
$node_(38) set sinkStatus_ 1
$god_ new_node $node_(38)
$node_(38) set X_  -50
$node_(38) set Y_  400
$node_(38) set Z_   0
$node_(38) set-cx  -50
$node_(38) set-cy  400
$node_(38) set-cz  0
set a_(38) [new Agent/UWSink]
$ns_ attach-agent $node_(38) $a_(38)
$a_(38) attach-vectorbasedforward $opt(width)
 $a_(38) cmd set-range 20
 $a_(38) cmd set-target-x   0
 $a_(38) cmd set-target-y   0
 $a_(38) cmd set-target-z   0
 $a_(38) set data_rate_ 0.05
$a_(38) cmd set-filename $opt(datafile)

set node_(39) [$ns_  node 39]
$node_(39) set sinkStatus_ 1
$god_ new_node $node_(39)
$node_(39) set X_  -30
$node_(39) set Y_  400
$node_(39) set Z_   0
$node_(39) set-cx  -30
$node_(39) set-cy  400
$node_(39) set-cz  0
set a_(39) [new Agent/UWSink]
$ns_ attach-agent $node_(39) $a_(39)
$a_(39) attach-vectorbasedforward $opt(width)
 $a_(39) cmd set-range 20
 $a_(39) cmd set-target-x   0
 $a_(39) cmd set-target-y   0
 $a_(39) cmd set-target-z   0
 $a_(39) set data_rate_ 0.05
$a_(39) cmd set-filename $opt(datafile)

set node_(40) [$ns_  node 40]
$node_(40) set sinkStatus_ 1
$god_ new_node $node_(40)
$node_(40) set X_  -10
$node_(40) set Y_  400
$node_(40) set Z_   0
$node_(40) set-cx  -10
$node_(40) set-cy  400
$node_(40) set-cz  0
set a_(40) [new Agent/UWSink]
$ns_ attach-agent $node_(40) $a_(40)
$a_(40) attach-vectorbasedforward $opt(width)
 $a_(40) cmd set-range 20
 $a_(40) cmd set-target-x   0
 $a_(40) cmd set-target-y   0
 $a_(40) cmd set-target-z   0
 $a_(40) set data_rate_ 0.05
$a_(40) cmd set-filename $opt(datafile)

set node_(41) [$ns_  node 41]
$node_(41) set sinkStatus_ 1
$god_ new_node $node_(41)
$node_(41) set X_  20
$node_(41) set Y_  400
$node_(41) set Z_   0
$node_(41) set-cx  20
$node_(41) set-cy  400
$node_(41) set-cz  0
set a_(41) [new Agent/UWSink]
$ns_ attach-agent $node_(41) $a_(41)
$a_(41) attach-vectorbasedforward $opt(width)
 $a_(41) cmd set-range 20
 $a_(41) cmd set-target-x   0
 $a_(41) cmd set-target-y   0
 $a_(41) cmd set-target-z   0
 $a_(41) set data_rate_ 0.05
$a_(41) cmd set-filename $opt(datafile)

set node_(42) [$ns_  node 42]
$node_(42) set sinkStatus_ 1
$god_ new_node $node_(42)
$node_(42) set X_  50
$node_(42) set Y_  400
$node_(42) set Z_   0
$node_(42) set-cx  50
$node_(42) set-cy  400
$node_(42) set-cz  0
set a_(42) [new Agent/UWSink]
$ns_ attach-agent $node_(42) $a_(42)
$a_(42) attach-vectorbasedforward $opt(width)
 $a_(42) cmd set-range 20
 $a_(42) cmd set-target-x   0
 $a_(42) cmd set-target-y   0
 $a_(42) cmd set-target-z   0
 $a_(42) set data_rate_ 0.05
$a_(42) cmd set-filename $opt(datafile)

set node_(43) [$ns_  node 43]
$node_(43) set sinkStatus_ 1
$god_ new_node $node_(43)
$node_(43) set X_  80
$node_(43) set Y_  400
$node_(43) set Z_   0
$node_(43) set-cx  80
$node_(43) set-cy  400
$node_(43) set-cz  0
set a_(43) [new Agent/UWSink]
$ns_ attach-agent $node_(43) $a_(43)
$a_(43) attach-vectorbasedforward $opt(width)
 $a_(43) cmd set-range 20
 $a_(43) cmd set-target-x   0
 $a_(43) cmd set-target-y   0
 $a_(43) cmd set-target-z   0
 $a_(43) set data_rate_ 0.05
$a_(43) cmd set-filename $opt(datafile)

set node_(44) [$ns_  node 44]
$node_(44) set sinkStatus_ 1
$god_ new_node $node_(44)
$node_(44) set X_  110
$node_(44) set Y_  400
$node_(44) set Z_   0
$node_(44) set-cx  110
$node_(44) set-cy  400
$node_(44) set-cz  0
set a_(44) [new Agent/UWSink]
$ns_ attach-agent $node_(44) $a_(44)
$a_(44) attach-vectorbasedforward $opt(width)
 $a_(44) cmd set-range 20
 $a_(44) cmd set-target-x   0
 $a_(44) cmd set-target-y   0
 $a_(44) cmd set-target-z   0
 $a_(44) set data_rate_ 0.05
$a_(44) cmd set-filename $opt(datafile)

set node_(45) [$ns_  node 45]
$node_(45) set sinkStatus_ 1
$god_ new_node $node_(45)
$node_(45) set X_  110
$node_(45) set Y_  430
$node_(45) set Z_   0
$node_(45) set-cx  110
$node_(45) set-cy  430
$node_(45) set-cz  0
set a_(45) [new Agent/UWSink]
$ns_ attach-agent $node_(45) $a_(45)
$a_(45) attach-vectorbasedforward $opt(width)
 $a_(45) cmd set-range 20
 $a_(45) cmd set-target-x   0
 $a_(45) cmd set-target-y   0
 $a_(45) cmd set-target-z   0
 $a_(45) set data_rate_ 0.05
$a_(45) cmd set-filename $opt(datafile)

set node_(46) [$ns_  node 46]
$node_(46) set sinkStatus_ 1
$god_ new_node $node_(46)
$node_(46) set X_  80
$node_(46) set Y_  430
$node_(46) set Z_   0
$node_(46) set-cx  80
$node_(46) set-cy  430
$node_(46) set-cz  0
set a_(46) [new Agent/UWSink]
$ns_ attach-agent $node_(46) $a_(46)
$a_(46) attach-vectorbasedforward $opt(width)
 $a_(46) cmd set-range 20
 $a_(46) cmd set-target-x   0
 $a_(46) cmd set-target-y   0
 $a_(46) cmd set-target-z   0
 $a_(46) set data_rate_ 0.05
$a_(46) cmd set-filename $opt(datafile)

set node_(47) [$ns_  node 47]
$node_(47) set sinkStatus_ 1
$god_ new_node $node_(47)
$node_(47) set X_  50
$node_(47) set Y_  430
$node_(47) set Z_   0
$node_(47) set-cx  50
$node_(47) set-cy  430
$node_(47) set-cz  0
set a_(47) [new Agent/UWSink]
$ns_ attach-agent $node_(47) $a_(47)
$a_(47) attach-vectorbasedforward $opt(width)
 $a_(47) cmd set-range 20
 $a_(47) cmd set-target-x   0
 $a_(47) cmd set-target-y   0
 $a_(47) cmd set-target-z   0
 $a_(47) set data_rate_ 0.05
$a_(47) cmd set-filename $opt(datafile)

set node_(48) [$ns_  node 48]
$node_(48) set sinkStatus_ 1
$god_ new_node $node_(48)
$node_(48) set X_  20
$node_(48) set Y_  430
$node_(48) set Z_   0
$node_(48) set-cx  20
$node_(48) set-cy  430
$node_(48) set-cz  0
set a_(48) [new Agent/UWSink]
$ns_ attach-agent $node_(48) $a_(48)
$a_(48) attach-vectorbasedforward $opt(width)
 $a_(48) cmd set-range 20
 $a_(48) cmd set-target-x   0
 $a_(48) cmd set-target-y   0
 $a_(48) cmd set-target-z   0
 $a_(48) set data_rate_ 0.05
$a_(48) cmd set-filename $opt(datafile)

set node_(49) [$ns_  node 49]
$node_(49) set sinkStatus_ 1
$god_ new_node $node_(49)
$node_(49) set X_  -10
$node_(49) set Y_  430
$node_(49) set Z_   0
$node_(49) set-cx  -10
$node_(49) set-cy  430
$node_(49) set-cz  0
set a_(49) [new Agent/UWSink]
$ns_ attach-agent $node_(49) $a_(49)
$a_(49) attach-vectorbasedforward $opt(width)
 $a_(49) cmd set-range 20
 $a_(49) cmd set-target-x   0
 $a_(49) cmd set-target-y   0
 $a_(49) cmd set-target-z   0
 $a_(49) set data_rate_ 0.05
$a_(49) cmd set-filename $opt(datafile)

set node_(50) [$ns_  node 50]
$node_(50) set sinkStatus_ 1
$god_ new_node $node_(50)
$node_(50) set X_  -30
$node_(50) set Y_  430
$node_(50) set Z_   0
$node_(50) set-cx  -30
$node_(50) set-cy  430
$node_(50) set-cz  0
set a_(50) [new Agent/UWSink]
$ns_ attach-agent $node_(50) $a_(50)
$a_(50) attach-vectorbasedforward $opt(width)
 $a_(50) cmd set-range 20
 $a_(50) cmd set-target-x   0
 $a_(50) cmd set-target-y   0
 $a_(50) cmd set-target-z   0
 $a_(50) set data_rate_ 0.05
$a_(50) cmd set-filename $opt(datafile)

set node_(51) [$ns_  node 51]
$node_(51) set sinkStatus_ 1
$god_ new_node $node_(51)
$node_(51) set X_  -50
$node_(51) set Y_  430
$node_(51) set Z_   0
$node_(51) set-cx  -50
$node_(51) set-cy  430
$node_(51) set-cz  0
set a_(51) [new Agent/UWSink]
$ns_ attach-agent $node_(51) $a_(51)
$a_(51) attach-vectorbasedforward $opt(width)
 $a_(51) cmd set-range 20
 $a_(51) cmd set-target-x   0
 $a_(51) cmd set-target-y   0
 $a_(51) cmd set-target-z   0
 $a_(51) set data_rate_ 0.05
$a_(51) cmd set-filename $opt(datafile)

set node_(52) [$ns_  node 52]
$node_(52) set sinkStatus_ 1
$god_ new_node $node_(52)
$node_(52) set X_  -80
$node_(52) set Y_  430
$node_(52) set Z_   0
$node_(52) set-cx  -80
$node_(52) set-cy  430
$node_(52) set-cz  0
set a_(52) [new Agent/UWSink]
$ns_ attach-agent $node_(52) $a_(52)
$a_(52) attach-vectorbasedforward $opt(width)
 $a_(52) cmd set-range 20
 $a_(52) cmd set-target-x   0
 $a_(52) cmd set-target-y   0
 $a_(52) cmd set-target-z   0
 $a_(52) set data_rate_ 0.05
$a_(52) cmd set-filename $opt(datafile)

set node_(53) [$ns_  node 53]
$node_(53) set sinkStatus_ 1
$god_ new_node $node_(53)
$node_(53) set X_  -110
$node_(53) set Y_  430
$node_(53) set Z_   0
$node_(53) set-cx  -110
$node_(53) set-cy  430
$node_(53) set-cz  0
set a_(53) [new Agent/UWSink]
$ns_ attach-agent $node_(53) $a_(53)
$a_(53) attach-vectorbasedforward $opt(width)
 $a_(53) cmd set-range 20
 $a_(53) cmd set-target-x   0
 $a_(53) cmd set-target-y   0
 $a_(53) cmd set-target-z   0
 $a_(53) set data_rate_ 0.05
$a_(53) cmd set-filename $opt(datafile)

set node_(54) [$ns_  node 54]
$node_(54) set sinkStatus_ 1
$god_ new_node $node_(54)
$node_(54) set X_  -110
$node_(54) set Y_  460
$node_(54) set Z_   0
$node_(54) set-cx  -110
$node_(54) set-cy  460
$node_(54) set-cz  0
set a_(54) [new Agent/UWSink]
$ns_ attach-agent $node_(54) $a_(54)
$a_(54) attach-vectorbasedforward $opt(width)
 $a_(54) cmd set-range 20
 $a_(54) cmd set-target-x   0
 $a_(54) cmd set-target-y   0
 $a_(54) cmd set-target-z   0
 $a_(54) set data_rate_ 0.05
$a_(54) cmd set-filename $opt(datafile)

set node_(55) [$ns_  node 55]
$node_(55) set sinkStatus_ 1
$god_ new_node $node_(55)
$node_(55) set X_  -80
$node_(55) set Y_  460
$node_(55) set Z_   0
$node_(55) set-cx  -80
$node_(55) set-cy  460
$node_(55) set-cz  0
set a_(55) [new Agent/UWSink]
$ns_ attach-agent $node_(55) $a_(55)
$a_(55) attach-vectorbasedforward $opt(width)
 $a_(55) cmd set-range 20
 $a_(55) cmd set-target-x   0
 $a_(55) cmd set-target-y   0
 $a_(55) cmd set-target-z   0
 $a_(55) set data_rate_ 0.05
$a_(55) cmd set-filename $opt(datafile)

set node_(56) [$ns_  node 56]
$node_(56) set sinkStatus_ 1
$god_ new_node $node_(56)
$node_(56) set X_  -50
$node_(56) set Y_  460
$node_(56) set Z_   0
$node_(56) set-cx  -50
$node_(56) set-cy  460
$node_(56) set-cz  0
set a_(56) [new Agent/UWSink]
$ns_ attach-agent $node_(56) $a_(56)
$a_(56) attach-vectorbasedforward $opt(width)
 $a_(56) cmd set-range 20
 $a_(56) cmd set-target-x   0
 $a_(56) cmd set-target-y   0
 $a_(56) cmd set-target-z   0
 $a_(56) set data_rate_ 0.05
$a_(56) cmd set-filename $opt(datafile)

set node_(57) [$ns_  node 57]
$node_(57) set sinkStatus_ 1
$god_ new_node $node_(57)
$node_(57) set X_  -30
$node_(57) set Y_  460
$node_(57) set Z_   0
$node_(57) set-cx  -30
$node_(57) set-cy  460
$node_(57) set-cz  0
set a_(57) [new Agent/UWSink]
$ns_ attach-agent $node_(57) $a_(57)
$a_(57) attach-vectorbasedforward $opt(width)
 $a_(57) cmd set-range 20
 $a_(57) cmd set-target-x   0
 $a_(57) cmd set-target-y   0
 $a_(57) cmd set-target-z   0
 $a_(57) set data_rate_ 0.05
$a_(57) cmd set-filename $opt(datafile)

set node_(58) [$ns_  node 58]
$node_(58) set sinkStatus_ 1
$god_ new_node $node_(58)
$node_(58) set X_  -10
$node_(58) set Y_  460
$node_(58) set Z_   0
$node_(58) set-cx  -10
$node_(58) set-cy  460
$node_(58) set-cz  0
set a_(58) [new Agent/UWSink]
$ns_ attach-agent $node_(58) $a_(58)
$a_(58) attach-vectorbasedforward $opt(width)
 $a_(58) cmd set-range 20
 $a_(58) cmd set-target-x   0
 $a_(58) cmd set-target-y   0
 $a_(58) cmd set-target-z   0
 $a_(58) set data_rate_ 0.05
$a_(58) cmd set-filename $opt(datafile)

set node_(59) [$ns_  node 59]
$node_(59) set sinkStatus_ 1
$god_ new_node $node_(59)
$node_(59) set X_  20
$node_(59) set Y_  460
$node_(59) set Z_   0
$node_(59) set-cx  20
$node_(59) set-cy  460
$node_(59) set-cz  0
set a_(59) [new Agent/UWSink]
$ns_ attach-agent $node_(59) $a_(59)
$a_(59) attach-vectorbasedforward $opt(width)
 $a_(59) cmd set-range 20
 $a_(59) cmd set-target-x   0
 $a_(59) cmd set-target-y   0
 $a_(59) cmd set-target-z   0
 $a_(59) set data_rate_ 0.05
$a_(59) cmd set-filename $opt(datafile)

set node_(60) [$ns_  node 60]
$node_(60) set sinkStatus_ 1
$god_ new_node $node_(60)
$node_(60) set X_  50
$node_(60) set Y_  460
$node_(60) set Z_   0
$node_(60) set-cx  50
$node_(60) set-cy  460
$node_(60) set-cz  0
set a_(60) [new Agent/UWSink]
$ns_ attach-agent $node_(60) $a_(60)
$a_(60) attach-vectorbasedforward $opt(width)
 $a_(60) cmd set-range 20
 $a_(60) cmd set-target-x   0
 $a_(60) cmd set-target-y   0
 $a_(60) cmd set-target-z   0
 $a_(60) set data_rate_ 0.05
$a_(60) cmd set-filename $opt(datafile)

set node_(61) [$ns_  node 61]
$node_(61) set sinkStatus_ 1
$god_ new_node $node_(61)
$node_(61) set X_  80
$node_(61) set Y_  460
$node_(61) set Z_   0
$node_(61) set-cx  80
$node_(61) set-cy  460
$node_(61) set-cz  0
set a_(61) [new Agent/UWSink]
$ns_ attach-agent $node_(61) $a_(61)
$a_(61) attach-vectorbasedforward $opt(width)
 $a_(61) cmd set-range 20
 $a_(61) cmd set-target-x   0
 $a_(61) cmd set-target-y   0
 $a_(61) cmd set-target-z   0
 $a_(61) set data_rate_ 0.05
$a_(61) cmd set-filename $opt(datafile)

set node_(62) [$ns_  node 62]
$node_(62) set sinkStatus_ 1
$god_ new_node $node_(62)
$node_(62) set X_  110
$node_(62) set Y_  460
$node_(62) set Z_   0
$node_(62) set-cx  110
$node_(62) set-cy  460
$node_(62) set-cz  0
set a_(62) [new Agent/UWSink]
$ns_ attach-agent $node_(62) $a_(62)
$a_(62) attach-vectorbasedforward $opt(width)
 $a_(62) cmd set-range 20
 $a_(62) cmd set-target-x   0
 $a_(62) cmd set-target-y   0
 $a_(62) cmd set-target-z   0
 $a_(62) set data_rate_ 0.05
$a_(62) cmd set-filename $opt(datafile)

set node_(63) [$ns_  node 63]
$node_(63) set sinkStatus_ 1
$god_ new_node $node_(63)
$node_(63) set X_  -30
$node_(63) set Y_  310
$node_(63) set Z_   0
$node_(63) set-cx  -30
$node_(63) set-cy  310
$node_(63) set-cz  0
set a_(63) [new Agent/UWSink]
$ns_ attach-agent $node_(63) $a_(63)
$a_(63) attach-vectorbasedforward $opt(width)
 $a_(63) cmd set-range 20
 $a_(63) cmd set-target-x   0
 $a_(63) cmd set-target-y   0
 $a_(63) cmd set-target-z   0
 $a_(63) set data_rate_ 0.05
$a_(63) cmd set-filename $opt(datafile)

set node_(64) [$ns_  node 64]
$node_(64) set sinkStatus_ 1
$god_ new_node $node_(64)
$node_(64) set X_  20
$node_(64) set Y_  310
$node_(64) set Z_   0
$node_(64) set-cx  20
$node_(64) set-cy  310
$node_(64) set-cz  0
set a_(64) [new Agent/UWSink]
$ns_ attach-agent $node_(64) $a_(64)
$a_(64) attach-vectorbasedforward $opt(width)
 $a_(64) cmd set-range 20
 $a_(64) cmd set-target-x   0
 $a_(64) cmd set-target-y   0
 $a_(64) cmd set-target-z   0
 $a_(64) set data_rate_ 0.05
$a_(64) cmd set-filename $opt(datafile)


$ns_ at 3 "$a_(28) exp-start"
$ns_ at 3 "$a_(33) exp-start"
$ns_ at 3 "$a_(24) exp-start"
$ns_ at 3 "$a_(26) exp-start"

set node_size 10
for {set k 0} { $k<$opt(nn) } { incr k } {
	$ns_ initial_node_pos $node_($k) $node_size
}

puts "+++++++AFTER ANNOUNCE++++++++++++++"

$ns_ at $opt(stop).001 "$a_(0) terminate"
$ns_ at $opt(stop).002 "$a_(1) terminate"
$ns_ at $opt(stop).002 "$a_(2) terminate"
$ns_ at $opt(stop).002 "$a_(3) terminate"
$ns_ at $opt(stop).002 "$a_(4) terminate"
$ns_ at $opt(stop).002 "$a_(5) terminate"
$ns_ at $opt(stop).002 "$a_(6) terminate"
$ns_ at $opt(stop).002 "$a_(7) terminate"
$ns_ at $opt(stop).002 "$a_(8) terminate"
$ns_ at $opt(stop).002 "$a_(9) terminate"
$ns_ at $opt(stop).002 "$a_(10) terminate"
$ns_ at $opt(stop).002 "$a_(11) terminate"
$ns_ at $opt(stop).002 "$a_(12) terminate"
$ns_ at $opt(stop).002 "$a_(13) terminate"
$ns_ at $opt(stop).002 "$a_(14) terminate"
$ns_ at $opt(stop).002 "$a_(15) terminate"
$ns_ at $opt(stop).002 "$a_(16) terminate"
$ns_ at $opt(stop).002 "$a_(17) terminate"
$ns_ at $opt(stop).002 "$a_(18) terminate"
$ns_ at $opt(stop).002 "$a_(19) terminate"
$ns_ at $opt(stop).002 "$a_(20) terminate"
$ns_ at $opt(stop).002 "$a_(21) terminate"
$ns_ at $opt(stop).002 "$a_(22) terminate"
$ns_ at $opt(stop).002 "$a_(23) terminate"
$ns_ at $opt(stop).002 "$a_(24) terminate"
$ns_ at $opt(stop).002 "$a_(25) terminate"
$ns_ at $opt(stop).002 "$a_(26) terminate"
$ns_ at $opt(stop).002 "$a_(27) terminate"
$ns_ at $opt(stop).002 "$a_(28) terminate"
$ns_ at $opt(stop).002 "$a_(29) terminate"
$ns_ at $opt(stop).002 "$a_(30) terminate"
$ns_ at $opt(stop).002 "$a_(31) terminate"
$ns_ at $opt(stop).002 "$a_(32) terminate"
$ns_ at $opt(stop).002 "$a_(33) terminate"
$ns_ at $opt(stop).002 "$a_(34) terminate"
$ns_ at $opt(stop).002 "$a_(35) terminate"
$ns_ at $opt(stop).002 "$a_(36) terminate"
$ns_ at $opt(stop).002 "$a_(37) terminate"
$ns_ at $opt(stop).002 "$a_(38) terminate"
$ns_ at $opt(stop).002 "$a_(39) terminate"
$ns_ at $opt(stop).002 "$a_(40) terminate"
$ns_ at $opt(stop).002 "$a_(41) terminate"
$ns_ at $opt(stop).002 "$a_(42) terminate"
$ns_ at $opt(stop).002 "$a_(43) terminate"
$ns_ at $opt(stop).002 "$a_(44) terminate"
$ns_ at $opt(stop).002 "$a_(45) terminate"
$ns_ at $opt(stop).002 "$a_(46) terminate"
$ns_ at $opt(stop).002 "$a_(47) terminate"
$ns_ at $opt(stop).002 "$a_(48) terminate"
$ns_ at $opt(stop).002 "$a_(49) terminate"
$ns_ at $opt(stop).002 "$a_(50) terminate"
$ns_ at $opt(stop).002 "$a_(51) terminate"
$ns_ at $opt(stop).002 "$a_(52) terminate"
$ns_ at $opt(stop).002 "$a_(53) terminate"
$ns_ at $opt(stop).002 "$a_(54) terminate"
$ns_ at $opt(stop).002 "$a_(55) terminate"
$ns_ at $opt(stop).002 "$a_(56) terminate"
$ns_ at $opt(stop).002 "$a_(57) terminate"
$ns_ at $opt(stop).002 "$a_(58) terminate"
$ns_ at $opt(stop).002 "$a_(59) terminate"
$ns_ at $opt(stop).002 "$a_(60) terminate"
$ns_ at $opt(stop).002 "$a_(61) terminate"
$ns_ at $opt(stop).002 "$a_(62) terminate"
$ns_ at $opt(stop).002 "$a_(63) terminate"
$ns_ at $opt(stop).002 "$a_(64) terminate"


$ns_ at $opt(stop).003  "$god_ compute_energy"
$ns_ at $opt(stop).004  "$ns_ nam-end-wireless $opt(stop)"
$ns_ at $opt(stop).005 "puts \"NS EXISTING...\"; $ns_ halt"

 puts $tracefd "vectorbased"
 puts $tracefd "M 0.0 nn $opt(nn) x $opt(x) y $opt(y) z $opt(z)"
 puts $tracefd "M 0.0 prop $opt(prop) ant $opt(ant)"
 puts "starting Simulation..."
 $ns_ run

