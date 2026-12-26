import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07917
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042795811368,[],[[10526980651410000,7,5,6],[1842116344190000000000,5,6,7],[3947301934859000,12,4,6],[157894182790500000000,25,7,20,173],[53494764210000000,1,0],[53494764210000000,1,1],[53494764210000000,1,2],[53494764210000000,1,3],[53494764210000000,1,4],[53494764210000000,1,5],[53494764210000000,1,6],[53494764210000000,1,7]]⟩
def wire : List Int := ([8,1,-21829282506706,15,0,0,0,3200679467177,0,0,1,1,1,3195329990756,0,1,0,5349476421,2,1,1,3195329990756,0,1,0,5349476421,3,2,1,3189980514335,0,2,2,10698952842,1,10698952842,5,2,1,3189980514335,0,1,1,10698952842,7,3,1,3184631037914] ++ ([0,2,5,16048429263,3,16048429263,15,4,1,5283046009774,0,1,7,-8393659887440,31,5,1,1330394598494,0,1,15,19763257056400,47,5,1,3963350364122,0,1,15,6598478228260,63,6,1,10698952842,0,2,47,23715908467680,31,7918173873912,79,5,1,6593463844973,0,1,15,-6552089175995] ++ [95,6,1,2640812433693,0,2,79,23715908467680,31,-7862507011194,111,6,1,5273768199321,0,2,79,7918173873912,47,-7862507011194,127,7,1,1321116788041,0,3,111,27668559878960,95,9237869519564,63,-9172924846393,255,8,1,0,0,1,127,10568934304328]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,255],15,255,-21829282506706,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3200679467177,0,20715877359333,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨1,3195329990756,0,20710527882912,[(0, 5349476421)],[1,3,5,7,15,31,47,63,79,95,111,127,255]⟩] [⟨2,3195329990756,0,20710527882912,[(0, 5349476421)],[2,3,7,15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend [⟨3,3189980514335,0,20699828930070,[(2, 10698952842),(1, 10698952842)],[3,7,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3189980514335,0,20699828930070,[(1, 10698952842)],[5,7,15,31,47,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3184631037914,0,20683780500807,[(5, 16048429263),(3, 16048429263)],[7,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5283046009774,0,29077440388247,[(7, -8393659887440)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,1330394598494,0,9314183331847,[(15, 19763257056400)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3963350364122,0,25111917925615,[(15, 6598478228260)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,10698952842,0,1396009457935,[(47, 23715908467680),(31, 7918173873912)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,6593463844973,0,43522712291572,[(15, -6552089175995)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,2640812433693,0,19806803823892,[(79, 23715908467680),(31, -7862507011194)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5273768199321,0,38237494183288,[(79, 7918173873912),(47, -7862507011194)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1321116788041,0,10568934304328,[(111, 27668559878960),(95, 9237869519564),(63, -9172924846393)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,0,0,0,[(127, 10568934304328)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,47,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(14, 18, 74693953783908),(13, 18, -115546863693996),(12, 6, -180838905468771),(11, 6, -93951365203047),(10, 3, -110228804134845),(9, 6, -7157620334964),(8, 3, -70777101922080),(7, 3, -31282765437660),(6, 3, -90572536606860),(5, 3, -65391556944540),(4, 1, -21813234077443),(3, 2, -43626468154886),(2, 1, -21823933030285),(1, 1, -21823933030285),(0, 1, -21829282506706)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07917

namespace NOTTKernel.R07917
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07917

namespace NOTTKernel.R07917
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07917

namespace NOTTKernel.R07917
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07917

namespace NOTTKernel.R07917
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07917

namespace NOTTKernel.R07917
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07917

namespace NOTTKernel.R07917
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07917
