import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007496665664,[],[[250000000000000000,2,4,5],[250000000000000000000,25,7,20,173],[9370832080000000,1,0],[9370832080000000,1,1],[9370832080000000,1,2],[9370832080000000,1,3],[9370832080000000,1,4],[9370832080000000,1,5],[9370832080000000,1,6],[9370832080000000,1,7]]⟩
def wire : List Int := ([8,1,-39970680470799,15,0,0,0,5007496665664,0,0,1,1,1,5006559582456,0,1,0,937083208,2,1,1,5006559582456,0,1,0,937083208,3,2,1,5005622499248,0,2,2,1874166416,1,1874166416,5,2,1,5005622499248,0,1,1,1874166416,7,3,1,5004685416040] ++ ([0,2,5,2811249624,3,2811249624,15,4,1,5003748332832,0,1,7,3748332832,23,4,1,3748332832,0,1,7,20003748332832,31,5,1,2811249624,0,2,23,4685416040,15,25004685416040,47,5,1,10002811249624,0,1,15,-24995314583960,63,6,1,5001874166416,0,2,47,30005622499248] ++ [31,-29994377500752,111,6,1,10001874166416,0,1,47,5622499248,127,7,1,5000937083208,0,2,111,35006559582456,63,6559582456,239,7,1,5000937083208,0,1,111,35006559582456,255,8,1,0,0,2,239,40007496665664,127,40007496665664]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,239,255],15,255,-39970680470799,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5007496665664,0,30033734995488,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,239,255]⟩] (HAppend.hAppend [⟨1,5006559582456,0,30032797912280,[(0, 937083208)],[1,3,5,7,15,23,31,47,63,111,127,239,255]⟩] [⟨2,5006559582456,0,30032797912280,[(0, 937083208)],[2,3,7,15,23,31,47,63,111,127,239,255]⟩])) (HAppend.hAppend [⟨3,5005622499248,0,30030923745864,[(2, 1874166416),(1, 1874166416)],[3,7,15,23,31,47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5005622499248,0,30030923745864,[(1, 1874166416)],[5,7,15,23,31,47,63,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5004685416040,0,30028112496240,[(5, 2811249624),(3, 2811249624)],[7,15,23,31,47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5003748332832,0,35024364163408,[(7, 3748332832)],[15,31,47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,3748332832,0,10024364163408,[(7, 20003748332832)],[23,31,63,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2811249624,0,10019678747368,[(23, 4685416040),(15, 25004685416040)],[31,63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,10002811249624,0,70019678747368,[(15, -24995314583960)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,5001874166416,0,40014056248120,[(47, 30005622499248),(31, -29994377500752)],[63,127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,10001874166416,0,75014056248120,[(47, 5622499248)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5000937083208,0,40007496665664,[(111, 35006559582456),(63, 6559582456)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨13,5000937083208,0,40007496665664,[(111, 35006559582456)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,0,0,0,[(239, 40007496665664),(127, 40007496665664)],[255]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,111,127,239]⟩
def initial : Sparse.Cells := [(14, 15, 30945817870335),(13, 3, -89833326422925),(12, 12, -479333305691700),(11, 3, -194853005170293),(10, 9, -389559015510879),(9, 3, -194869872668037),(8, 6, -104739745336074),(7, 3, -59883928916157),(6, 3, -119883928916157),(5, 3, -119895173914653),(4, 1, -39967869221175),(3, 2, -79935738442350),(2, 1, -39969743387591),(1, 1, -39969743387591),(0, 1, -39970680470799)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,9,[]⟩,⟨2,8,[]⟩,⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,2,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07828

namespace NOTTKernel.R07828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07828

namespace NOTTKernel.R07828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07828

namespace NOTTKernel.R07828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07828

namespace NOTTKernel.R07828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07828

namespace NOTTKernel.R07828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07828

namespace NOTTKernel.R07828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07828
