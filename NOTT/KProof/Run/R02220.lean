import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,3,35],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051993565842,[],[[10656104670930000,7,2,3],[162399094931000000,4,3,4],[36551992917990000,7,4,5],[20476847740500000000,1,6],[1614942170012000000000,5,5,6],[74276522630000000,1,0],[74276522630000000,1,1],[74276522630000000,1,2],[74276522630000000,1,3],[74276522630000000,1,4],[74276522630000000,1,5]]⟩
def wire : List Int := (([7,2,-15130927209738,30,0,0,0,2092250687625,0,0,1,1,0,2467907058068,0,1,0,-375656370443,2,1,1,2084823035362,0,1,0,7427652263,3,2,1,5102147900904,0,2,2,-6034649731084,1,-5268481685672,5,2,1,1130011457117,0,1,1,2675791201902,7,3,1,3764252299953] ++ ([0,2,5,-7902722528508,3,4013686802853,9,2,1,1783872382479,0,1,1,1368069351178,11,3,1,4418113225315,0,2,9,-7902722528508,3,2052104026767,13,3,1,445976781528,0,2,9,4013686802853,5,2052104026767,15,4,1,3080217624364,0,3,13,-10536963371344,11,5351582403804,7,2736138702356,19,3] ++ [1,2036785581066,0,1,3,9196086959514,23,4,1,698889980115,0,2,19,5351582403804,7,12261449279352,27,4,1,1352750905477,0,2,19,2736138702356,11,12261449279352,31,5,1,14855304526,0,3,27,6689478004755,23,3420173377945,15,15326811599190,35,3,1,5520035200416,0,1,3,-1253661898536,39,4])) ++ (([1,4182139599465,0,2,35,5351582403804,7,-1671549198048,43,4,1,4836000524827,0,2,35,2736138702356,11,-1671549198048,47,5,1,3498104923876,0,3,43,6689478004755,39,3420173377945,15,-2089436497560,51,4,1,2454672880578,0,2,35,12261449279352,19,-1671549198048,55,5,1,1116777279627,0,3,51,6689478004755] ++ [39,15326811599190,23,-2089436497560,59,5,1,1770638204989,0,3,51,3420173377945,43,15326811599190,27,-2089436497560,63,6,1,432742604038,0,4,59,8027373605706,55,4104208053534,47,18392173919028,31,-2507323797072,99,4,1,5087292596378,0,1,35,1730970416152,103,5,1,3749396995427,0,2,99,6689478004755,39,2163713020190]) ++ ([107,5,1,4403257920789,0,2,99,3420173377945,43,2163713020190,111,6,1,3065362319838,0,3,107,8027373605706,103,4104208053534,47,2596455624228,115,5,1,2021930276540,0,2,99,15326811599190,51,2163713020190,119,6,1,684034675589,0,3,115,8027373605706,103,18392173919028,55,2596455624228,123,6,1,1337895600951] ++ [0,3,115,4104208053534,107,18392173919028,59,2596455624228,127,7,1,0,0,4,123,9365269206657,119,4788242729123,111,21457536238866,63,3029198228266])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127],30,127,-15130927209738,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2092250687625,0,9663961517266,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (HAppend.hAppend [⟨1,2467907058068,0,10039617887709,[(0, -375656370443)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] [⟨2,2084823035362,0,12455067441373,[(0, 7427652263)],[2,3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5102147900904,0,18489717172457,[(2, -6034649731084),(1, -5268481685672)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1130011457117,0,7363826685807,[(1, 2675791201902)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3764252299953,0,16203497088491,[(5, -7902722528508),(3, 4013686802853)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1783872382479,0,9325409461893,[(1, 1368069351178)],[9,11,13,15,27,31,43,47,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4418113225315,0,19472801715301,[(9, -7902722528508),(3, 2052104026767)],[11,15,27,31,43,47,59,63,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,445976781528,0,5311722659040,[(9, 4013686802853),(5, 2052104026767)],[13,15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3080217624364,0,15848686030384,[(13, -10536963371344),(11, 5351582403804),(7, 2736138702356)],[15,31,47,63,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2036785581066,0,9293630212943,[(3, 9196086959514)],[19,23,27,31,51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,698889980115,0,3942047809139,[(19, 5351582403804),(7, 12261449279352)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1352750905477,0,7211352435949,[(19, 2736138702356),(11, 12261449279352)],[27,31,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,14855304526,0,521874431194,[(27, 6689478004755),(23, 3420173377945),(15, 15326811599190)],[31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,5520035200416,0,26084333565907,[(3, -1253661898536)],[35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4182139599465,0,22460217880990,[(35, 5351582403804),(7, -1671549198048)],[39,47,55,63,103,111,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,4836000524827,0,26383383433162,[(35, 2736138702356),(11, -1671549198048)],[43,47,59,63,107,111,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3498104923876,0,21421372147294,[(43, 6689478004755),(39, 3420173377945),(15, -2089436497560)],[47,63,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,2454672880578,0,13822884286555,[(35, 12261449279352),(19, -1671549198048)],[51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1116777279627,0,7133406281800,[(51, 6689478004755),(39, 15326811599190),(23, -2089436497560)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,1770638204989,0,11056571833972,[(51, 3420173377945),(43, 15326811599190),(27, -2089436497560)],[59,63,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,432742604038,0,3029198228266,[(59, 8027373605706),(55, 4104208053534),(47, 18392173919028),(31, -2507323797072)],[63,127]⟩]) (HAppend.hAppend (List.replicate 35 (default : Site)) [⟨22,5087292596378,0,28142427934019,[(35, 1730970416152)],[99,103,107,111,115,119,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,3749396995427,0,23180416648151,[(99, 6689478004755),(39, 2163713020190)],[103,111,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,4403257920789,0,27757443125685,[(99, 3420173377945),(43, 2163713020190)],[107,111,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨25,3065362319838,0,21457536238866,[(107, 8027373605706),(103, 4104208053534),(47, 2596455624228)],[111,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,2021930276540,0,12815616334829,[(99, 15326811599190),(51, 2163713020190)],[115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,684034675589,0,4788242729123,[(115, 8027373605706),(103, 18392173919028),(55, 2596455624228)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,1337895600951,0,9365269206657,[(115, 4104208053534),(107, 18392173919028),(59, 2596455624228)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,0,0,0,[(123, 9365269206657),(119, 4788242729123),(111, 21457536238866),(63, 3029198228266)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123]⟩
def initial : Sparse.Cells := [(29, 150, 679481185001046),(28, 27, -97865914286993),(27, 27, -23325768795725),(26, 6, -48471901064300),(25, 32, -401323660188644),(24, 7, -127172837461645),(23, 7, -110172453402233),(22, 2, -40978597519180),(21, 64, -60658140246388),(20, 14, -111942020254640),(19, 14, -77941252135816),(18, 4, -46801778824260),(17, 18, -295635642175550),(16, 5, -103853151799305),(15, 5, -93391376993513),(14, 2, -44440538351484),(13, 18, -30908671104950),(12, 5, -41154658651005),(11, 5, -30692883845213),(10, 2, -23541040635384),(9, 8, -132223878315752),(8, 2, -20903515777662),(7, 3, -59870243258389),(6, 1, -14138514229003),(5, 3, -54639355855493),(4, 1, -12830792378279),(3, 2, -41933214554412),(2, 1, -15123499557475),(1, 1, -15506583580181),(0, 1, -15130927209738)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,2,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R02220

namespace NOTTKernel.R02220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02220

namespace NOTTKernel.R02220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02220

namespace NOTTKernel.R02220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02220

namespace NOTTKernel.R02220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02220

namespace NOTTKernel.R02220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R02220

namespace NOTTKernel.R02220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,3,35],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02220
