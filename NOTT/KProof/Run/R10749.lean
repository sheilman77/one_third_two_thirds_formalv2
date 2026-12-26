import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003033332336,[],[[909090909090900000,0,5,6],[9094700756330000000,1,7],[3791665420000000,1,0],[3791665420000000,1,1],[3791665420000000,1,2],[3791665420000000,1,3],[3791665420000000,1,4],[3791665420000000,1,5],[3791665420000000,1,6]]⟩
def wire : List Int := ([8,7,-11560502610221,13,0,0,0,912124241427,0,0,1,1,0,911745074885,0,1,0,379166542,2,1,0,911745074885,0,1,0,379166542,3,2,1,911365908343,0,2,2,758333084,1,758333084,5,2,1,911365908343,0,1,1,758333084,7,3,1,910986741801] ++ ([0,2,5,1137499626,3,1137499626,15,4,1,910607575259,0,1,7,1516666168,31,5,1,910228408717,0,1,15,1895832710,63,6,1,909849242175,0,1,31,2274999252,95,6,1,909849242175,0,1,31,9093184090161,127,7,1,909470075633,0,2,95,2654165794,63,2654165794] ++ [223,7,1,379166542,0,1,95,6366290529431,255,8,1,0,0,2,223,3033332336,127,7275760605064]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,223,255],13,255,-11560502610221,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,912124241427,0,7286377268240,[],[0,1,2,3,5,7,15,31,63,95,127,223,255]⟩] [⟨1,911745074885,0,7285998101698,[(0, 379166542)],[1,3,5,7,15,31,63,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,911745074885,0,7285998101698,[(0, 379166542)],[2,3,7,15,31,63,95,127,223,255]⟩] (HAppend.hAppend [⟨3,911365908343,0,7285239768614,[(2, 758333084),(1, 758333084)],[3,7,15,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,911365908343,0,7285239768614,[(1, 758333084)],[5,7,15,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,910986741801,0,7284102268988,[(5, 1137499626),(3, 1137499626)],[7,15,31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,910607575259,0,7282585602820,[(7, 1516666168)],[15,31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,910228408717,0,7280689770110,[(15, 1895832710)],[31,63,95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,909849242175,0,7278414770858,[(31, 2274999252)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,909849242175,0,6369323861767,[(31, 9093184090161)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,909470075633,0,7275760605064,[(95, 2654165794),(63, 2654165794)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨11,379166542,0,3033332336,[(95, 6366290529431)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,0,0,0,[(223, 3033332336),(127, 7275760605064)],[255]⟩])))))).toArray,[3,5,7,15,31,63,95,127,223]⟩
def initial : Sparse.Cells := [(12, 9, 13351053740352),(11, 3, 11713978522503),(10, 6, -42026588409543),(9, 3, -7384893065790),(8, 3, -34657620338517),(7, 3, -34664445336273),(6, 3, -34670132834403),(5, 3, -34674682832907),(4, 1, -11559365110595),(3, 2, -23118730221190),(2, 1, -11560123443679),(1, 1, -11560123443679),(0, 1, -11560502610221)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,21,[]⟩,⟨5,21,[]⟩,⟨7,15,[]⟩,⟨15,10,[]⟩,⟨31,4,[]⟩,⟨63,4,[1]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10749

namespace NOTTKernel.R10749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10749

namespace NOTTKernel.R10749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10749

namespace NOTTKernel.R10749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10749

namespace NOTTKernel.R10749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10749

namespace NOTTKernel.R10749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10749

namespace NOTTKernel.R10749
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10749
