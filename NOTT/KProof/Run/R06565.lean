import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027397906472,[],[[50000000000000000,7,5,6],[1718893369619000000000,5,6,7],[3281106630381000000,27,8688],[34247383090000000,1,0],[34247383090000000,1,1],[34247383090000000,1,2],[34247383090000000,1,3],[34247383090000000,1,4],[34247383090000000,1,5],[34247383090000000,1,6],[34247383090000000,1,7]]⟩
def wire : List Int := (([8,6,-27001056146704,17,0,0,0,3308504536853,-19686639782286,0,1,1,0,3305079798544,-19686639782286,1,0,3424738309,2,1,1,3305079798544,0,1,0,3424738309,3,2,1,3301655060235,0,2,2,6849476618,1,6849476618,5,2,1,3301655060235,-19686639782286,1,1,6849476618,7,3,1,3298230321926] ++ [0,2,5,10274214927,3,10274214927,9,2,1,3301655060235,-19686639782286,1,1,6849476618,11,3,1,3298230321926,0,2,9,10274214927,3,10274214927,13,3,1,3298230321926,-19686639782286,2,9,10274214927,5,10274214927,15,4,1,3294805583617,0,3,13,13698953236,11,13698953236,7,13698953236,23,4]) ++ ([1,6256448953236,0,1,7,-11832874525240,31,5,1,6253024214927,0,2,23,17123691545,15,-14791093156550,63,6,1,6849476618,0,1,31,37477048429854,87,5,1,7815237475689,0,1,23,-7793942612265,95,6,1,7811812737380,0,2,87,20548429854,31,-9352731134718,127,7,1,1565637999071,0,2] ++ [95,43723223168163,63,-10911519657171,255,8,1,0,0,1,127,12525103992568]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,255],17,255,-27001056146704,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3308504536853,-19686639782286,24333786991791,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,255]⟩] (HAppend.hAppend [⟨1,3305079798544,-19686639782286,24330362253482,[(0, 3424738309)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,255]⟩] [⟨2,3305079798544,0,24330362253482,[(0, 3424738309)],[2,3,7,11,15,23,31,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3301655060235,0,24323512776864,[(2, 6849476618),(1, 6849476618)],[3,7,11,15,23,31,63,87,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3301655060235,-19686639782286,24323512776864,[(1, 6849476618)],[5,7,13,15,23,31,63,87,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3298230321926,0,24313238561937,[(5, 10274214927),(3, 10274214927)],[7,15,23,31,63,87,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,3301655060235,-19686639782286,24323512776864,[(1, 6849476618)],[9,11,13,15,31,63,95,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,3298230321926,0,24313238561937,[(9, 10274214927),(3, 10274214927)],[11,15,31,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3298230321926,-19686639782286,24313238561937,[(9, 10274214927),(5, 10274214927)],[13,15,31,63,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3294805583617,0,24299539608701,[(13, 13698953236),(11, 13698953236),(7, 13698953236)],[15,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6256448953236,0,39107756456796,[(7, -11832874525240)],[23,31,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6253024214927,0,39090632765251,[(23, 17123691545),(15, -14791093156550)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,6849476618,0,1613584335397,[(31, 37477048429854)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,7815237475689,0,56268875590585,[(23, -7793942612265)],[87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,7811812737380,0,56248327160731,[(87, 20548429854),(31, -9352731134718)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,1565637999071,0,12525103992568,[(95, 43723223168163),(63, -10911519657171)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,0,0,[(127, 12525103992568)],[255]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,87,95,127]⟩
def initial : Sparse.Cells := [(16, 25, 73929186886700),(15, 25, -239198412927500),(14, 14, -693092362768348),(13, 3, -139821974563065),(12, 11, -38204458284553),(11, 11, -450451991012947),(10, 3, -116440146726270),(9, 8, -215734470108912),(8, 2, -93334294998272),(7, 3, -80941523150550),(6, 1, -46677421714063),(5, 3, -80941523150550),(4, 1, -46677421714063),(3, 2, -53981563863554),(2, 1, -26997631408395),(1, 1, -46684271190681),(0, 1, -46687695928990)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,11,[]⟩,⟨7,0,[]⟩,⟨9,10,[]⟩,⟨11,0,[]⟩,⟨13,4,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06565

namespace NOTTKernel.R06565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06565

namespace NOTTKernel.R06565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06565

namespace NOTTKernel.R06565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06565

namespace NOTTKernel.R06565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06565

namespace NOTTKernel.R06565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06565

namespace NOTTKernel.R06565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06565
