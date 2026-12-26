import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005367398607,[],[[433100070704900000,4,4,5],[82492552972900000,4,6,7],[195802699751700000,26,7,20000,163707],[46400988409400000000,26,8,20,177],[5963776230000000,1,0],[5963776230000000,1,1],[5963776230000000,1,2],[5963776230000000,1,3],[5963776230000000,1,4],[5963776230000000,1,5],[5963776230000000,1,6],[5963776230000000,1,7],[5963776230000000,1,8]]⟩
def wire : List Int := (([9,1,-38296244468379,23,0,0,0,4849441161825,0,0,1,1,1,4848844784202,0,1,0,596377623,2,1,1,4848844784202,0,1,0,596377623,3,2,1,4848248406579,0,2,2,1192755246,1,1192755246,5,2,1,4848248406579,0,1,1,1192755246,7,3,1,5162948880430] ++ [0,2,5,-944101421553,3,-944101421553,15,4,1,5537703932846,0,1,7,-1499020209664,23,4,1,516054944285,0,1,7,18587575744580,31,5,1,890809996701,0,2,23,-1873775262080,15,23234469680725,47,5,1,9612865989364,0,1,15,-20375810282590,63,6,1,4965972053219,0,2,47,27881363616870]) ++ ([31,-24450972339108,79,5,1,4652127446930,0,1,15,4427882429580,95,6,1,5233510785,0,2,79,27881363616870,31,5313458915496,111,6,1,8727289503448,0,2,79,-24450972339108,47,5313458915496,127,7,1,4080395567303,0,3,111,32528257553015,95,-28526134395626,63,6199035401412,175,6,1,6461086567872,0,1] ++ ([47,18910676528952,191,7,1,1814192631727,0,2,175,32528257553015,63,22062455950444,239,7,1,5575510081956,0,2,175,6199035401412,111,22062455950444,255,8,1,928616145811,0,3,239,37175151489160,191,7084611887328,127,25214235371936,319,7,1,4037355907408,0,1,63,6500313020677,383,8,1,3151779421492,0,2] ++ [319,7084611887328,127,7428929166488,447,8,1,885576485916,0,2,319,25214235371936,191,7428929166488,511,9,1,0,0,3,447,7970188373244,383,28366014793428,255,8357545312299])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,319,383,447,511],23,511,-38296244468379,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4849441161825,0,26130593397921,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,319,383,447,511]⟩] [⟨1,4848844784202,0,26129997020298,[(0, 596377623)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,4848844784202,0,26129997020298,[(0, 596377623)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,319,383,447,511]⟩] (HAppend.hAppend [⟨3,4848248406579,0,26128804265052,[(2, 1192755246),(1, 1192755246)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4848248406579,0,26128804265052,[(1, 1192755246)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5162948880430,0,27072905686605,[(5, -944101421553),(3, -944101421553)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5537703932846,0,33593574884830,[(7, -1499020209664)],[15,31,47,63,79,95,111,127,175,191,239,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,516054944285,0,8485329942025,[(7, 18587575744580)],[23,31,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,890809996701,0,10359105204105,[(23, -1873775262080),(15, 23234469680725)],[31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,9612865989364,0,65342937107046,[(15, -20375810282590)],[47,63,111,127,175,191,239,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4965972053219,0,37461573490176,[(47, 27881363616870),(31, -24450972339108)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,4652127446930,0,32927009905479,[(15, 4427882429580)],[79,95,111,127,239,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5233510785,0,5045646288609,[(79, 27881363616870),(31, 5313458915496)],[95,127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,8727289503448,0,66100038237250,[(79, -24450972339108),(47, 5313458915496)],[111,127,239,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,4080395567303,0,33571780684235,[(111, 32528257553015),(95, -28526134395626),(63, 6199035401412)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,6461086567872,0,47927375092747,[(47, 18910676528952)],[175,191,239,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,1814192631727,0,15399117539732,[(175, 32528257553015),(63, 22062455950444)],[191,255,447,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,5575510081956,0,45532696801459,[(175, 6199035401412),(111, 22062455950444)],[239,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,928616145811,0,8357545312299,[(239, 37175151489160),(191, 7084611887328),(127, 25214235371936)],[255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,4037355907408,0,33184423745180,[(63, 6500313020677)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨20,3151779421492,0,28366014793428,[(319, 7084611887328),(127, 7428929166488)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,885576485916,0,7970188373244,[(319, 25214235371936),(191, 7428929166488)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 7970188373244),(383, 28366014793428),(255, 8357545312299)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,319,383,447]⟩
def initial : Sparse.Cells := [(22, 99, 56370563868810),(21, 21, -188854161644049),(20, 33, -901356328269225),(19, 9, -307982678427591),(18, 45, -332960929292619),(17, 9, -325318075884423),(16, 12, -196946751561738),(15, 3, -126608132161095),(14, 24, -835429456823298),(13, 6, -349681785630228),(12, 9, -113487829949550),(11, 3, -108929083611441),(10, 9, -366485495613684),(9, 3, -183340161747951),(8, 6, -120083590681695),(7, 3, -61952943037449),(6, 3, -122212730900181),(5, 3, -117715670271189),(4, 1, -38294455335510),(3, 2, -76588910671020),(2, 1, -38295648090756),(1, 1, -38295648090756),(0, 1, -38296244468379)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,40,[]⟩,⟨2,33,[]⟩]
def batchB002 : List Choice := [⟨3,26,[]⟩,⟨5,26,[]⟩,⟨7,22,[]⟩,⟨15,6,[]⟩]
def batchB006 : List Choice := [⟨23,19,[]⟩,⟨31,7,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,1,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R07749

namespace NOTTKernel.R07749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07749

namespace NOTTKernel.R07749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07749

namespace NOTTKernel.R07749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07749

namespace NOTTKernel.R07749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07749

namespace NOTTKernel.R07749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07749

namespace NOTTKernel.R07749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07749

namespace NOTTKernel.R07749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R07749

namespace NOTTKernel.R07749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07749
