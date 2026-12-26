import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003641321682,[],[[707055921384100000,0,3,4],[110146973559600000,0,6,7],[6093236835210000,7,3,4],[30466184176050000,2,6,7],[3046618417605000000,32,8,200,1849,9245,3],[4045912980000000,1,0],[4045912980000000,1,1],[4045912980000000,1,2],[4045912980000000,1,3],[4045912980000000,1,4],[4045912980000000,1,5],[4045912980000000,1,6],[4045912980000000,1,7],[4045912980000000,1,8]]⟩
def wire : List Int := ([9,7,-7775379159063,16,0,0,0,612965005202,0,0,1,1,0,612560413904,0,1,0,404591298,2,1,0,612560413904,0,1,0,404591298,3,2,1,612155822606,0,2,2,809182596,1,809182596,5,2,1,612155822606,0,1,1,809182596,7,3,1,763198632848] ++ ([0,2,5,-453128430726,3,-453128430726,15,4,1,2022956490,0,1,7,3044702705432,23,4,1,1372117725071,0,1,7,4634882844949,31,5,1,610942048713,0,2,23,3805878381790,15,-3044595461115,47,5,1,1618365192,0,1,15,2022956490,63,6,1,610537457415,0,2,47,-3653514553338] ++ [31,2427547788,95,6,1,1213773894,0,1,31,3658369648914,127,7,1,809182596,0,2,95,2832139086,63,4268097923733,191,7,1,1219456549638,0,1,63,-3160963909965,255,8,1,609728274819,0,2,191,4877826198552,127,-4871352737784,511,9,1,0,0,1,255,5487554473371]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,511],16,511,-7775379159063,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,612965005202,0,3825596111072,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,511]⟩] (HAppend.hAppend [⟨1,612560413904,0,3825191519774,[(0, 404591298)],[1,3,5,7,15,23,31,47,63,95,127,191,255,511]⟩] [⟨2,612560413904,0,3825191519774,[(0, 404591298)],[2,3,7,15,23,31,47,63,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,612155822606,0,3824382337178,[(2, 809182596),(1, 809182596)],[3,7,15,23,31,47,63,95,127,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,612155822606,0,3824382337178,[(1, 809182596)],[5,7,15,23,31,47,63,95,127,191,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,763198632848,0,4277510767904,[(5, -453128430726),(3, -453128430726)],[7,15,23,31,47,63,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,2022956490,0,1232808062472,[(7, 3044702705432)],[15,31,47,63,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1372117725071,0,8083281905377,[(7, 4634882844949)],[23,31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,610942048713,0,4277403523587,[(23, 3805878381790),(15, -3044595461115)],[31,63,95,127,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1618365192,0,1230785105982,[(15, 2022956490)],[47,63,127,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,610537457415,0,4884299659320,[(47, -3653514553338),(31, 2427547788)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,1213773894,0,619033874673,[(31, 3658369648914)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,809182596,0,616201735587,[(95, 2832139086),(63, 4268097923733)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,1219456549638,0,10365380671923,[(63, -3160963909965)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,609728274819,0,5487554473371,[(191, 4877826198552),(127, -4871352737784)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨15,0,0,0,[(255, 5487554473371)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,95,127,191,255]⟩
def initial : Sparse.Cells := [(15, 24, 9364030816008),(14, 24, -122337276544896),(13, 9, -78977515507092),(12, 15, -14189905758012),(11, 6, -2090939588718),(10, 9, -50528840317407),(9, 3, -15541704461919),(8, 6, -24041157482202),(7, 3, -10777232912838),(6, 3, -15547773331389),(5, 3, -24681881447685),(4, 1, -7774165385169),(3, 2, -15548330770338),(2, 1, -7774974567765),(1, 1, -7774974567765),(0, 1, -7775379159063)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,57,[]⟩]
def batchB001 : List Choice := [⟨5,55,[]⟩]
def batchB002 : List Choice := [⟨7,41,[]⟩,⟨15,51,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def batchB006 : List Choice := [⟨47,13,[]⟩,⟨63,2,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R10403

namespace NOTTKernel.R10403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10403

namespace NOTTKernel.R10403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10403

namespace NOTTKernel.R10403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10403

namespace NOTTKernel.R10403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10403

namespace NOTTKernel.R10403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10403

namespace NOTTKernel.R10403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10403

namespace NOTTKernel.R10403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10403

namespace NOTTKernel.R10403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB006))
end NOTTKernel.R10403

namespace NOTTKernel.R10403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10403
