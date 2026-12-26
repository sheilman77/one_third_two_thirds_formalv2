import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,13,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016306823617,[],[[181553105450800000,0,4,5],[59222775497000000,4,1,2],[36005259443940000,7,2,3],[1995857623064000000000,5,3,5],[391189301733000000000,5,5,6],[80233416066550000000,25,6,20,157],[23295462310000000,1,0],[23295462310000000,1,1],[23295462310000000,1,2],[23295462310000000,1,3],[23295462310000000,1,4],[23295462310000000,1,5],[23295462310000000,1,6]]⟩
def wire : List Int := (([7,4,-11860061027659,20,0,0,0,1664089325507,0,0,1,1,1,4595642306382,0,1,0,-2931552980875,2,1,1,1026417843745,0,1,0,637671481762,3,2,1,3957970824620,0,2,2,-5863105961750,1,1275342963524,5,2,1,646989666687,0,1,1,7897305279390,7,3,1,9318184925] ++ [0,2,5,1913014445286,3,11845957919085,9,2,1,4202123458417,0,1,1,787037695930,11,3,1,3564451976655,0,2,9,1913014445286,3,1180556543895,13,3,1,644660120455,0,2,9,10672390013886,5,6988638696,15,4,1,6988638693,0,3,13,2550685927048,11,14229853351848,7,9318184928,18,2]) ++ ([1,1024088297514,0,1,2,4659092462,19,3,1,3955641278389,0,2,18,-8794658942625,3,6988638693,23,4,1,6988638694,0,2,19,15794610558780,7,9318184924,27,4,1,3562122430424,0,2,19,1574075391860,11,9318184924,31,5,1,4659092462,0,3,27,17787316689810,23,11647731160,15,11647731155] ++ [45,4,1,1855809593822,0,1,13,-3029066838960,47,5,1,1218138112060,0,2,45,3188357408810,15,-4240216312327,63,6,1,1215808565829,0,2,47,13977277386,31,-7266896840202,111,6,1,2329546231,0,1,47,7294851394974,127,7,1,0,0,2,111,16306823617,63,8510659960803]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,111,127],20,127,-11860061027659,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1664089325507,0,7885252475781,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,111,127]⟩] [⟨1,4595642306382,0,11075048761360,[(0, -2931552980875)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,111,127]⟩]) (HAppend.hAppend [⟨2,1026417843745,0,7247580994019,[(0, 637671481762)],[2,3,7,11,15,18,19,23,27,31,47,63,111,127]⟩] [⟨3,3957970824620,0,13110686955769,[(2, -5863105961750),(1, 1275342963524)],[3,7,11,15,19,23,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,646989666687,0,3177743481970,[(1, 7897305279390)],[5,7,13,15,23,31,45,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,9318184925,0,1264729036684,[(5, 1913014445286),(3, 11845957919085)],[7,15,23,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4202123458417,0,14478486792690,[(1, 787037695930)],[9,11,13,15,27,31,45,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3564451976655,0,15485264203604,[(9, 1913014445286),(3, 1180556543895)],[11,15,27,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,644660120455,0,3806096778804,[(9, 10672390013886),(5, 6988638696)],[13,15,31,45,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6988638693,0,1255410851756,[(13, 2550685927048),(11, 14229853351848),(7, 9318184928)],[15,31,47,63,111,127]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1024088297514,0,8255362467916,[(2, 4659092462)],[18,19,23,27,31,63,127]⟩] [⟨11,3955641278389,0,17050021410541,[(18, -8794658942625),(3, 6988638693)],[19,23,27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,6988638694,0,1255410851761,[(19, 15794610558780),(7, 9318184924)],[23,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,3562122430424,0,19031079810411,[(19, 1574075391860),(11, 9318184924)],[27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,4659092462,0,1243763120601,[(27, 17787316689810),(23, 11647731160),(15, 11647731155)],[31,63,127]⟩] (List.replicate 13 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1855809593822,0,10499515627401,[(13, -3029066838960)],[45,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨16,1218138112060,0,7311158218591,[(45, 3188357408810),(15, -4240216312327)],[47,63,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1215808565829,0,8510659960803,[(47, 13977277386),(31, -7266896840202)],[63,127]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨18,2329546231,0,16306823617,[(47, 7294851394974)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 16306823617),(63, 8510659960803)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,111]⟩
def initial : Sparse.Cells := [(19, 40, 57341182381172),(18, 10, 14501877946386),(17, 30, -212643562625474),(16, 10, -58446636003354),(15, 2, -16277640067086),(14, 20, -8998762591940),(13, 6, -86182213273164),(12, 6, -15079537438564),(11, 3, -50600178671331),(10, 1, -11217730453435),(9, 8, -14623980255272),(8, 2, -10219506389166),(7, 3, -40332215332185),(6, 1, -14004576312604),(5, 3, -11891144998345),(4, 1, -6894308729144),(3, 2, -30601766552657),(2, 1, -11222389545897),(1, 1, -14791614008534),(0, 1, -11860061027659)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,31,[]⟩,⟨2,15,[]⟩,⟨3,13,[]⟩]
def batchB003 : List Choice := [⟨5,66,[]⟩,⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩]
def batchB007 : List Choice := [⟨13,7,[]⟩,⟨15,3,[]⟩,⟨18,1,[]⟩,⟨19,0,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R00548

namespace NOTTKernel.R00548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00548

namespace NOTTKernel.R00548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00548

namespace NOTTKernel.R00548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00548

namespace NOTTKernel.R00548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00548

namespace NOTTKernel.R00548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00548

namespace NOTTKernel.R00548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00548

namespace NOTTKernel.R00548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB007))
end NOTTKernel.R00548

namespace NOTTKernel.R00548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,13,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00548
