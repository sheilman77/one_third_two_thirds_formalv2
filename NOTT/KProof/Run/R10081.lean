import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10081
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,31,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013263650487,[],[[135413091009550000,2,1,2],[19900327234880000,7,5,6],[259344363613000000,4,6,7],[27082618201910000000,32,8,100,997,9970,3],[14737389430000000,1,0],[14737389430000000,1,1],[14737389430000000,1,2],[14737389430000000,1,3],[14737389430000000,1,4],[14737389430000000,1,5],[14737389430000000,1,6],[14737389430000000,1,7],[14737389430000000,1,8]]⟩
def wire : List Int := (([9,7,-23614111323704,24,0,0,0,2721525470675,0,0,1,1,0,2720051731732,0,1,0,1473738943,2,1,0,11789911541,0,1,0,2709735559134,3,2,1,10316172598,0,2,2,2947477886,1,5419471118268,5,2,1,5426839812980,0,1,1,-5413576162496,7,3,1,2717104253846] ++ [0,2,5,8129206677402,3,-8120364243744,15,4,1,3399055845037,0,1,7,-2727806364764,21,3,1,5425366074037,0,1,5,4421216829,23,4,1,2715630514903,0,2,21,10838942236536,7,5894955772,31,5,1,3586384802805,0,2,23,-4353771439510,15,-936644788840,47,5,1,912926749184,0,1]) ++ ([15,12430645479265,63,6,1,1100255706952,0,2,47,-1123973746608,31,14916774575118,79,5,1,2605368496742,0,1,15,3968436741475,95,6,1,2792697454510,0,2,79,-1123973746608,31,4762124089770,111,6,1,119239400889,0,2,79,14916774575118,47,4762124089770,127,7,1,306568358657,0,3,111,-1311302704376] ++ ([95,17402903670971,63,5555811438065,159,6,1,5989552003282,0,1,31,-14419003202862,191,7,1,3503422907429,0,2,159,17402903670971,63,-16822170403339,223,7,1,5195864654987,0,2,159,5555811438065,95,-16822170403339,255,8,1,2709735559134,0,3,223,19889032766824,191,6349498786360,127,-19225337603816,415,7,1,3279816444148] ++ [0,1,159,18968148913938,447,8,1,793687348295,0,2,415,19889032766824,191,21677884473072,479,8,1,2486129095853,0,2,415,6349498786360,223,21677884473072,511,9,1,0,0,3,479,22375161862677,447,7143186134655,255,24387620032206])))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511],24,511,-23614111323704,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2721525470675,0,12908261721561,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] [⟨1,2720051731732,0,15615049802809,[(0, 1473738943)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,11789911541,0,10198526162427,[(0, 2709735559134)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨3,10316172598,0,10195578684541,[(2, 2947477886),(1, 5419471118268)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5426839812980,0,26445149605687,[(1, -5413576162496)],[5,7,15,21,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2717104253846,0,18315942928285,[(5, 8129206677402),(3, -8120364243744)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,3399055845037,0,21043749293049,[(7, -2727806364764)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5425366074037,0,32120039238599,[(5, 4421216829)],[21,23,31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2715630514903,0,21281097002063,[(21, 10838942236536),(7, 5894955772)],[23,31,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,3586384802805,0,25634868441573,[(23, -4353771439510),(15, -936644788840)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,912926749184,0,8613103813784,[(15, 12430645479265)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,1100255706952,0,10718093866455,[(47, -1123973746608),(31, 14916774575118)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,2605368496742,0,18767754299132,[(15, 3968436741475)],[79,95,111,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,2792697454510,0,22565186099361,[(79, -1123973746608),(31, 4762124089770)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,119239400889,0,3850979724014,[(79, 14916774575118),(47, 4762124089770)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,306568358657,0,5162282428390,[(111, -1311302704376),(95, 17402903670971),(63, 5555811438065)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,5989552003282,0,46000367815417,[(31, -14419003202862)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,3503422907429,0,28821070607727,[(159, 17402903670971),(63, -16822170403339)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,5195864654987,0,44053046335749,[(159, 5555811438065),(95, -16822170403339)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,2709735559134,0,24387620032206,[(223, 19889032766824),(191, 6349498786360),(127, -19225337603816)],[255,511]⟩] (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨20,3279816444148,0,27032218901479,[(159, 18968148913938)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,793687348295,0,7143186134655,[(415, 19889032766824),(191, 21677884473072)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,2486129095853,0,22375161862677,[(415, 6349498786360),(223, 21677884473072)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(479, 22375161862677),(447, 7143186134655),(255, 24387620032206)],[511]⟩]))))))).toArray,[3,5,7,15,21,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(23, 108, 153887934793088),(22, 24, -425111786453918),(21, 24, -150936223349522),(20, 7, -167194245288936),(19, 60, -1441761609271800),(18, 17, -670888068711726),(17, 17, -491489243470578),(16, 7, -299971287686502),(15, 26, -225580555794408),(14, 6, -60597556152740),(13, 10, -241585757058289),(12, 3, -72510439180387),(11, 10, -145116577447483),(10, 3, -47123812967017),(9, 7, -199038265266468),(8, 4, -94397495737096),(7, 1, -29021792530428),(6, 3, -84415749404812),(5, 3, -76232330310520),(4, 1, -29026213747257),(3, 2, -39094594753177),(2, 1, -20904375764570),(1, 1, -23612637584761),(0, 1, -23614111323704)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,46,[]⟩,⟨5,22,[]⟩]
def batchB002 : List Choice := [⟨7,27,[]⟩,⟨15,20,[]⟩,⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,14,[]⟩,⟨63,4,[]⟩,⟨79,6,[]⟩]
def batchB010 : List Choice := [⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB010))⟩
end NOTTKernel.R10081

namespace NOTTKernel.R10081
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10081

namespace NOTTKernel.R10081
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10081

namespace NOTTKernel.R10081
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10081

namespace NOTTKernel.R10081
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10081

namespace NOTTKernel.R10081
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10081

namespace NOTTKernel.R10081
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10081

namespace NOTTKernel.R10081
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB010))
end NOTTKernel.R10081

namespace NOTTKernel.R10081
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,31,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10081
