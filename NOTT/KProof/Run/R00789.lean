import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,5,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056273966650,[],[[333333333333300000,4,1,2],[33333333333330000,7,4,5],[166666666666650000000,25,6,20,157],[80391380930000000,1,0],[80391380930000000,1,1],[80391380930000000,1,2],[80391380930000000,1,3],[80391380930000000,1,4],[80391380930000000,1,5],[80391380930000000,1,6]]⟩
def wire : List Int := (([7,4,-24061461804637,23,0,0,0,3632273966648,0,0,1,1,1,3866901495222,0,1,0,-234627528574,2,1,1,48234828556,0,1,0,3584039138092,3,2,1,282862357130,0,2,2,-469255057148,1,7168078276184,5,2,1,7778029023796,0,1,1,-7822255057148,7,3,1,4193989885704] ++ [0,2,5,10752117414276,3,-11733382585722,9,2,1,3858862357129,0,1,1,16078276186,11,3,1,274823219037,0,2,9,10752117414276,3,24117414279,13,3,1,7769989885703,0,2,9,-11733382585722,5,24117414279,15,4,1,4185950747611,0,3,13,14336156552368,11,-15644510114296,7,32156552372,21,3]) ++ ([1,3608156552371,0,1,5,12509617414275,23,4,1,24117414279,0,2,21,14336156552368,7,16679489885700,29,4,1,3600117414278,0,2,21,32156552372,13,16679489885700,31,5,1,16078276186,0,3,29,17920195690460,23,40195690465,15,20849362357125,37,3,1,11103323219036,0,1,5,-9975882585720,39,4] ++ ([1,7519284080944,0,2,37,14336156552368,7,-13301176780960,45,4,1,11095284080943,0,2,37,32156552372,13,-13301176780960,47,5,1,7511244942851,0,3,45,17920195690460,39,40195690465,15,-16626470976200,53,4,1,6933450747611,0,2,37,16679489885700,21,-13301176780960,55,5,1,3349411609519,0,3,53,17920195690460] ++ [39,20849362357125,23,-16626470976200,61,5,1,6925411609518,0,3,53,40195690465,45,20849362357125,29,-16626470976200,63,6,1,3341372471426,0,4,61,21504234828552,55,48234828558,47,25019234828550,31,-19951765171440,127,7,1,0,0,1,63,23389607299982])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,127],23,127,-24061461804637,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3632273966648,0,11538929199929,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,127]⟩] [⟨1,3866901495222,0,15592223395169,[(0, -234627528574)],[1,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,127]⟩]) (HAppend.hAppend [⟨2,48234828556,0,7954890061837,[(0, 3584039138092)],[2,3,7,11,15,23,31,39,47,55,63,127]⟩] (HAppend.hAppend [⟨3,282862357130,0,8424145118985,[(2, -469255057148),(1, 7168078276184)],[3,7,11,15,23,31,39,47,55,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7778029023796,0,30323811785650,[(1, -7822255057148)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4193989885704,0,20157527704707,[(5, 10752117414276),(3, -11733382585722)],[7,15,23,31,39,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3858862357129,0,19394811785647,[(1, 16078276186)],[9,11,13,15,29,31,45,47,61,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,274823219037,0,8642694371371,[(9, 10752117414276),(3, 24117414279)],[11,15,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,7769989885703,0,38037527704702,[(9, -11733382585722),(5, 24117414279)],[13,15,29,31,45,47,61,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4185950747611,0,24287204485667,[(13, 14336156552368),(11, -15644510114296),(7, 32156552372)],[15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,3608156552371,0,17814194371375,[(5, 12509617414275)],[21,23,29,31,53,55,61,63,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,24117414279,0,3478037819007,[(21, 14336156552368),(7, 16679489885700)],[23,31,55,63,127]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,3600117414278,0,21358037819002,[(21, 32156552372),(13, 16679489885700)],[29,31,61,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,16078276186,0,3437842128542,[(29, 17920195690460),(23, 40195690465),(15, 20849362357125)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,11103323219036,0,58037527704700,[(5, -9975882585720)],[37,39,45,47,53,55,61,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,7519284080944,0,44287204485665,[(37, 14336156552368),(7, -13301176780960)],[39,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,11095284080943,0,65743204485659,[(37, 32156552372),(13, -13301176780960)],[45,47,61,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,7511244942851,0,48408842128532,[(45, 17920195690460),(39, 40195690465),(15, -16626470976200)],[47,63,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,6933450747611,0,41358037819000,[(37, 16679489885700),(21, -13301176780960)],[53,55,61,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,3349411609519,0,23437842128540,[(53, 17920195690460),(39, 20849362357125),(23, -16626470976200)],[55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨20,6925411609518,0,44893842128534,[(53, 40195690465),(45, 20849362357125),(29, -16626470976200)],[61,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,3341372471426,0,23389607299982,[(61, 21504234828552),(55, 48234828558),(47, 25019234828550),(31, -19951765171440)],[63,127]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(63, 23389607299982)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63]⟩
def initial : Sparse.Cells := [(22, 48, 260601601640511),(21, 48, -862099548758625),(20, 8, -236672831199311),(19, 10, -194303747332504),(18, 2, -58324640847423),(17, 15, -587166120998673),(16, 3, -136772044604454),(15, 4, -150569281694838),(14, 1, -42094226976079),(13, 15, -92485120998783),(12, 3, -54325211271139),(11, 4, -38141781694863),(10, 1, -19608726976084),(9, 8, -220734396723021),(8, 2, -68107620618827),(7, 3, -51554347594911),(6, 1, -24280011057025),(5, 3, -82907680928247),(4, 1, -32118344390359),(3, 2, -38074688780720),(2, 1, -20477422666545),(1, 1, -24296089333211),(0, 1, -24061461804637)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,20,[]⟩,⟨2,58,[]⟩]
def batchB002 : List Choice := [⟨3,25,[]⟩,⟨5,6,[]⟩,⟨7,6,[]⟩,⟨9,2,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00789

namespace NOTTKernel.R00789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00789

namespace NOTTKernel.R00789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00789

namespace NOTTKernel.R00789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00789

namespace NOTTKernel.R00789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00789

namespace NOTTKernel.R00789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00789

namespace NOTTKernel.R00789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00789

namespace NOTTKernel.R00789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,5,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00789
