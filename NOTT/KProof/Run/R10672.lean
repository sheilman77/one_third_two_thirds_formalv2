import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10672
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024532246548,[],[[49393568671020000,7,7,8],[25303215664490000000,32,8,200,1849,9245,3],[27258051720000000,1,0],[27258051720000000,1,1],[27258051720000000,1,2],[27258051720000000,1,3],[27258051720000000,1,4],[27258051720000000,1,5],[27258051720000000,1,6],[27258051720000000,1,7],[27258051720000000,1,8]]⟩
def wire : List Int := (([9,7,-44267256086020,18,0,0,0,5085175379445,0,0,1,1,0,5082449574273,0,1,0,2725805172,2,1,0,5082449574273,0,1,0,2725805172,3,2,1,5079723769101,0,2,2,5451610344,1,5451610344,5,2,1,5079723769101,0,1,1,5451610344,7,3,1,5076997963929] ++ [0,2,5,8177415516,3,8177415516,15,4,1,5074272158757,0,1,7,10903220688,31,5,1,6299223502904,0,1,15,-6124756720735,47,5,1,5071546353585,0,1,15,13629025860,63,6,1,6296497697732,0,2,47,-7349708064882,31,16354831032,95,6,1,6296497697732,0,1,31,16354831032]) ++ ([127,7,1,6293771892560,0,2,95,19080636204,63,19080636204,255,8,1,124012070968,0,1,127,49358078572736,287,6,1,6175211431936,0,1,31,744072425808,319,7,1,6172485626764,0,2,287,19080636204,63,868084496776,351,7,1,6172485626764,0,2,287,19080636204,95,868084496776,383,8] ++ [1,6169759821592,0,3,351,21806441376,319,21806441376,127,992096567744,511,9,1,0,0,2,383,55527838394328,255,1116108638712]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,287,319,351,383,511],18,511,-44267256086020,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5085175379445,0,43184446860350,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,287,319,351,383,511]⟩] [⟨1,5082449574273,0,43181721055178,[(0, 2725805172)],[1,3,5,7,15,31,47,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend [⟨2,5082449574273,0,43181721055178,[(0, 2725805172)],[2,3,7,15,31,47,63,95,127,255,287,319,351,383,511]⟩] [⟨3,5079723769101,0,43176269444834,[(2, 5451610344),(1, 5451610344)],[3,7,15,31,47,63,95,127,255,287,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5079723769101,0,43176269444834,[(1, 5451610344)],[5,7,15,31,47,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5076997963929,0,43168092029318,[(5, 8177415516),(3, 8177415516)],[7,15,31,47,63,95,127,255,287,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5074272158757,0,43157188808630,[(7, 10903220688)],[15,31,47,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6299223502904,0,50509622678684,[(15, -6124756720735)],[31,63,95,127,255,287,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,5071546353585,0,43143559782770,[(15, 13629025860)],[47,63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,6296497697732,0,50493267847652,[(47, -7349708064882),(31, 16354831032)],[63,127,255,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,6296497697732,0,50493267847652,[(31, 16354831032)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,6293771892560,0,50474187211448,[(95, 19080636204),(63, 19080636204)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,124012070968,0,1116108638712,[(127, 49358078572736)],[255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,6175211431936,0,55568725471908,[(31, 744072425808)],[287,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,6172485626764,0,55549644835704,[(287, 19080636204),(63, 868084496776)],[319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,6172485626764,0,55549644835704,[(287, 19080636204),(95, 868084496776)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,6169759821592,0,55527838394328,[(351, 21806441376),(319, 21806441376),(127, 992096567744)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(383, 55527838394328),(255, 1116108638712)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,255,287,319,351,383]⟩
def initial : Sparse.Cells := [(17, 33, 136282481569806),(16, 24, -1194006419758950),(15, 6, -297245751360750),(14, 9, -449369729090388),(13, 3, -148862046987681),(12, 9, -12424197883524),(11, 9, -456646905038148),(10, 3, -151045199772009),(9, 6, -305773430991975),(8, 3, -132679107025320),(7, 3, -151094264265105),(6, 3, -132719994102900),(5, 3, -132752703764964),(4, 1, -44259078670504),(3, 2, -88518157341008),(2, 1, -44264530280848),(1, 1, -44264530280848),(0, 1, -44267256086020)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,2,[1]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10672

namespace NOTTKernel.R10672
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10672

namespace NOTTKernel.R10672
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10672

namespace NOTTKernel.R10672
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10672

namespace NOTTKernel.R10672
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10672

namespace NOTTKernel.R10672
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10672

namespace NOTTKernel.R10672
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10672
