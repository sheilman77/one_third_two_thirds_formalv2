import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,1,7,19],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027752113977,[],[[72282124416100000,4,1,2],[25032638126160000,7,2,3],[33761705850050000,7,3,4],[255383609240000000,1,5],[18605510693710000000,1,6],[1519584103345000000000,5,4,6],[39645877110000000,1,0],[39645877110000000,1,1],[39645877110000000,1,2],[39645877110000000,1,3],[39645877110000000,1,4]]⟩
def wire : List Int := (([7,3,-13588758547049,28,0,0,0,1958533755422,0,0,1,1,1,4988108077160,0,1,0,-3029574321738,2,1,1,1179126536976,0,1,0,779407218446,3,2,1,4208700858714,0,2,2,-6059148643476,1,1558814436892,5,2,1,2528893313794,0,1,1,4918429526732,7,3,1,1749486095348] ++ ([0,2,5,2338221655338,3,7377644290098,9,2,1,3272089518158,0,1,1,3432037118004,11,3,1,2492682299712,0,2,9,2338221655338,3,5148055677006,13,3,1,812874754792,0,2,9,7377644290098,5,5148055677006,15,4,1,33467536346,0,3,13,3117628873784,11,9836859053464,7,6864074236008,17,2] ++ [1,5321145867764,0,1,1,-666075581208,19,3,1,4541738649318,0,2,17,2338221655338,3,-999113371812,21,3,1,2861931104398,0,2,17,7377644290098,5,-999113371812,23,4,1,2082523885952,0,3,21,3117628873784,19,9836859053464,7,-1332151162416,25,3,1,3605127308762,0,2,17,5148055677006,9,-999113371812])) ++ ([27,4,1,2825720090316,0,3,25,3117628873784,19,6864074236008,11,-1332151162416,29,4,1,1145912545396,0,3,25,9836859053464,21,6864074236008,13,-1332151162416,31,5,1,366505326950,0,4,29,3897036092230,27,12296073816830,23,8580092795010,15,-1665188953020,39,4,1,1723947734424,0,1,7,102153443696,47,5] ++ ([1,7929175422,0,2,39,8580092795010,15,127691804620,55,5,1,2056985525028,0,2,39,-1665188953020,23,127691804620,63,6,1,340966966026,0,3,55,10296111354012,47,-1998226743624,31,153230165544,83,4,1,4200771683292,0,1,19,1363867864104,87,5,1,1741556919926,0,2,83,12296073816830,23,1704834830130] ++ [91,5,1,2484753124290,0,2,83,8580092795010,27,1704834830130,95,6,1,25538360924,0,3,91,14755288580196,87,10296111354012,31,2045801796156,119,6,1,1716018559002,0,2,87,153230165544,55,2045801796156,127,7,1,0,0,3,119,12012129913014,95,178768526468,63,2386768762182])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,83,87,91,95,119,127],28,127,-13588758547049,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1958533755422,0,9478210924254,[],[0,1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend [⟨1,4988108077160,0,13700347900700,[(0, -3029574321738)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,83,87,91,95,119,127]⟩] [⟨2,1179126536976,0,8698803705808,[(0, 779407218446)],[2,3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩])) (HAppend.hAppend [⟨3,4208700858714,0,14757952349284,[(2, -6059148643476),(1, 1558814436892)],[3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2528893313794,0,8781918373968,[(1, 4918429526732)],[5,7,13,15,21,23,29,31,39,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1749486095348,0,7380308059186,[(5, 2338221655338),(3, 7377644290098)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3272089518158,0,11011506987060,[(1, 3432037118004)],[9,11,13,15,25,27,29,31,47,63,91,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2492682299712,0,10353092876642,[(9, 2338221655338),(3, 5148055677006)],[11,15,27,31,47,63,91,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,812874754792,0,3633862696962,[(9, 7377644290098),(5, 5148055677006)],[13,15,29,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,33467536346,0,516233823178,[(13, 3117628873784),(11, 9836859053464),(7, 6864074236008)],[15,31,47,63,95,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,5321145867764,0,20363324940960,[(1, -666075581208)],[17,19,21,23,25,27,29,31,55,63,83,87,91,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,4541738649318,0,20641522171098,[(17, 2338221655338),(3, -999113371812)],[19,23,27,31,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,2861931104398,0,12985680650862,[(17, 7377644290098),(5, -999113371812)],[21,23,29,31,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,2082523885952,0,10804663117634,[(21, 3117628873784),(19, 9836859053464),(7, -1332151162416)],[23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,3605127308762,0,15958465468318,[(17, 5148055677006),(9, -999113371812)],[25,27,29,31,63,91,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,2825720090316,0,14520644139454,[(25, 3117628873784),(19, 6864074236008),(11, -1332151162416)],[27,31,63,91,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨16,1145912545396,0,6121606414854,[(25, 9836859053464),(21, 6864074236008),(13, -1332151162416)],[29,31,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,366505326950,0,2224570322624,[(29, 3897036092230),(27, 12296073816830),(23, 8580092795010),(15, -1665188953020)],[31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,1723947734424,0,8968634813568,[(7, 102153443696)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,7929175422,0,388542018558,[(39, 8580092795010),(15, 127691804620)],[47,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,2056985525028,0,12682880116194,[(39, -1665188953020),(23, 127691804620)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,340966966026,0,2386768762182,[(55, 10296111354012),(47, -1998226743624),(31, 153230165544)],[63,127]⟩] (HAppend.hAppend (List.replicate 19 (default : Site)) [⟨22,4200771683292,0,22770953697310,[(19, 1363867864104)],[83,87,91,95,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,1741556919926,0,10474879880480,[(83, 12296073816830),(23, 1704834830130)],[87,95,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2484753124290,0,14934057106664,[(83, 8580092795010),(27, 1704834830130)],[91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,25538360924,0,178768526468,[(91, 14755288580196),(87, 10296111354012),(31, 2045801796156)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,1716018559002,0,12012129913014,[(87, 153230165544),(55, 2045801796156)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(119, 12012129913014),(95, 178768526468),(63, 2386768762182)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,83,87,91,95,119]⟩
def initial : Sparse.Cells := [(27, 126, 336717120504700),(26, 22, -144793046092824),(25, 52, 142553597754592),(24, 11, -96245019338775),(23, 11, -66517171164215),(22, 3, -46780828349943),(21, 52, -58718228253176),(20, 11, -102465226507309),(19, 11, -20502972523069),(18, 3, -28227951179407),(17, 30, -31623664903386),(16, 6, -30550477640970),(15, 8, -88843148014902),(14, 2, -26321761895584),(13, 8, -70263242905802),(12, 2, -22605780873764),(11, 3, -50872431942255),(10, 1, -17284408449995),(9, 8, -19036834165652),(8, 2, -12360499125734),(7, 3, -34479981145407),(6, 1, -13186295750783),(5, 3, -28534411510495),(4, 1, -11699903342055),(3, 2, -33928018403974),(2, 1, -12809351328603),(1, 1, -16618332868787),(0, 1, -13588758547049)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,13,[]⟩,⟨7,6,[]⟩,⟨9,10,[]⟩,⟨11,5,[]⟩,⟨13,10,[]⟩,⟨15,5,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00402

namespace NOTTKernel.R00402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00402

namespace NOTTKernel.R00402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00402

namespace NOTTKernel.R00402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00402

namespace NOTTKernel.R00402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00402

namespace NOTTKernel.R00402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00402

namespace NOTTKernel.R00402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,1,7,19],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00402
