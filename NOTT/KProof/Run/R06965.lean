import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,31,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003932437752,[],[[894244604316500000,0,3,4],[52877697841750000000,25,7,20,173],[4915547190000000,1,0],[4915547190000000,1,1],[4915547190000000,1,2],[4915547190000000,1,3],[4915547190000000,1,4],[4915547190000000,1,5],[4915547190000000,1,6],[4915547190000000,1,7]]⟩
def wire : List Int := (([8,1,-12154980066458,18,0,0,0,1061486394587,0,0,1,1,1,1060994839868,0,1,0,491554719,2,1,1,1060994839868,0,1,0,491554719,3,2,1,1060503285149,0,2,2,983109438,1,983109438,5,2,1,1060503285149,0,1,1,983109438,7,3,1,1060011730430] ++ [0,2,5,1474664157,3,1474664157,11,3,1,1060011730430,0,1,3,1474664157,15,4,1,1059520175711,0,2,11,1966218876,7,1966218876,21,3,1,1060011730430,0,1,5,8943920707322,23,4,1,1059520175711,0,2,21,1966218876,7,8944412262041,31,5,1,1059028620992,0,2]) ++ ([23,2457773595,15,2457773595,39,4,1,1059520175711,0,1,7,1966218876,47,5,1,1059028620992,0,2,39,2457773595,15,2457773595,55,5,1,1059028620992,0,2,39,8944903816760,23,2457773595,63,6,1,1058537066273,0,3,55,2949328314,47,2949328314,31,2949328314,95,6,1,1058537066273] ++ [0,1,31,2949328314,127,7,1,1058045511554,0,2,95,3440883033,63,3440883033,255,8,1,0,0,1,127,8464364092432]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,255],18,255,-12154980066458,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1061486394587,0,8478127624564,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,255]⟩] [⟨1,1060994839868,0,8477636069845,[(0, 491554719)],[1,3,5,7,11,15,21,23,31,39,47,55,63,95,127,255]⟩]) (HAppend.hAppend [⟨2,1060994839868,0,8477636069845,[(0, 491554719)],[2,3,7,11,15,23,31,39,47,55,63,95,127,255]⟩] [⟨3,1060503285149,0,8476652960407,[(2, 983109438),(1, 983109438)],[3,7,11,15,23,31,39,47,55,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1060503285149,0,8476652960407,[(1, 983109438)],[5,7,15,21,23,31,39,47,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1060011730430,0,8475178296250,[(5, 1474664157),(3, 1474664157)],[7,15,23,31,39,47,55,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1060011730430,0,8475178296250,[(3, 1474664157)],[11,15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1059520175711,0,8473212077374,[(11, 1966218876),(7, 1966218876)],[15,31,47,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1060011730430,0,8475178296250,[(5, 8943920707322)],[21,23,31,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1059520175711,0,8473212077374,[(21, 1966218876),(7, 8944412262041)],[23,31,55,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1059028620992,0,8470754303779,[(23, 2457773595),(15, 2457773595)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1059520175711,0,8473212077374,[(7, 1966218876)],[39,47,55,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1059028620992,0,8470754303779,[(39, 2457773595),(15, 2457773595)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1059028620992,0,8470754303779,[(39, 8944903816760),(23, 2457773595)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1058537066273,0,8467804975465,[(55, 2949328314),(47, 2949328314),(31, 2949328314)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,1058537066273,0,8467804975465,[(31, 2949328314)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,1058045511554,0,8464364092432,[(95, 3440883033),(63, 3440883033)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(127, 8464364092432)],[255]⟩])))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127]⟩
def initial : Sparse.Cells := [(17, 33, 12800560064973),(16, 33, -266523454985283),(15, 9, -73532132583571),(14, 24, -193104871541801),(13, 7, -22436124917556),(12, 8, -97180853965384),(11, 3, -36450193557804),(10, 9, -73558676538397),(9, 4, -12830473904412),(8, 1, -3209584694979),(7, 5, -60750322596340),(6, 2, -24304061476288),(5, 3, -36456092214432),(4, 1, -12153505402301),(3, 2, -24307010804602),(2, 1, -12154488511739),(1, 1, -12154488511739),(0, 1, -12154980066458)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,31,[]⟩,⟨2,24,[]⟩,⟨3,16,[]⟩,⟨5,14,[]⟩]
def batchB004 : List Choice := [⟨7,8,[]⟩,⟨11,5,[]⟩,⟨15,3,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R06965

namespace NOTTKernel.R06965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06965

namespace NOTTKernel.R06965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06965

namespace NOTTKernel.R06965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06965

namespace NOTTKernel.R06965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06965

namespace NOTTKernel.R06965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06965

namespace NOTTKernel.R06965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R06965

namespace NOTTKernel.R06965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,31,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06965
