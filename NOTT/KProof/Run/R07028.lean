import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,21,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006617083200,[],[[813674321503100000,0,5,6],[93162839248450000000,25,7,20,173],[8271354000000000,1,0],[8271354000000000,1,1],[8271354000000000,1,2],[8271354000000000,1,3],[8271354000000000,1,4],[8271354000000000,1,5],[8271354000000000,1,6],[8271354000000000,1,7]]⟩
def wire : List Int := (([8,1,-18871178518397,20,0,0,0,1869873868169,0,0,1,1,1,1869046732769,0,1,0,827135400,2,1,1,1869046732769,0,1,0,827135400,3,2,1,1868219597369,0,2,2,1654270800,1,1654270800,5,2,1,1868219597369,0,1,1,1654270800,7,3,1,1867392461969] ++ [0,2,5,2481406200,3,2481406200,11,3,1,1867392461969,0,1,3,2481406200,15,4,1,1866565326569,0,2,11,3308541600,7,3308541600,21,3,1,1867392461969,0,1,5,2481406200,23,4,1,1866565326569,0,2,21,3308541600,7,3308541600,31,5,1,1865738191169,0,2]) ++ ([23,4135677000,15,4135677000,43,4,1,1866565326569,0,1,11,3308541600,47,5,1,1865738191169,0,2,43,4135677000,15,4135677000,63,6,1,1864911055769,0,2,47,4962812400,31,4962812400,85,4,1,1866565326569,0,1,21,8140051756631,87,5,1,1865738191169,0,2,85,4135677000] ++ [23,8140878892031,95,6,1,1864911055769,0,2,87,4962812400,31,8141706027431,127,7,1,1864083920369,0,2,95,5789947800,63,5789947800,223,7,1,827135400,0,1,95,13048587442583,255,8,1,0,0,2,223,6617083200,127,14912671362952]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,223,255],20,255,-18871178518397,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1869873868169,0,14935831154152,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,223,255]⟩] [⟨1,1869046732769,0,14935004018752,[(0, 827135400)],[1,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,1869046732769,0,14935004018752,[(0, 827135400)],[2,3,7,11,15,23,31,43,47,63,87,95,127,223,255]⟩] [⟨3,1868219597369,0,14933349747952,[(2, 1654270800),(1, 1654270800)],[3,7,11,15,23,31,43,47,63,87,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1868219597369,0,14933349747952,[(1, 1654270800)],[5,7,15,21,23,31,47,63,85,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1867392461969,0,14930868341752,[(5, 2481406200),(3, 2481406200)],[7,15,23,31,47,63,87,95,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1867392461969,0,14930868341752,[(3, 2481406200)],[11,15,31,43,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,1866565326569,0,14927559800152,[(11, 3308541600),(7, 3308541600)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1867392461969,0,14930868341752,[(5, 2481406200)],[21,23,31,63,85,87,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,1866565326569,0,14927559800152,[(21, 3308541600),(7, 3308541600)],[23,31,63,87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1865738191169,0,14923424123152,[(23, 4135677000),(15, 4135677000)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,1866565326569,0,14927559800152,[(11, 3308541600)],[43,47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1865738191169,0,14923424123152,[(43, 4135677000),(15, 4135677000)],[47,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1864911055769,0,14918461310752,[(47, 4962812400),(31, 4962812400)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨14,1866565326569,0,13064303015183,[(21, 8140051756631)],[85,87,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1865738191169,0,13060167338183,[(85, 4135677000),(23, 8140878892031)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,1864911055769,0,13055204525783,[(87, 4962812400),(31, 8141706027431)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1864083920369,0,14912671362952,[(95, 5789947800),(63, 5789947800)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨18,827135400,0,6617083200,[(95, 13048587442583)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 6617083200),(127, 14912671362952)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,223]⟩
def initial : Sparse.Cells := [(19, 44, 28587931004522),(18, 14, 32641307756638),(17, 30, -451526156805476),(16, 14, -150038916439524),(15, 5, -53610141361830),(14, 1, -10726163949366),(13, 16, -301660938799952),(12, 7, -132011400411779),(11, 2, -37725814328794),(10, 9, -169728943386573),(9, 4, -75451628657588),(8, 1, -18866215705997),(7, 5, -94314535821985),(6, 2, -37732431411994),(5, 3, -56598647117991),(4, 1, -18868697112197),(3, 2, -37737394224394),(2, 1, -18870351382997),(1, 1, -18870351382997),(0, 1, -18871178518397)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨11,6,[]⟩,⟨15,4,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07028

namespace NOTTKernel.R07028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07028

namespace NOTTKernel.R07028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07028

namespace NOTTKernel.R07028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07028

namespace NOTTKernel.R07028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07028

namespace NOTTKernel.R07028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07028

namespace NOTTKernel.R07028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,21,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07028
