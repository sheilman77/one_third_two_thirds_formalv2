import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,11,35],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000000,[],[[47700771178600000,7,4,5],[4630861241660000000,1,6],[26191006482460000000,1,7],[2172736109728000000000,5,5,7],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5]]⟩
def wire : List Int := ((([8,2,-27161530883896,34,0,0,0,3157186772411,0,0,1,1,0,3144686772411,0,1,0,12500000000,2,1,1,6503025549784,0,1,0,-3345838777373,3,2,1,6490525549784,0,2,2,25000000000,1,-6691677554746,5,2,1,3132186772411,0,1,1,25000000000,7,3,1,6478025549784] ++ [0,2,5,-10037516332119,3,37500000000,9,2,1,3132186772411,0,1,1,25000000000,11,3,1,6478025549784,0,2,9,-10037516332119,3,37500000000,13,3,1,3119686772411,0,2,9,37500000000,5,37500000000,15,4,1,6465525549784,0,3,13,-13383355109492,11,50000000000,7,50000000000,23,4]) ++ ([1,509845764280,0,1,7,23872719142016,31,5,1,497345764280,0,2,23,62500000000,15,29840898927520,34,2,1,6915130448188,0,1,2,-824209796808,35,3,1,6902630448188,0,2,34,37500000000,3,-1236314695212,39,4,1,6890130448188,0,2,35,50000000000,7,-1648419593616,43,4,1,6890130448188] ++ [0,2,35,50000000000,11,-1648419593616,47,5,1,6877630448188,0,3,43,62500000000,39,62500000000,15,-2060524492020,55,5,1,921950662684,0,2,39,29840898927520,23,-2060524492020,63,6,1,909450662684,0,3,55,75000000000,47,35809078713024,31,-2472629390424,75,4,1,6014939425618,0,1,11,1852344496664])) ++ (([79,5,1,6002439425618,0,2,75,62500000000,15,2315430620830,95,6,1,34259640114,0,2,79,35809078713024,31,2778516744996,107,5,1,6427044324022,0,2,75,-2060524492020,43,2315430620830,111,6,1,6414544324022,0,3,107,75000000000,79,-2472629390424,47,2778516744996,127,7,1,446364538518,0,3] ++ [111,41777258498528,95,-2884734288828,63,3241602869162,163,4,1,6456265909670,0,1,35,1785458154072,167,5,1,6443765909670,0,2,163,62500000000,39,2231822692590,171,5,1,6443765909670,0,2,163,62500000000,43,2231822692590,175,6,1,6431265909670,0,3,171,75000000000,167,75000000000,47,2678187231108,183,6]) ++ ([1,475586124166,0,2,167,35809078713024,55,2678187231108,191,7,1,463086124166,0,3,183,87500000000,175,41777258498528,63,3124551769626,235,6,1,5980679785504,0,2,171,2778516744996,107,2678187231108,239,7,1,5968179785504,0,3,235,87500000000,175,3241602869162,111,3124551769626,255,8,1,0,0,3] ++ [239,47745438284032,191,3704688993328,127,3570916308144])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,163,167,171,175,183,191,235,239,255],34,255,-27161530883896,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3157186772411,0,17399901574209,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,163,167,171,175,183,191,235,239,255]⟩] (HAppend.hAppend [⟨1,3144686772411,0,17387401574209,[(0, 12500000000)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,163,167,171,175,183,191,235,239,255]⟩] [⟨2,6503025549784,0,27462417906328,[(0, -3345838777373)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,163,167,171,175,183,191,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6490525549784,0,27437417906328,[(2, 25000000000),(1, -6691677554746)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,163,167,171,175,183,191,235,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3132186772411,0,17362401574209,[(1, 25000000000)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6478025549784,0,27399917906328,[(5, -10037516332119),(3, 37500000000)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,3132186772411,0,19959742582340,[(1, 25000000000)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6478025549784,0,33355597691832,[(9, -10037516332119),(3, 37500000000)],[11,15,31,43,47,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3119686772411,0,19922242582340,[(9, 37500000000),(5, 37500000000)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6465525549784,0,33305597691832,[(13, -13383355109492),(11, 50000000000),(7, 50000000000)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,509845764280,0,3527198764312,[(7, 23872719142016)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,497345764280,0,3464698764312,[(23, 62500000000),(15, 29840898927520)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨12,6915130448188,0,36398775151956,[(2, -824209796808)],[34,35,39,43,47,55,63,107,111,127,163,167,171,175,183,191,235,239,255]⟩] [⟨13,6902630448188,0,36361275151956,[(34, 37500000000),(3, -1236314695212)],[35,39,43,47,55,63,107,111,127,163,167,171,175,183,191,235,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,6890130448188,0,36311275151956,[(35, 50000000000),(7, -1648419593616)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6890130448188,0,42684097890330,[(35, 50000000000),(11, -1648419593616)],[43,47,63,107,111,127,171,175,191,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6877630448188,0,42621597890330,[(43, 62500000000),(39, 62500000000),(15, -2060524492020)],[47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,921950662684,0,6470376224436,[(39, 29840898927520),(23, -2060524492020)],[55,63,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,909450662684,0,6812519177306,[(55, 75000000000),(47, 35809078713024),(31, -2472629390424)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨19,6014939425618,0,36557760732340,[(11, 1852344496664)],[75,79,95,107,111,127,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,6002439425618,0,36495260732340,[(75, 62500000000),(15, 2315430620830)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,34259640114,0,686182019316,[(79, 35809078713024),(31, 2778516744996)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨22,6427044324022,0,45423174806672,[(75, -2060524492020),(43, 2315430620830)],[107,111,127,235,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,6414544324022,0,45348174806672,[(107, 75000000000),(79, -2472629390424),(47, 2778516744996)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,446364538518,0,3570916308144,[(111, 41777258498528),(95, -2884734288828),(63, 3241602869162)],[127,255]⟩]) (HAppend.hAppend (List.replicate 35 (default : Site)) [⟨25,6456265909670,0,39663767706352,[(35, 1785458154072)],[163,167,171,175,183,191,235,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,6443765909670,0,39601267706352,[(163, 62500000000),(39, 2231822692590)],[167,175,183,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,6443765909670,0,45556947491856,[(163, 62500000000),(43, 2231822692590)],[171,175,191,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,6431265909670,0,45481947491856,[(171, 75000000000),(167, 75000000000),(47, 2678187231108)],[175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,475586124166,0,3792188993328,[(167, 35809078713024),(55, 2678187231108)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,463086124166,0,3704688993328,[(183, 87500000000),(175, 41777258498528),(63, 3124551769626)],[191,255]⟩]) (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨31,5980679785504,0,47832938284032,[(171, 2778516744996),(107, 2678187231108)],[235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨32,5968179785504,0,47745438284032,[(235, 87500000000),(175, 3241602869162),(111, 3124551769626)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨33,0,0,0,[(239, 47745438284032),(191, 3704688993328),(127, 3570916308144)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,163,167,171,175,183,191,235,239]⟩
def initial : Sparse.Cells := [(33, 294, 3058583381430312),(32, 96, -2828578766314620),(31, 18, -526775564213106),(30, 96, 342355182616068),(29, 18, 1713427275342),(28, 38, -1219768110774684),(27, 9, -283449647375842),(26, 9, -283449647375842),(25, 3, -92733412486196),(24, 102, 241361283071616),(23, 40, -1331773071140026),(22, 9, -292436252622200),(21, 22, -10472918528048),(20, 11, -360600669477922),(19, 3, -95852591825934),(18, 40, -153683027613694),(17, 9, -61222318846004),(16, 20, -707782560645160),(15, 6, -204294671045186),(14, 6, -204294671045186),(13, 3, -98089786948412),(12, 1, -31331579458077),(11, 11, -74335799088346),(10, 3, -29791467889878),(9, 8, -283459022618628),(8, 2, -54173061767792),(7, 3, -101409625315926),(6, 1, -27124030883896),(5, 3, -101409625315926),(4, 1, -27124030883896),(3, 2, -64323078099911),(2, 1, -30507369661269),(1, 1, -27149030883896),(0, 1, -27161530883896)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,9,[]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,0,[]⟩,⟨23,15,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨235,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03676

namespace NOTTKernel.R03676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03676

namespace NOTTKernel.R03676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03676

namespace NOTTKernel.R03676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03676

namespace NOTTKernel.R03676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03676

namespace NOTTKernel.R03676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03676

namespace NOTTKernel.R03676
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,11,35],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03676
