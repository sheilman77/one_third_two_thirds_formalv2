import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,31,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006855651018,[],[[31264700259510000,7,6,7],[32148774396610000,7,7,8],[36586525343880000000,32,8,100,953,9530,5],[7617390020000000,1,0],[7617390020000000,1,1],[7617390020000000,1,2],[7617390020000000,1,3],[7617390020000000,1,4],[7617390020000000,1,5],[7617390020000000,1,6],[7617390020000000,1,7],[7617390020000000,1,8]]⟩
def wire : List Int := (([9,7,-32797940695031,23,0,0,0,3665508185404,0,0,1,1,0,3664746446402,0,1,0,761739002,2,1,0,3664746446402,0,1,0,761739002,3,2,1,3663984707400,0,2,2,1523478004,1,1523478004,5,2,1,3663984707400,0,1,1,1523478004,7,3,1,3663222968398] ++ [0,2,5,2285217006,3,2285217006,11,3,1,3663222968398,0,1,3,2285217006,15,4,1,3662461229396,0,2,11,3046956008,7,3046956008,21,3,1,3663222968398,0,1,5,2285217006,23,4,1,3662461229396,0,2,21,3046956008,7,3046956008,31,5,1,5237841402973,0,2]) ++ ([23,-7876900867885,15,-7876900867885,47,5,1,3661699490394,0,1,15,3808695010,63,6,1,5237079663971,0,2,47,-9452281041462,31,4570434012,127,7,1,1332763774068,0,1,63,27330211229321,159,6,1,4349614462634,0,1,31,5329361642034,191,7,1,4348852723632,0,2,159,5332173014,63,6217588582373] ++ ([255,8,1,444536833729,0,2,191,31234527119224,127,7105815522712,287,6,1,4793304569244,0,1,31,2667221002374,319,7,1,4792542830242,0,2,287,5332173014,63,3111757836103,383,8,1,888226940339,0,2,319,31234527119224,127,3556294669832,415,7,1,3905077628905,0,2,287,6217588582373,159,3111757836103] ++ [447,8,1,3904315889903,0,3,415,6093912016,319,7105815522712,191,3556294669832,511,9,1,0,0,3,447,35138843009127,383,7994042463051,255,4000831503561])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,159,191,255,287,319,383,415,447,511],23,511,-32797940695031,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3665508185404,0,28996003299162,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,159,191,255,287,319,383,415,447,511]⟩] [⟨1,3664746446402,0,28995241560160,[(0, 761739002)],[1,3,5,7,11,15,21,23,31,47,63,127,159,191,255,287,319,383,415,447,511]⟩]) (HAppend.hAppend [⟨2,3664746446402,0,28995241560160,[(0, 761739002)],[2,3,7,11,15,23,31,47,63,127,159,191,255,287,319,383,415,447,511]⟩] (HAppend.hAppend [⟨3,3663984707400,0,28993718082156,[(2, 1523478004),(1, 1523478004)],[3,7,11,15,23,31,47,63,127,159,191,255,287,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3663984707400,0,28993718082156,[(1, 1523478004)],[5,7,15,21,23,31,47,63,127,159,191,255,287,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3663222968398,0,28991432865150,[(5, 2285217006),(3, 2285217006)],[7,15,23,31,47,63,127,159,191,255,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3663222968398,0,28991432865150,[(3, 2285217006)],[11,15,31,47,63,127,159,191,255,287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3662461229396,0,28988385909142,[(11, 3046956008),(7, 3046956008)],[15,31,47,63,127,159,191,255,287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3663222968398,0,30567574777729,[(5, 2285217006)],[21,23,31,63,127,159,191,255,287,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3662461229396,0,30564527821721,[(21, 3046956008),(7, 3046956008)],[23,31,63,127,159,191,255,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5237841402973,0,38441428689606,[(23, -7876900867885),(15, -7876900867885)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,3661699490394,0,28984577214132,[(15, 3808695010)],[47,63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5237079663971,0,38436858255594,[(47, -9452281041462),(31, 4570434012)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,1332763774068,0,11106647026273,[(63, 27330211229321)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,4349614462634,0,35240690795799,[(31, 5329361642034)],[159,191,255,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,4348852723632,0,35235358622785,[(159, 5332173014),(63, 6217588582373)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,444536833729,0,4000831503561,[(191, 31234527119224),(127, 7105815522712)],[255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4793304569244,0,39233901755289,[(31, 2667221002374)],[287,319,383,415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,4792542830242,0,39228569582275,[(287, 5332173014),(63, 3111757836103)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,888226940339,0,7994042463051,[(319, 31234527119224),(127, 3556294669832)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,3905077628905,0,35144936921143,[(287, 6217588582373),(159, 3111757836103)],[415,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,3904315889903,0,35138843009127,[(415, 6093912016),(319, 7105815522712),(191, 3556294669832)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 35138843009127),(383, 7994042463051),(255, 4000831503561)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,159,191,255,287,319,383,415,447]⟩
def initial : Sparse.Cells := [(22, 138, 191646449125602),(21, 64, -2014388134855454),(20, 18, -576076673546172),(19, 37, -301897946756378),(18, 23, -875545291179401),(17, 9, -342000028534698),(16, 37, -184763758611338),(15, 23, -808104394974681),(14, 9, -318040762777758),(13, 14, -194534904696777),(12, 14, -577157861907271),(11, 5, -163932573050005),(10, 9, -366005017556064),(9, 4, -131161293220044),(8, 1, -32793370261019),(7, 5, -163951616525055),(6, 2, -65586740522038),(5, 3, -98380110783057),(4, 1, -32795655478025),(3, 2, -65591310956050),(2, 1, -32797178956029),(1, 1, -32797178956029),(0, 1, -32797940695031)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨127,3,[2]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,2,[1]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09642

namespace NOTTKernel.R09642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09642

namespace NOTTKernel.R09642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09642

namespace NOTTKernel.R09642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09642

namespace NOTTKernel.R09642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09642

namespace NOTTKernel.R09642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09642

namespace NOTTKernel.R09642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,31,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09642
