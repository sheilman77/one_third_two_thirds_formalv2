import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,21,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011886002774,[],[[196222382348900000,0,6,7],[26430199350200000,7,5,6],[269737812074500000,4,6,7],[99128645937000000000,5,4,7],[25982494748080000000,32,8,100,997,9970,5],[13206669750000000,1,0],[13206669750000000,1,1],[13206669750000000,1,2],[13206669750000000,1,3],[13206669750000000,1,4],[13206669750000000,1,5],[13206669750000000,1,6],[13206669750000000,1,7],[13206669750000000,1,8]]⟩
def wire : List Int := (([9,7,-24705403898886,26,0,0,0,2610135477581,0,0,1,1,0,2608814810606,0,1,0,1320666975,2,1,0,2608814810606,0,1,0,1320666975,3,2,1,2607494143631,0,2,2,2641333950,1,2641333950,5,2,1,2706622789568,0,1,1,-195615957924,7,3,1,2705302122593] ++ ([0,2,5,3962000925,3,-293423936886,11,3,1,3459465208696,0,1,3,-2555913195195,15,4,1,3557273187658,0,2,11,-391231915848,7,-3407884260260,21,3,1,2703413957910,0,1,5,9626494974,23,4,1,2702093290935,0,2,21,5282667900,7,12835326632,31,5,1,3554064356000,0,2] ++ [23,-4259855325325,15,16044158290,47,5,1,256009980814,0,1,15,16506316034220,63,6,1,252801149156,0,2,47,19252989948,31,19807579241064,75,4,1,3207417228806,0,1,11,1008191919560,79,5,1,3305225207768,0,2,75,-489039894810,15,1260239899450,95,6,1,3302016376110,0,2,79,19252989948])) ++ ([31,1512287879340,111,6,1,3962000924,0,2,79,19807579241064,47,1512287879340,127,7,1,753169266,0,3,111,22461821606,95,23108842447908,63,1764335859230,149,4,1,5302230930427,0,1,21,-8433044066579,151,5,1,5300910263452,0,2,149,6603334875,23,-11031861039096,159,6,1,6152881328517,0,2] ++ ([151,-5111826390390,31,-13630678011613,191,7,1,2851618121673,0,2,159,23108842447908,63,-16229494984130,223,7,1,5900833348627,0,2,159,1764335859230,95,-18191718807619,255,8,1,2599570141783,0,3,223,26410105654752,191,2016383839120,127,-20790535780136,447,8,1,252047979890,0,1,191,20796561134264,511,9,1,0] ++ [0,2,447,2268431819010,255,23396131276047])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,447,511],26,511,-24705403898886,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2610135477581,0,16949315034856,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,2608814810606,0,16947994367881,[(0, 1320666975)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,447,511]⟩] [⟨2,2608814810606,0,16947994367881,[(0, 1320666975)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,2607494143631,0,16945353033931,[(2, 2641333950),(1, 2641333950)],[3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2706622789568,0,17242738971742,[(1, -195615957924)],[5,7,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2705302122593,0,17238776970817,[(5, 3962000925),(3, -293423936886)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3459465208696,0,20255429315229,[(3, -2555913195195)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3557273187658,0,20646661231077,[(11, -391231915848),(7, -3407884260260)],[15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2703413957910,0,19922937938780,[(5, 9626494974)],[21,23,31,63,95,127,149,151,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2702093290935,0,19917655270880,[(21, 5282667900),(7, 12835326632)],[23,31,63,95,127,151,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3554064356000,0,24177510596205,[(23, -4259855325325),(15, 16044158290)],[31,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,256009980814,0,4140345196857,[(15, 16506316034220)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,252801149156,0,4369931355141,[(47, 19252989948),(31, 19807579241064)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨13,3207417228806,0,21946596663771,[(11, 1008191919560)],[75,79,95,111,127,223,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,3305225207768,0,22435636558581,[(75, -489039894810),(15, 1260239899450)],[79,95,111,127,223,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨15,3302016376110,0,25714437943819,[(79, 19252989948),(31, 1512287879340)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,3962000924,0,2628057317517,[(79, 19807579241064),(47, 1512287879340)],[111,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,753169266,0,2605595495911,[(111, 22461821606),(95, 23108842447908),(63, 1764335859230)],[127,255,511]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend [⟨18,5302230930427,0,41068612345667,[(21, -8433044066579)],[149,151,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,5300910263452,0,41062009010792,[(149, 6603334875),(23, -11031861039096)],[151,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,6152881328517,0,46173835401182,[(151, -5111826390390),(31, -13630678011613)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,2851618121673,0,23064992953274,[(159, 23108842447908),(63, -16229494984130)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,5900833348627,0,49806236930799,[(159, 1764335859230),(95, -18191718807619)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,2599570141783,0,23396131276047,[(223, 26410105654752),(191, 2016383839120),(127, -20790535780136)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨24,252047979890,0,2268431819010,[(191, 20796561134264)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 2268431819010),(255, 23396131276047)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(25, 128, 163503454891615),(24, 28, -40501103805599),(23, 100, -2199124659839766),(22, 30, -1279808382036849),(21, 28, -622804815564991),(20, 14, -582508193617996),(19, 5, -177175710488618),(18, 1, -33323116761440),(17, 42, -272070876610134),(16, 12, -99241723699098),(15, 16, -430933389526169),(14, 7, -187581502296954),(13, 2, -52498326347192),(12, 14, -136607486439887),(11, 5, -57874715486292),(10, 9, -257097249072911),(9, 4, -99731752905669),(8, 1, -24890072694861),(7, 5, -140406295657392),(6, 2, -54514710186312),(5, 3, -74885468858604),(4, 1, -24899699189835),(3, 2, -49402883795922),(2, 1, -24704083231911),(1, 1, -24704083231911),(0, 1, -24705403898886)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,66,[]⟩]
def batchB001 : List Choice := [⟨5,61,[]⟩]
def batchB002 : List Choice := [⟨7,47,[]⟩,⟨11,26,[]⟩]
def batchB004 : List Choice := [⟨15,30,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,20,[]⟩,⟨63,4,[]⟩,⟨75,7,[]⟩,⟨79,6,[]⟩]
def batchB012 : List Choice := [⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB012)))⟩
end NOTTKernel.R09174

namespace NOTTKernel.R09174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09174

namespace NOTTKernel.R09174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09174

namespace NOTTKernel.R09174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09174

namespace NOTTKernel.R09174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09174

namespace NOTTKernel.R09174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09174

namespace NOTTKernel.R09174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09174

namespace NOTTKernel.R09174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09174

namespace NOTTKernel.R09174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09174

namespace NOTTKernel.R09174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB012)))
end NOTTKernel.R09174

namespace NOTTKernel.R09174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,21,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09174
