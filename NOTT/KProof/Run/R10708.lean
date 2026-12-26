import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10068742499000,[],[[50000000000000000,7,5,6],[25085928123750000000,1,7],[2500000000000000000000,5,6,7],[85928123750000000,1,0],[85928123750000000,1,1],[85928123750000000,1,2],[85928123750000000,1,3],[85928123750000000,1,4],[85928123750000000,1,5],[85928123750000000,1,6]]⟩
def wire : List Int := ([8,7,-21095581054209,15,0,0,0,2568742499000,0,0,1,1,0,2560149686625,0,1,0,8592812375,2,1,0,2560149686625,0,1,0,8592812375,3,2,1,2551556874250,0,2,2,17185624750,1,17185624750,5,2,1,2551556874250,0,1,1,17185624750,7,3,1,2542964061875] ++ ([0,2,5,25778437125,3,25778437125,15,4,1,6277121249500,0,1,7,-14936628750500,31,5,1,6268528437125,0,1,15,42964061875,63,6,1,17185624750,0,1,31,37508056874250,79,5,1,6268528437125,0,1,15,42964061875,95,6,1,6259935624750,0,2,79,51556874250,31,51556874250] ++ [127,7,1,8592812375,0,2,95,43759399686625,63,60149686625,207,6,1,6259935624750,0,1,79,51556874250,223,7,1,6251342812375,0,2,207,60149686625,95,60149686625,255,8,1,0,0,2,223,50010742499000,127,68742499000]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,207,223,255],15,255,-21095581054209,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2568742499000,0,22794841245500,[],[0,1,2,3,5,7,15,31,63,79,95,127,207,223,255]⟩] (HAppend.hAppend [⟨1,2560149686625,0,22786248433125,[(0, 8592812375)],[1,3,5,7,15,31,63,79,95,127,207,223,255]⟩] [⟨2,2560149686625,0,22786248433125,[(0, 8592812375)],[2,3,7,15,31,63,79,95,127,207,223,255]⟩])) (HAppend.hAppend [⟨3,2551556874250,0,22769062808375,[(2, 17185624750),(1, 17185624750)],[3,7,15,31,63,79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2551556874250,0,22769062808375,[(1, 17185624750)],[5,7,15,31,63,79,95,127,207,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2542964061875,0,22743284371250,[(5, 25778437125),(3, 25778437125)],[7,15,31,63,79,95,127,207,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6277121249500,0,37679913121750,[(7, -14936628750500)],[15,31,63,79,95,127,207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,6268528437125,0,37636949059875,[(15, 42964061875)],[31,63,95,127,223,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,17185624750,0,128892185625,[(31, 37508056874250)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,6268528437125,0,43879699059875,[(15, 42964061875)],[79,95,127,207,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,6259935624750,0,43828142185625,[(79, 51556874250),(31, 51556874250)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,8592812375,0,68742499000,[(95, 43759399686625),(63, 60149686625)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨12,6259935624750,0,50070892185625,[(79, 51556874250)],[207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6251342812375,0,50010742499000,[(207, 60149686625),(95, 60149686625)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,0,0,0,[(223, 50010742499000),(127, 68742499000)],[255]⟩])))))).toArray,[3,5,7,15,31,63,79,95,127,207,223]⟩
def initial : Sparse.Cells := [(14, 18, 180412683443238),(13, 9, -322433840769381),(12, 3, -107658395983002),(11, 9, 52131159230619),(10, 6, -215316791966004),(9, 3, -107813066605752),(8, 3, 4711104016998),(7, 3, -107813066605752),(6, 3, -107941958791377),(5, 3, -63132072539877),(4, 1, -21069802617084),(3, 2, -42139605234168),(2, 1, -21086988241834),(1, 1, -21086988241834),(0, 1, -21095581054209)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10708

namespace NOTTKernel.R10708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10708

namespace NOTTKernel.R10708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10708

namespace NOTTKernel.R10708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10708

namespace NOTTKernel.R10708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10708

namespace NOTTKernel.R10708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10708

namespace NOTTKernel.R10708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10708
