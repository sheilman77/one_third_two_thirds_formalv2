import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002469163272,[],[[300270153787900000,0,3,4],[659553668099800000,0,4,5],[4020704265320000000,1,7],[3086454090000000,1,0],[3086454090000000,1,1],[3086454090000000,1,2],[3086454090000000,1,3],[3086454090000000,1,4],[3086454090000000,1,5],[3086454090000000,1,6]]⟩
def wire : List Int := (([8,7,-6977891671727,21,0,0,0,404230944395,0,0,1,1,0,403922298986,0,1,0,308645409,2,1,0,403922298986,0,1,0,308645409,3,2,1,403613653577,0,2,2,617290818,1,617290818,5,2,1,403613653577,0,1,1,617290818,7,3,1,403305008168] ++ [0,2,5,925936227,3,925936227,11,3,1,403305008168,0,1,3,925936227,15,4,1,402996362759,0,2,11,1234581636,7,1234581636,21,3,1,403305008168,0,1,5,3003627474106,23,4,1,402996362759,0,2,21,1234581636,7,3003936119515,31,5,1,402687717350,0,2]) ++ ([23,1543227045,15,1543227045,37,3,1,403305008168,0,1,5,6596462617225,39,4,1,402996362759,0,2,37,1234581636,7,6596771262634,47,5,1,402687717350,0,2,39,1543227045,15,6597079908043,53,4,1,402996362759,0,2,37,3003936119515,21,1234581636,55,5,1,402687717350,0,3] ++ ([53,1543227045,39,3004244764924,23,1543227045,63,6,1,402379071941,0,3,55,1851872454,47,1851872454,31,1851872454,95,6,1,402379071941,0,1,31,1851872454,127,7,1,402070426532,0,2,95,2160517863,63,2160517863,191,7,1,308645409,0,1,63,2814492985724,255,8,1,0] ++ [0,2,191,2469163272,127,3216563412256])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,191,255],21,255,-6977891671727,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,404230944395,0,2823443702585,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,191,255]⟩] [⟨1,403922298986,0,2823135057176,[(0, 308645409)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,191,255]⟩]) (HAppend.hAppend [⟨2,403922298986,0,2823135057176,[(0, 308645409)],[2,3,7,11,15,23,31,39,47,55,63,95,127,191,255]⟩] [⟨3,403613653577,0,2822517766358,[(2, 617290818),(1, 617290818)],[3,7,11,15,23,31,39,47,55,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,403613653577,0,2822517766358,[(1, 617290818)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,403305008168,0,2821591830131,[(5, 925936227),(3, 925936227)],[7,15,23,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,403305008168,0,2821591830131,[(3, 925936227)],[11,15,31,47,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,402996362759,0,2820357248495,[(11, 1234581636),(7, 1234581636)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,403305008168,0,2821591830131,[(5, 3003627474106)],[21,23,31,53,55,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,402996362759,0,2820357248495,[(21, 1234581636),(7, 3003936119515)],[23,31,55,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,402687717350,0,2818814021450,[(23, 1543227045),(15, 1543227045)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,403305008168,0,2821591830131,[(5, 6596462617225)],[37,39,47,53,55,63,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨12,402996362759,0,2820357248495,[(37, 1234581636),(7, 6596771262634)],[39,47,55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,402687717350,0,2818814021450,[(39, 1543227045),(15, 6597079908043)],[47,63,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,402996362759,0,2820357248495,[(37, 3003936119515),(21, 1234581636)],[53,55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,402687717350,0,2818814021450,[(53, 1543227045),(39, 3004244764924),(23, 1543227045)],[55,63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,402379071941,0,2816962148996,[(55, 1851872454),(47, 1851872454),(31, 1851872454)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,402379071941,0,3218723930119,[(31, 1851872454)],[95,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,402070426532,0,3216563412256,[(95, 2160517863),(63, 2160517863)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,308645409,0,2469163272,[(63, 2814492985724)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(191, 2469163272),(127, 3216563412256)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,191]⟩
def initial : Sparse.Cells := [(20, 65, 25587544187393),(19, 28, 17981655356686),(18, 37, -111476093994381),(17, 9, -50731884911726),(16, 28, -60824148243586),(15, 10, -6727921122140),(14, 2, -1348670678518),(13, 9, -3399527786346),(12, 4, -1517074146556),(11, 1, -380503118275),(10, 9, -50748551763812),(9, 4, -15888414719032),(8, 1, -3973338261394),(7, 5, -34874026088185),(6, 2, -13952079598546),(5, 3, -20928119397819),(4, 1, -6976965735500),(3, 2, -13953931471000),(2, 1, -6977583026318),(1, 1, -6977583026318),(0, 1, -6977891671727)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,73,[68]⟩]
def batchB001 : List Choice := [⟨5,35,[]⟩,⟨7,22,[]⟩,⟨11,29,[21]⟩]
def batchB004 : List Choice := [⟨15,11,[5]⟩,⟨21,13,[]⟩,⟨23,8,[]⟩,⟨31,5,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R08426

namespace NOTTKernel.R08426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08426

namespace NOTTKernel.R08426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08426

namespace NOTTKernel.R08426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08426

namespace NOTTKernel.R08426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08426

namespace NOTTKernel.R08426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08426

namespace NOTTKernel.R08426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08426

namespace NOTTKernel.R08426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R08426

namespace NOTTKernel.R08426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08426
