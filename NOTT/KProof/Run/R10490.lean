import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038098332423,[],[[50000000000000000,7,6,7],[25000000000000000000,32,8,200,1849,9245,3],[42331480470000000,1,0],[42331480470000000,1,1],[42331480470000000,1,2],[42331480470000000,1,3],[42331480470000000,1,4],[42331480470000000,1,5],[42331480470000000,1,6],[42331480470000000,1,7],[42331480470000000,1,8]]⟩
def wire : List Int := ([9,7,-44801555404249,16,0,0,0,5038098332423,0,0,1,1,0,5033865184376,0,1,0,4233148047,2,1,0,5033865184376,0,1,0,4233148047,3,2,1,5029632036329,0,2,2,8466296094,1,8466296094,5,2,1,5029632036329,0,1,1,8466296094,7,3,1,5025398888282] ++ ([0,2,5,12699444141,3,12699444141,15,4,1,5021165740235,0,1,7,16932592188,23,4,1,5021165740235,0,1,7,16932592188,31,5,1,5016932592188,0,2,23,21165740235,15,21165740235,47,5,1,5016932592188,0,1,15,21165740235,63,6,1,6255449444141,0,2,47,-7431101111718] ++ [31,-7431101111718,127,7,1,8466296094,0,1,63,43728882036329,191,7,1,11251216296094,0,1,63,-34970367963671,255,8,1,5004233148047,0,2,191,49975865184376,127,-39966134815624,447,8,1,6246983148047,0,1,191,40033865184376,511,9,1,0,0,2,447,56222848332423,255,45038098332423]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,447,511],16,511,-44801555404249,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5038098332423,0,41433241662115,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,447,511]⟩] (HAppend.hAppend [⟨1,5033865184376,0,41429008514068,[(0, 4233148047)],[1,3,5,7,15,23,31,47,63,127,191,255,447,511]⟩] [⟨2,5033865184376,0,41429008514068,[(0, 4233148047)],[2,3,7,15,23,31,47,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5029632036329,0,41420542217974,[(2, 8466296094),(1, 8466296094)],[3,7,15,23,31,47,63,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5029632036329,0,41420542217974,[(1, 8466296094)],[5,7,15,23,31,47,63,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5025398888282,0,41407842773833,[(5, 12699444141),(3, 12699444141)],[7,15,23,31,47,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5021165740235,0,41390910181645,[(7, 16932592188)],[15,31,47,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5021165740235,0,41390910181645,[(7, 16932592188)],[23,31,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5016932592188,0,41369744441410,[(23, 21165740235),(15, 21165740235)],[31,63,127,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,5016932592188,0,41369744441410,[(15, 21165740235)],[47,63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6255449444141,0,48800845553128,[(47, -7431101111718),(31, -7431101111718)],[63,127,191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,8466296094,0,5071963516799,[(63, 43728882036329)],[127,255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,11251216296094,0,95013963516799,[(63, -34970367963671)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,5004233148047,0,45038098332423,[(191, 49975865184376),(127, -39966134815624)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨14,6246983148047,0,56222848332423,[(191, 40033865184376)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,0,0,0,[(447, 56222848332423),(255, 45038098332423)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,127,191,255,447]⟩
def initial : Sparse.Cells := [(15, 27, 122609778962382),(14, 9, -423950958671013),(13, 18, -770130667342026),(12, 9, -784255745330397),(11, 9, -75962495330397),(10, 9, -469522433657358),(9, 3, -134214174550632),(8, 6, -268428349101264),(7, 3, -134277671771337),(6, 3, -134277671771337),(5, 3, -134328469547901),(4, 1, -44788855960108),(3, 2, -89577711920216),(2, 1, -44797322256202),(1, 1, -44797322256202),(0, 1, -44801555404249)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10490

namespace NOTTKernel.R10490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10490

namespace NOTTKernel.R10490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10490

namespace NOTTKernel.R10490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10490

namespace NOTTKernel.R10490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10490

namespace NOTTKernel.R10490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10490

namespace NOTTKernel.R10490
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10490
