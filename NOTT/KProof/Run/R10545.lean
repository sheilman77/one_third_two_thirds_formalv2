import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10545
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029837065696,[],[[50000000000000000,7,4,5],[26725691652100000000,1,7],[2331160468002000000000,5,5,7],[37296332120000000,1,0],[37296332120000000,1,1],[37296332120000000,1,2],[37296332120000000,1,3],[37296332120000000,1,4],[37296332120000000,1,5],[37296332120000000,1,6]]⟩
def wire : List Int := ([8,7,-22447933234510,16,0,0,0,2698676597694,0,0,1,1,0,2694946964482,0,1,0,3729633212,2,1,0,2694946964482,0,1,0,3729633212,3,2,1,2691217331270,0,2,2,7459266424,1,7459266424,5,2,1,2691217331270,0,1,1,7459266424,7,3,1,6261398166060] ++ ([0,2,5,-10710542504370,3,-10710542504370,15,4,1,6257668532848,0,1,7,14918532848,31,5,1,11188899636,0,1,15,31232398166060,39,4,1,6595347596844,0,1,7,-1335797723136,47,5,1,6591617963632,0,2,39,18648166060,15,-1669747153920,63,6,1,345138330420,0,2,47,37478877799272] ++ [31,-2003696584704,95,6,1,7459266424,0,1,31,22377799272,127,7,1,341408697208,0,2,95,-2337646015488,63,26107432484,175,6,1,6250209266424,0,1,47,2048452183248,191,7,1,3729633212,0,2,175,43725357432484,63,2389860880456,255,8,1,0,0,2,191,29837065696,127,2731269577664]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,175,191,255],16,255,-22447933234510,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2698676597694,0,20963964455622,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,175,191,255]⟩] (HAppend.hAppend [⟨1,2694946964482,0,20960234822410,[(0, 3729633212)],[1,3,5,7,15,31,39,47,63,95,127,175,191,255]⟩] [⟨2,2694946964482,0,20960234822410,[(0, 3729633212)],[2,3,7,15,31,39,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2691217331270,0,20952775555986,[(2, 7459266424),(1, 7459266424)],[3,7,15,31,39,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2691217331270,0,20952775555986,[(1, 7459266424)],[5,7,15,31,39,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6261398166060,0,31663318060356,[(5, -10710542504370),(3, -10710542504370)],[7,15,31,39,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6257668532848,0,31648399527508,[(7, 14918532848)],[15,31,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,11188899636,0,416001361448,[(15, 31232398166060)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6595347596844,0,39917223911484,[(7, -1335797723136)],[39,47,63,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,6591617963632,0,39898575745424,[(39, 18648166060),(15, -1669747153920)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,345138330420,0,2419697946152,[(47, 37478877799272),(31, -2003696584704)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,7459266424,0,393623562176,[(31, 22377799272)],[95,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,341408697208,0,2731269577664,[(95, -2337646015488),(63, 26107432484)],[127,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,6250209266424,0,43755194498180,[(47, 2048452183248)],[175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,3729633212,0,29837065696,[(175, 43725357432484),(63, 2389860880456)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,0,0,0,[(191, 29837065696),(127, 2731269577664)],[255]⟩])))))).toArray,[3,5,7,15,31,39,47,63,95,127,175,191]⟩
def initial : Sparse.Cells := [(15, 27, 119889214889904),(14, 15, 93714561099192),(13, 6, -195508942470420),(12, 12, -7048137126696),(11, 3, -5632777023192),(10, 9, 5362611050604),(9, 6, -207799655569908),(8, 3, -103449253687140),(7, 3, -5699910421008),(6, 3, -99397104919188),(5, 3, -99441860517732),(4, 1, -22436744334874),(3, 2, -44873488669748),(2, 1, -22444203601298),(1, 1, -22444203601298),(0, 1, -22447933234510)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,5,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10545

namespace NOTTKernel.R10545
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10545

namespace NOTTKernel.R10545
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10545

namespace NOTTKernel.R10545
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10545

namespace NOTTKernel.R10545
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10545

namespace NOTTKernel.R10545
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10545

namespace NOTTKernel.R10545
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10545
