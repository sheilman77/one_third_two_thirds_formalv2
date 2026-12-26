import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,3,15,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003977736198,[],[[509715310404800000,0,3,4],[373306764215500000,0,4,5],[3848437062000000,7,0,1],[1524813519900000,4,4,5],[3848437062000000,7,5,6],[19242185310000000000,25,6,20,157],[5682480280000000,1,0],[5682480280000000,1,1],[5682480280000000,1,2],[5682480280000000,1,3],[5682480280000000,1,4],[5682480280000000,1,5],[5682480280000000,1,6]]⟩
def wire : List Int := (([7,1,-5646474127472,20,0,0,0,484474345569,0,0,1,1,1,3409488165,0,1,0,481064857404,2,1,1,868749803741,0,1,0,-384275458172,3,2,1,484447913757,0,2,2,768603779968,1,-962076851184,5,2,1,2841240137,0,1,1,1136496056,7,3,1,483879665729] ++ [0,2,5,-1443115276776,3,1704744084,15,4,1,484421481944,0,1,7,-2167264860,19,3,1,467521466288,0,1,3,5147932446455,23,4,1,466953218260,0,2,19,2272992112,7,5164858893924,31,5,1,467495034475,0,2,23,-2709081075,15,84632237345,47,5,1,17494695497,0,1]) ++ ([15,6067701574390,63,6,1,568248028,0,2,47,101558684814,31,2801560718682,67,3,1,483879665729,0,1,3,1704744084,71,4,1,483311417701,0,2,67,2272992112,7,2272992112,79,5,1,483853233916,0,2,71,-2709081075,15,2841240140,83,4,1,466953218260,0,2,67,5164858893924] ++ [19,2272992112,87,5,1,466384970232,0,3,83,2841240140,71,5181785341393,23,2841240140,95,6,1,466926786447,0,3,87,-3250897290,79,101558684814,31,3409488168,111,6,1,16926447469,0,2,79,6534628360837,47,3409488168,127,7,1,0,0,3,111,118485132283,95,3268487505129,63,3977736196]))
def view : Image := ⟨[0,1,2,3,5,7,15,19,23,31,47,63,67,71,79,83,87,95,111,127],20,127,-5646474127472,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,484474345569,0,1927089504047,[],[0,1,2,3,5,7,15,19,23,31,47,63,67,71,79,83,87,95,111,127]⟩] [⟨1,3409488165,0,1446024646643,[(0, 481064857404)],[1,3,5,7,15,19,23,31,47,63,67,71,79,83,87,95,111,127]⟩]) (HAppend.hAppend [⟨2,868749803741,0,3658311951415,[(0, -384275458172)],[2,3,7,15,19,23,31,47,63,67,71,79,83,87,95,111,127]⟩] [⟨3,484447913757,0,2889708171447,[(2, 768603779968),(1, -962076851184)],[3,7,15,19,23,31,47,63,67,71,79,83,87,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2841240137,0,1444888150587,[(1, 1136496056)],[5,7,15,23,31,47,63,71,79,87,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,483879665729,0,2888003427363,[(5, -1443115276776),(3, 1704744084)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,484421481944,0,2890170692223,[(7, -2167264860)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,467521466288,0,2805102365915,[(3, 5147932446455)],[19,23,31,63,83,87,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,466953218260,0,2802829373803,[(19, 2272992112),(7, 5164858893924)],[23,31,63,87,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨9,467495034475,0,2805538454878,[(23, -2709081075),(15, 84632237345)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,17494695497,0,105536421010,[(15, 6067701574390)],[47,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,568248028,0,3977736196,[(47, 101558684814),(31, 2801560718682)],[63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,483879665729,0,3369610100980,[(3, 1704744084)],[67,71,79,83,87,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,483311417701,0,3367337108868,[(67, 2272992112),(7, 2272992112)],[71,79,87,95,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,483853233916,0,3370046189943,[(71, -2709081075),(15, 2841240140)],[79,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,466953218260,0,3268077847979,[(67, 5164858893924),(19, 2272992112)],[83,87,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨16,466384970232,0,3265236607839,[(83, 2841240140),(71, 5181785341393),(23, 2841240140)],[87,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,466926786447,0,3268487505129,[(87, -3250897290),(79, 101558684814),(31, 3409488168)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,16926447469,0,118485132283,[(79, 6534628360837),(47, 3409488168)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 118485132283),(95, 3268487505129),(63, 3977736196)],[127]⟩]))))))).toArray,[1,2,3,5,7,15,19,23,31,47,63,67,71,79,83,87,95,111]⟩
def initial : Sparse.Cells := [(19, 52, 28995165360580),(18, 11, 5116645853411),(17, 30, -77095335607872),(16, 14, -9167950657799),(15, 4, -2145725700706),(14, 8, -47373601936831),(13, 5, -29368467967748),(12, 2, -11386222438760),(11, 11, 1572138407902),(10, 3, 202992439042),(9, 8, -21348015835038),(8, 5, -3588254857570),(7, 2, -1093767034018),(6, 3, -18000112284128),(5, 3, -17993610489548),(4, 1, -5164272774012),(3, 2, -11389631926928),(2, 1, -6030749585644),(1, 1, -5165409270068),(0, 1, -5646474127472)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,61,[51]⟩,⟨2,31,[]⟩]
def batchB002 : List Choice := [⟨3,23,[]⟩,⟨5,18,[12]⟩,⟨7,12,[]⟩,⟨15,5,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨67,8,[]⟩,⟨71,4,[]⟩,⟨79,1,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R07578

namespace NOTTKernel.R07578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07578

namespace NOTTKernel.R07578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07578

namespace NOTTKernel.R07578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07578

namespace NOTTKernel.R07578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07578

namespace NOTTKernel.R07578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07578

namespace NOTTKernel.R07578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R07578

namespace NOTTKernel.R07578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,3,15,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07578
