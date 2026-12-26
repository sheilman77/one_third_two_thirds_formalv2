import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,5,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10074442172656,[],[[37411075603370000,7,5,6],[25093052715820000000,1,7],[2500000000000000000000,5,6,7],[1258892439663000,28,4,6,3],[93052715820000000,1,0],[93052715820000000,1,1],[93052715820000000,1,2],[93052715820000000,1,3],[93052715820000000,1,4],[93052715820000000,1,5],[93052715820000000,1,6]]⟩
def wire : List Int := (([8,7,-20092723830131,20,0,0,0,2574442172655,0,0,1,1,0,2565136901073,0,1,0,9305271582,2,1,0,2565136901073,0,1,0,9305271582,3,2,1,2555831629491,0,2,2,18610543164,1,18610543164,5,2,1,5985683913613,0,1,1,-6841094025080,7,3,1,5976378642031] ++ [0,2,5,27915814746,3,-10261641037620,15,4,1,5967073370449,0,1,7,37221086328,23,4,1,4708180930786,0,1,7,5072790844980,31,5,1,4698875659204,0,2,23,46526357910,15,6340988556225,47,5,1,1286808254409,0,1,15,23401325580200,63,6,1,18610543164,0,2,47,7609186267470]) ++ ([31,28081590696240,69,3,1,5976378642031,0,1,5,27915814746,71,4,1,5967073370449,0,2,69,37221086328,7,37221086328,79,5,1,5957768098867,0,2,71,46526357910,15,46526357910,87,5,1,4698875659204,0,2,71,6340988556225,23,46526357910,95,6,1,4689570387622,0,3,87,55831629492] ++ [79,7609186267470,31,55831629492,111,6,1,1277502982827,0,2,79,28081590696240,47,55831629492,127,7,1,9305271582,0,3,111,8877383978715,95,32761855812280,63,65136901074,239,7,1,1268197711245,0,1,111,65136901074,255,8,1,0,0,2,239,10145581689960,127,74442172656]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,239,255],20,255,-20092723830131,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2574442172655,0,20953586784854,[],[0,1,2,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,239,255]⟩] [⟨1,2565136901073,0,20944281513272,[(0, 9305271582)],[1,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,2565136901073,0,20944281513272,[(0, 9305271582)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩] [⟨3,2555831629491,0,20925670970108,[(2, 18610543164),(1, 18610543164)],[3,7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5985683913613,0,31215227822474,[(1, -6841094025080)],[5,7,15,23,31,47,63,69,71,79,87,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5976378642031,0,31187312007728,[(5, 27915814746),(3, -10261641037620)],[7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5967073370449,0,31150090921400,[(7, 37221086328)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,4708180930786,0,28267696127880,[(7, 5072790844980)],[23,31,63,87,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4698875659204,0,28221169769970,[(23, 46526357910),(15, 6340988556225)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,1286808254409,0,7748765341200,[(15, 23401325580200)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,18610543164,0,139579073730,[(47, 7609186267470),(31, 28081590696240)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,5976378642031,0,37117164291849,[(5, 27915814746)],[69,71,79,87,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,5967073370449,0,37079943205521,[(69, 37221086328),(7, 37221086328)],[71,79,87,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5957768098867,0,37033416847611,[(71, 46526357910),(15, 46526357910)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,4698875659204,0,32892129614428,[(71, 6340988556225),(23, 46526357910)],[87,95,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4689570387622,0,32836297984936,[(87, 55831629492),(79, 7609186267470),(31, 55831629492)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,1277502982827,0,8951826151371,[(79, 28081590696240),(47, 55831629492)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,9305271582,0,74442172656,[(111, 8877383978715),(95, 32761855812280),(63, 65136901074)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨18,1268197711245,0,10145581689960,[(111, 65136901074)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(239, 10145581689960),(127, 74442172656)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,239]⟩
def initial : Sparse.Cells := [(19, 49, 390124853726551),(18, 10, -21253210511416),(17, 39, 307019002604783),(16, 10, -21904579522156),(15, 20, -449150444906561),(14, 7, -161124796339787),(13, 7, -201409354409003),(12, 4, -114297207298464),(11, 1, -26896596768883),(10, 9, 33476838891084),(9, 3, -17233854875309),(8, 6, -140606409213457),(7, 3, -72331122339953),(6, 3, -87437831615909),(5, 3, -87549494874893),(4, 1, -26924512583629),(3, 2, -40129616030770),(2, 1, -20083418558549),(1, 1, -20083418558549),(0, 1, -20092723830131)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10213

namespace NOTTKernel.R10213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10213

namespace NOTTKernel.R10213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10213

namespace NOTTKernel.R10213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10213

namespace NOTTKernel.R10213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10213

namespace NOTTKernel.R10213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10213

namespace NOTTKernel.R10213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,5,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10213
