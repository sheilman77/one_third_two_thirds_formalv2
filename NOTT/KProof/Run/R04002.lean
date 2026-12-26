import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,15,13],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001692609200,[],[[509469238078500000,0,2,3],[178740809370300000,0,4,5],[160313498829900000,0,5,6],[49517230805200000,0,7,8],[3343025718670000,7,6,7],[4015933025980000000,1,8],[2838844223840000,7,7,8],[1880676890000000,1,0],[1880676890000000,1,1],[1880676890000000,1,2],[1880676890000000,1,3],[1880676890000000,1,4],[1880676890000000,1,5],[1880676890000000,1,6],[1880676890000000,1,7]]⟩
def wire : List Int := ((([9,2,-6960136314172,40,0,0,0,403097844108,0,0,1,1,0,402909776419,0,1,0,188067689,2,1,1,402909776419,0,1,0,188067689,3,2,1,402721708730,0,2,2,376135378,1,376135378,5,2,1,402721708730,0,1,1,376135378,7,3,1,402533641041] ++ [0,2,5,564203067,3,564203067,9,2,1,402721708730,0,1,1,5095068516163,11,3,1,402533641041,0,2,9,564203067,3,5095256583852,13,3,1,473093114225,0,2,9,-211114216485,5,-211114216485,15,4,1,555995950774,0,3,13,-331611346196,11,-613849238932,7,-613849238932,23,4]) ++ ([1,402345573352,0,1,7,752270756,31,5,1,555807883085,0,2,23,-767311548665,15,940338445,34,2,1,402721708730,0,1,2,1787784229081,35,3,1,402533641041,0,2,34,564203067,3,1787972296770,39,4,1,402345573352,0,2,35,752270756,7,1788160364459,43,4,1,402345573352] ++ [0,2,35,5095444651541,11,1788160364459,47,5,1,555807883085,0,3,43,-767311548665,39,-767311548665,15,1788348432148,55,5,1,402157505663,0,2,39,940338445,23,940338445,63,6,1,555619815396,0,3,55,-920773858398,47,1128406134,31,1128406134,95,6,1,138226339292,0,1,31,4108624251057])) ++ (([127,7,1,138038271603,0,2,95,1316473823,63,2923070806551,143,5,1,535666559385,0,1,15,101646956945,159,6,1,535478491696,0,2,143,1128406134,31,121976348334,175,6,1,535478491696,0,2,143,1788536499837,47,121976348334,191,7,1,535290424007,0,3,175,1316473823,159,1316473823] ++ [63,142305739723,223,7,1,117896947903,0,2,159,4526205794850,95,142305739723,255,8,1,117708880214,0,3,223,1504541512,191,3340652350344,127,162635131112,269,4,1,355384234011,0,1,13,966007828908,271,5,1,438287070560,0,2,269,-414514182745,15,1083716709122,287,6,1,438099002871,0,2]) ++ ([271,1128406134,31,1201425589336,303,6,1,438099002871,0,2,271,1788536499837,47,1201425589336,319,7,1,437910935182,0,3,303,1316473823,287,1316473823,63,1319134469550,351,7,1,20517459078,0,2,287,4526205794850,95,1319134469550,383,8,1,20329391389,0,3,351,1504541512,319,3340652350344,127,1436843349764] ++ ([399,6,1,417957679171,0,2,271,121976348334,143,706253281284,415,7,1,417769611482,0,3,399,1316473823,287,142305739723,159,823962161498,431,7,1,417769611482,0,3,399,1788724567526,303,142305739723,175,823962161498,447,8,1,417581543793,0,4,431,1504541512,415,1504541512,319,162635131112,191,941671041712] ++ [479,8,1,188067689,0,3,415,4943787338643,351,162635131112,223,941671041712,511,9,1,0,0,4,479,1692609201,447,3758233894137,383,182964522501,255,1059379921926]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,269,271,287,303,319,351,383,399,415,431,447,479,511],40,511,-6960136314172,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,403097844108,0,3227133016526,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,269,271,287,303,319,351,383,399,415,431,447,479,511]⟩] [⟨1,402909776419,0,3226944948837,[(0, 188067689)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,269,271,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend [⟨2,402909776419,0,3226944948837,[(0, 188067689)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] [⟨3,402721708730,0,3226568813459,[(2, 376135378),(1, 376135378)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,402721708730,0,3226568813459,[(1, 376135378)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,269,271,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,402533641041,0,3226004610392,[(5, 564203067),(3, 564203067)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,402721708730,0,3533869568303,[(1, 5095068516163)],[9,11,13,15,31,43,47,63,95,127,143,159,175,191,223,255,269,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,402533641041,0,3533305365236,[(9, 564203067),(3, 5095256583852)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,473093114225,0,3815543257972,[(9, -211114216485),(5, -211114216485)],[13,15,31,47,63,95,127,143,159,175,191,223,255,269,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,555995950774,0,4147154604168,[(13, -331611346196),(11, -613849238932),(7, -613849238932)],[15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,402345573352,0,3225252339636,[(7, 752270756)],[23,31,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,555807883085,0,4146214265723,[(23, -767311548665),(15, 940338445)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,402721708730,0,3226568813459,[(2, 1787784229081)],[34,35,39,43,47,55,63,127,175,191,255,303,319,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,402533641041,0,3226004610392,[(34, 564203067),(3, 1787972296770)],[35,39,43,47,55,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,402345573352,0,3225252339636,[(35, 752270756),(7, 1788160364459)],[39,47,55,63,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,402345573352,0,3378902717058,[(35, 5095444651541),(11, 1788160364459)],[43,47,63,127,175,191,255,303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,555807883085,0,4146214265723,[(43, -767311548665),(39, -767311548665),(15, 1788348432148)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,402157505663,0,3224312001191,[(39, 940338445),(23, 940338445)],[55,63,127,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,555619815396,0,4145085859589,[(55, -920773858398),(47, 1128406134),(31, 1128406134)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,138226339292,0,1085669390636,[(31, 4108624251057)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,138038271603,0,1222015053038,[(95, 1316473823),(63, 2923070806551)],[127,255,383,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,535666559385,0,4402477152227,[(15, 101646956945)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,535478491696,0,4401348746093,[(143, 1128406134),(31, 121976348334)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,535478491696,0,4401348746093,[(143, 1788536499837),(47, 121976348334)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨24,535290424007,0,4400032272270,[(175, 1316473823),(159, 1316473823),(63, 142305739723)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,117896947903,0,943363650913,[(159, 4526205794850),(95, 142305739723)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨26,117708880214,0,1059379921926,[(223, 1504541512),(191, 3340652350344),(127, 162635131112)],[255,511]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨27,355384234011,0,3111547570057,[(13, 966007828908)],[269,271,287,303,319,351,383,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨28,438287070560,0,3526061752802,[(269, -414514182745),(15, 1083716709122)],[271,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨29,438099002871,0,3524933346668,[(271, 1128406134),(31, 1201425589336)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,438099002871,0,3524933346668,[(271, 1788536499837),(47, 1201425589336)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨31,437910935182,0,3523616872845,[(303, 1316473823),(287, 1316473823),(63, 1319134469550)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,20517459078,0,164327740313,[(287, 4526205794850),(95, 1319134469550)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,20329391389,0,182964522501,[(351, 1504541512),(319, 3340652350344),(127, 1436843349764)],[383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨34,417957679171,0,3761054909472,[(271, 121976348334),(143, 706253281284)],[399,415,431,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨35,417769611482,0,3759738435649,[(399, 1316473823),(287, 142305739723),(159, 823962161498)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨36,417769611482,0,3759738435649,[(399, 1788724567526),(303, 142305739723),(175, 823962161498)],[431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨37,417581543793,0,3758233894137,[(431, 1504541512),(415, 1504541512),(319, 162635131112),(191, 941671041712)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨38,188067689,0,1692609201,[(415, 4943787338643),(351, 162635131112),(223, 941671041712)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨39,0,0,0,[(479, 1692609201),(447, 3758233894137),(383, 182964522501),(255, 1059379921926)],[511]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,269,271,287,303,319,351,383,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(39, 774, 252181809677162),(38, 120, 46647533284821),(37, 312, -977139176482023),(36, 76, -165396673861466),(35, 58, -243922816755287),(34, 18, -71916931332425),(33, 174, -2213529402543),(32, 32, 1981410034152),(31, 91, -290600035272972),(30, 30, -64068987301541),(29, 21, -89542110027842),(28, 10, -39536928015345),(27, 2, -7314664616579),(26, 168, -197696759596699),(25, 30, -31605181082282),(24, 87, -374146436715042),(23, 28, -88947910156602),(22, 19, -101131173526479),(21, 8, -39249793050692),(20, 51, -90921424211375),(19, 11, -18037280794906),(18, 40, -189821456890562),(17, 9, -51891389127315),(16, 20, -66445936071286),(15, 6, -456930976764),(14, 6, -31025085261474),(13, 3, -15514799443005),(12, 1, -5172164017402),(11, 11, -63232147556533),(10, 3, -20874766911846),(9, 8, -40062968706252),(8, 2, -9246680274395),(7, 3, -5592946581759),(6, 1, -1864879730320),(5, 3, -20877023724114),(4, 1, -6959572111105),(3, 2, -13919144222210),(2, 1, -6959948246483),(1, 1, -6959948246483),(0, 1, -6960136314172)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,91,[]⟩]
def batchB001 : List Choice := [⟨3,50,[]⟩]
def batchB002 : List Choice := [⟨5,69,[]⟩]
def batchB003 : List Choice := [⟨7,41,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,8,[]⟩,⟨15,6,[]⟩,⟨23,25,[]⟩]
def batchB009 : List Choice := [⟨31,7,[]⟩,⟨34,17,[]⟩,⟨35,12,[]⟩,⟨39,7,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,2,[]⟩,⟨143,2,[]⟩,⟨159,2,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨269,3,[]⟩,⟨271,2,[]⟩,⟨287,2,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨399,0,[]⟩,⟨415,1,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB009)))⟩
end NOTTKernel.R04002

namespace NOTTKernel.R04002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04002

namespace NOTTKernel.R04002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04002

namespace NOTTKernel.R04002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04002

namespace NOTTKernel.R04002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04002

namespace NOTTKernel.R04002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04002

namespace NOTTKernel.R04002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04002

namespace NOTTKernel.R04002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04002

namespace NOTTKernel.R04002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04002

namespace NOTTKernel.R04002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB009)))
end NOTTKernel.R04002

namespace NOTTKernel.R04002
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,15,13],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04002
