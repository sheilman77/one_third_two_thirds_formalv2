import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10063385784712,[],[[50000000000000000,7,5,6],[25079232230890000000,1,7],[2500000000000000000000,5,6,7],[79232230890000000,1,0],[79232230890000000,1,1],[79232230890000000,1,2],[79232230890000000,1,3],[79232230890000000,1,4],[79232230890000000,1,5],[79232230890000000,1,6]]⟩
def wire : List Int := ([8,7,-21064190708476,14,0,0,0,2563385784712,0,0,1,1,0,2555462561623,0,1,0,7923223089,2,1,0,2555462561623,0,1,0,7923223089,3,2,1,2547539338534,0,2,2,15846446178,1,15846446178,5,2,1,2547539338534,0,1,1,15846446178,7,3,1,2539616115445] ++ ([0,2,5,23769669267,3,23769669267,15,4,1,6274442892356,0,1,7,-14939307107644,31,5,1,6266519669267,0,1,15,39616115445,63,6,1,15846446178,0,1,31,37504039338534,79,5,1,6266519669267,0,1,15,39616115445,95,6,1,6258596446178,0,2,79,47539338534,31,47539338534] ++ [127,7,1,7923223089,0,2,95,43754712561623,63,55462561623,223,7,1,6250673223089,0,1,95,55462561623,255,8,1,0,0,2,223,50005385784712,127,63385784712]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,223,255],14,255,-21064190708476,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2563385784712,0,22770736031204,[],[0,1,2,3,5,7,15,31,63,79,95,127,223,255]⟩] (HAppend.hAppend [⟨1,2555462561623,0,22762812808115,[(0, 7923223089)],[1,3,5,7,15,31,63,79,95,127,223,255]⟩] [⟨2,2555462561623,0,22762812808115,[(0, 7923223089)],[2,3,7,15,31,63,79,95,127,223,255]⟩])) (HAppend.hAppend [⟨3,2547539338534,0,22746966361937,[(2, 15846446178),(1, 15846446178)],[3,7,15,31,63,79,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2547539338534,0,22746966361937,[(1, 15846446178)],[5,7,15,31,63,79,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2539616115445,0,22723196692670,[(5, 23769669267),(3, 23769669267)],[7,15,31,63,79,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,6274442892356,0,37662503800314,[(7, -14939307107644)],[15,31,63,79,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6266519669267,0,37622887684869,[(15, 39616115445)],[31,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,15846446178,0,118848346335,[(31, 37504039338534)],[63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,6266519669267,0,43865637684869,[(15, 39616115445)],[79,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6258596446178,0,43818098346335,[(79, 47539338534),(31, 47539338534)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,7923223089,0,63385784712,[(95, 43754712561623),(63, 55462561623)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨12,6250673223089,0,50005385784712,[(95, 55462561623)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,0,0,0,[(223, 50005385784712),(127, 63385784712)],[255]⟩])))))).toArray,[3,5,7,15,31,63,79,95,127,223]⟩
def initial : Sparse.Cells := [(13, 15, 137967679840920),(12, 6, -214880042771904),(11, 9, 52244935842144),(10, 6, -215212818141642),(9, 3, -107749027086423),(8, 3, 4763090929179),(7, 3, -107749027086423),(6, 3, -107867875432758),(5, 3, -63049954109826),(4, 1, -21040421039209),(3, 2, -42080842078418),(2, 1, -21056267485387),(1, 1, -21056267485387),(0, 1, -21064190708476)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10709

namespace NOTTKernel.R10709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10709

namespace NOTTKernel.R10709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10709

namespace NOTTKernel.R10709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10709

namespace NOTTKernel.R10709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10709

namespace NOTTKernel.R10709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10709

namespace NOTTKernel.R10709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10709
