import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008317804425,[],[[87476723908600000,0,3,4],[625141134395400000,0,4,5],[14380989662550000000,1,6],[1436910708480000,28,3,5,5],[11882577750000000,1,0],[11882577750000000,1,1],[11882577750000000,1,2],[11882577750000000,1,3],[11882577750000000,1,4],[11882577750000000,1,5]]⟩
def wire : List Int := (([7,7,-12474354404988,19,0,0,0,1445228512905,0,0,1,1,0,1444040255130,0,1,0,1188257775,2,1,0,1444040255130,0,1,0,1188257775,3,2,1,1442851997355,0,2,2,2376515550,1,2376515550,5,2,1,1442851997355,0,1,1,2376515550,7,3,1,1441663739580] ++ [0,2,5,3564773325,3,3564773325,11,3,1,4753031100,0,1,3,4314296898765,15,4,1,3564773325,0,2,11,4753031100,7,5752395865020,21,3,1,1441663739580,0,1,5,878332012411,23,4,1,1440475481805,0,2,21,4753031100,7,879520270186,31,5,1,2376515550,0,2]) ++ ([23,7190494831275,15,5941288875,39,4,1,2877386190285,0,1,7,508521541134,47,5,1,1439287224030,0,2,39,7190494831275,15,-927200909571,55,5,1,2876197932510,0,2,39,880708527961,23,-7178612253525,63,6,1,1438098966255,0,3,55,8628593797530,47,7129546650,31,-8614334704230,103,5,1,1439287224030] ++ [0,1,39,7190494831275,111,6,1,1188257775,0,2,103,8628593797530,47,8628593797530,119,6,1,1438098966255,0,2,103,881896785736,55,8628593797530,127,7,1,0,0,3,119,10066692763785,111,8317804425,63,10066692763785]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,103,111,119,127],19,127,-12474354404988,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1445228512905,0,5780914051620,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,103,111,119,127]⟩] [⟨1,1444040255130,0,5779725793845,[(0, 1188257775)],[1,3,5,7,11,15,21,23,31,39,47,55,63,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,1444040255130,0,5779725793845,[(0, 1188257775)],[2,3,7,11,15,23,31,39,47,55,63,103,111,119,127]⟩] [⟨3,1442851997355,0,5777349278295,[(2, 2376515550),(1, 2376515550)],[3,7,11,15,23,31,39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1442851997355,0,7214259986775,[(1, 2376515550)],[5,7,15,21,23,31,39,47,55,63,103,111,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1441663739580,0,7210695213450,[(5, 3564773325),(3, 3564773325)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4753031100,0,1463052379530,[(3, 4314296898765)],[11,15,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3564773325,0,1458299348430,[(11, 4753031100),(7, 5752395865020)],[15,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1441663739580,0,8647605921930,[(5, 878332012411)],[21,23,31,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1440475481805,0,8642852890830,[(21, 4753031100),(7, 879520270186)],[23,31,55,63,119,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2376515550,0,1452358059555,[(23, 7190494831275),(15, 5941288875)],[31,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,2877386190285,0,15827406433230,[(7, 508521541134)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1439287224030,0,8636911601955,[(39, 7190494831275),(15, -927200909571)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,2876197932510,0,18695286561315,[(39, 880708527961),(23, -7178612253525)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1438098966255,0,10066692763785,[(55, 8628593797530),(47, 7129546650),(31, -8614334704230)],[63,127]⟩] (List.replicate 39 (default : Site))) (HAppend.hAppend [⟨15,1439287224030,0,8636911601955,[(39, 7190494831275)],[103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1188257775,0,8317804425,[(103, 8628593797530),(47, 8628593797530)],[111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,1438098966255,0,10066692763785,[(103, 881896785736),(55, 8628593797530)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,0,0,0,[(119, 10066692763785),(111, 8317804425),(63, 10066692763785)],[127]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,103,111,119]⟩
def initial : Sparse.Cells := [(18, 45, 73255563018438),(17, 10, -59558030252306),(16, 11, 25221309925851),(15, 3, -14304625457787),(14, 24, -234766766472472),(13, 7, -108299251734437),(12, 8, -55388596389192),(11, 3, -35876109951612),(10, 9, -54007098966683),(9, 4, -46350818352608),(8, 1, -11592457619252),(7, 5, -36447966383550),(6, 2, -16312985465796),(5, 3, -37401674575014),(4, 1, -12470789631663),(3, 2, -24941579263326),(2, 1, -12473166147213),(1, 1, -12473166147213),(0, 1, -12474354404988)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,50,[]⟩,⟨5,27,[]⟩,⟨7,14,[]⟩]
def batchB003 : List Choice := [⟨11,15,[]⟩,⟨15,4,[]⟩,⟨21,8,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R08527

namespace NOTTKernel.R08527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08527

namespace NOTTKernel.R08527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08527

namespace NOTTKernel.R08527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08527

namespace NOTTKernel.R08527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08527

namespace NOTTKernel.R08527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08527

namespace NOTTKernel.R08527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R08527

namespace NOTTKernel.R08527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08527
