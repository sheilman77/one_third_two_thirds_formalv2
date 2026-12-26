import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,3,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10096215335208,[],[[50000000000000000,7,5,6],[25120269169010000000,1,7],[2500000000000000000000,5,6,7],[120269169010000000,1,0],[120269169010000000,1,1],[120269169010000000,1,2],[120269169010000000,1,3],[120269169010000000,1,4],[120269169010000000,1,5],[120269169010000000,1,6]]⟩
def wire : List Int := (([8,7,-21256571874416,20,0,0,0,2596215335208,0,0,1,1,0,2584188418307,0,1,0,12026916901,2,1,0,2584188418307,0,1,0,12026916901,3,2,1,6314911501406,0,2,2,-7461446166198,1,-7461446166198,5,2,1,2572161501406,0,1,1,24053833802,7,3,1,6302884584505] ++ [0,2,5,-11192169249297,3,36080750703,15,4,1,6290857667604,0,1,7,48107667604,23,4,1,6290857667604,0,1,7,48107667604,31,5,1,6278830750703,0,2,23,60134584505,15,60134584505,47,5,1,36080750703,0,1,15,31273884584505,63,6,1,24053833802,0,2,47,72161501406]) ++ ([31,37528661501406,67,3,1,6302884584505,0,1,3,36080750703,71,4,1,6290857667604,0,2,67,48107667604,7,48107667604,79,5,1,6278830750703,0,2,71,60134584505,15,60134584505,87,5,1,6278830750703,0,2,71,60134584505,23,60134584505,95,6,1,6266803833802,0,3,87,72161501406] ++ [79,72161501406,31,72161501406,111,6,1,24053833802,0,2,79,37528661501406,47,72161501406,127,7,1,12026916901,0,3,111,84188418307,95,43783438418307,63,84188418307,223,7,1,6254776916901,0,1,95,84188418307,255,8,1,0,0,2,223,50038215335208,127,96215335208]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,223,255],20,255,-21256571874416,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2596215335208,0,20418469008436,[],[0,1,2,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,223,255]⟩] [⟨1,2584188418307,0,20406442091535,[(0, 12026916901)],[1,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2584188418307,0,24149192091535,[(0, 12026916901)],[2,3,7,15,23,31,47,63,67,71,79,87,95,111,127,223,255]⟩] [⟨3,6314911501406,0,31610638257733,[(2, -7461446166198),(1, -7461446166198)],[3,7,15,23,31,47,63,67,71,79,87,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2572161501406,0,20382388257733,[(1, 24053833802)],[5,7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6302884584505,0,31574557507030,[(5, -11192169249297),(3, 36080750703)],[7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6290857667604,0,31526449839426,[(7, 48107667604)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,6290857667604,0,37769199839426,[(7, 48107667604)],[23,31,63,87,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,6278830750703,0,37709065254921,[(23, 60134584505),(15, 60134584505)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,36080750703,0,252565254921,[(15, 31273884584505)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,24053833802,0,180403753515,[(47, 72161501406),(31, 37528661501406)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,6302884584505,0,37817307507030,[(3, 36080750703)],[67,71,79,87,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,6290857667604,0,37769199839426,[(67, 48107667604),(7, 48107667604)],[71,79,87,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6278830750703,0,37709065254921,[(71, 60134584505),(15, 60134584505)],[79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,6278830750703,0,43951815254921,[(71, 60134584505),(23, 60134584505)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6266803833802,0,43879653753515,[(87, 72161501406),(79, 72161501406),(31, 72161501406)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,24053833802,0,180403753515,[(79, 37528661501406),(47, 72161501406)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,12026916901,0,96215335208,[(111, 84188418307),(95, 43783438418307),(63, 84188418307)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨18,6254776916901,0,50038215335208,[(95, 84188418307)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 50038215335208),(127, 96215335208)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,223]⟩
def initial : Sparse.Cells := [(19, 64, 892628916577280),(18, 22, -647373500426136),(17, 42, 435120635550104),(16, 11, 68680427185555),(15, 22, -649225645628890),(14, 8, -235978844967208),(13, 8, -235978844967208),(12, 5, -146851763527030),(11, 2, -57339820746020),(10, 9, 50746440424545),(9, 3, 4213495637297),(8, 6, -178855508725406),(7, 3, -89608158116218),(6, 3, -89608158116218),(5, 3, -89752481119030),(4, 1, -21220491123713),(3, 2, -57411982247426),(2, 1, -21244544957515),(1, 1, -21244544957515),(0, 1, -21256571874416)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10197

namespace NOTTKernel.R10197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10197

namespace NOTTKernel.R10197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10197

namespace NOTTKernel.R10197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10197

namespace NOTTKernel.R10197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10197

namespace NOTTKernel.R10197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10197

namespace NOTTKernel.R10197
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,3,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10197
