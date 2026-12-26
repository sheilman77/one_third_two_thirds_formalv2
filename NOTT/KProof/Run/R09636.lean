import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09636
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,31,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024282258912,[],[[33326513939940000,7,6,7],[34107106672840000,7,7,8],[325663793872200000,6,8],[26980287680000000,1,0],[26980287680000000,1,1],[26980287680000000,1,2],[26980287680000000,1,3],[26980287680000000,1,4],[26980287680000000,1,5],[26980287680000000,1,6],[26980287680000000,1,7],[26980287680000000,1,8]]⟩
def wire : List Int := (([9,7,-32754708744137,29,0,0,0,3280920197632,0,0,1,1,0,3278222168864,0,1,0,2698028768,2,1,0,3278222168864,0,1,0,2698028768,3,2,1,3275524140096,0,2,2,5396057536,1,5396057536,5,2,1,4426123604751,0,1,1,-2295802871774,7,3,1,4423425575983] ++ ([0,2,5,8094086304,3,-3443704307661,11,3,1,3272826111328,0,1,3,8094086304,15,4,1,4420727547215,0,2,11,-4591605743548,7,10792115072,21,3,1,4423425575983,0,1,5,8094086304,23,4,1,4420727547215,0,2,21,10792115072,7,10792115072,31,5,1,5246360022425,0,2] ++ [23,-4128162376050,15,-4128162376050,47,5,1,4418029518447,0,1,15,13490143840,63,6,1,5243661993657,0,2,47,-4953794851260,31,16188172608,127,7,1,1079982066918,0,1,63,29145759487173,159,6,1,4317870584014,0,1,31,5570936630466,191,7,1,4315172555246,0,2,159,18886201376,63,6499426068877])) ++ ([255,8,1,151492628507,0,2,191,33309439413912,127,7427915507288,261,3,1,4274630976244,0,1,5,454477885521,263,4,1,4271932947476,0,2,261,10792115072,7,605970514028,271,5,1,4269234918708,0,2,263,13490143840,15,757463142535,277,4,1,4271932947476,0,2,261,10792115072,21,605970514028] ++ ([279,5,1,4269234918708,0,3,277,13490143840,263,13490143840,23,757463142535,287,6,1,5094867393918,0,3,279,-4953794851260,271,-4953794851260,31,908955771042,303,6,1,4266536889940,0,2,271,16188172608,47,908955771042,319,7,1,5092169365150,0,3,303,-5779427326470,287,18886201376,63,1060448399549,383,8] ++ [1,928489438411,0,2,319,33309439413912,127,1211941028056,415,7,1,4166377955507,0,2,287,6499426068877,159,1060448399549,447,8,1,4163679926739,0,3,415,21584230144,319,7427915507288,191,1211941028056,511,9,1,0,0,3,447,37473119340651,383,8356404945699,255,1363433656563])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,159,191,255,261,263,271,277,279,287,303,319,383,415,447,511],29,511,-32754708744137,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3280920197632,0,28421386372664,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,159,191,255,261,263,271,277,279,287,303,319,383,415,447,511]⟩] (HAppend.hAppend [⟨1,3278222168864,0,28418688343896,[(0, 2698028768)],[1,3,5,7,11,15,21,23,31,47,63,127,159,191,255,261,263,271,277,279,287,303,319,383,415,447,511]⟩] [⟨2,3278222168864,0,28418688343896,[(0, 2698028768)],[2,3,7,11,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩])) (HAppend.hAppend [⟨3,3275524140096,0,28413292286360,[(2, 5396057536),(1, 5396057536)],[3,7,11,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4426123604751,0,33015690144980,[(1, -2295802871774)],[5,7,15,21,23,31,47,63,127,159,191,255,261,263,271,277,279,287,303,319,383,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4423425575983,0,33007596058676,[(5, 8094086304),(3, -3443704307661)],[7,15,23,31,47,63,127,159,191,255,263,271,279,287,303,319,383,415,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3272826111328,0,28405198200056,[(3, 8094086304)],[11,15,31,47,63,127,159,191,255,271,287,303,319,383,415,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4420727547215,0,32996803943604,[(11, -4591605743548),(7, 10792115072)],[15,31,47,63,127,159,191,255,271,287,303,319,383,415,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4423425575983,0,33835926562654,[(5, 8094086304)],[21,23,31,63,127,159,191,255,277,279,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4420727547215,0,33825134447582,[(21, 10792115072),(7, 10792115072)],[23,31,63,127,159,191,255,279,287,319,383,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5246360022425,0,37953296823632,[(23, -4128162376050),(15, -4128162376050)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,4418029518447,0,32983313799764,[(15, 13490143840)],[47,63,127,191,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,5243661993657,0,37937108651024,[(47, -4953794851260),(31, 16188172608)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1079982066918,0,8791349163851,[(63, 29145759487173)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,4317870584014,0,34691759271851,[(31, 5570936630466)],[159,191,255,415,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4315172555246,0,34672873070475,[(159, 18886201376),(63, 6499426068877)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,151492628507,0,1363433656563,[(191, 33309439413912),(127, 7427915507288)],[255,511]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,4274630976244,0,35926887464661,[(5, 454477885521)],[261,263,271,277,279,287,303,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4271932947476,0,35916095349589,[(261, 10792115072),(7, 605970514028)],[263,271,279,287,303,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,4269234918708,0,35902605205749,[(263, 13490143840),(15, 757463142535)],[271,287,303,319,383,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,4271932947476,0,36744425853567,[(261, 10792115072),(21, 605970514028)],[277,279,287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,4269234918708,0,36730935709727,[(277, 13490143840),(263, 13490143840),(23, 757463142535)],[279,287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,5094867393918,0,41684730560987,[(279, -4953794851260),(271, -4953794851260),(31, 908955771042)],[287,319,383,415,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,4266536889940,0,35886417033141,[(271, 16188172608),(47, 908955771042)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,5092169365150,0,41665844359611,[(303, -5779427326470),(287, 18886201376),(63, 1060448399549)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,928489438411,0,8356404945699,[(319, 33309439413912),(127, 1211941028056)],[383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,4166377955507,0,37494703570795,[(287, 6499426068877),(159, 1060448399549)],[415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,4163679926739,0,37473119340651,[(415, 21584230144),(319, 7427915507288),(191, 1211941028056)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 37473119340651),(383, 8356404945699),(255, 1363433656563)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,159,191,255,261,263,271,277,279,287,303,319,383,415,447]⟩
def initial : Sparse.Cells := [(28, 223, 559657415075803),(27, 116, -3822217291913199),(26, 37, -1234411656176932),(25, 70, -521787516789996),(24, 56, -2243901263908288),(23, 14, -495682257493906),(22, 28, -1114459447802030),(21, 10, -348507397088852),(20, 2, -69016292573361),(19, 9, -318391946905023),(18, 4, -140184989476293),(17, 1, -34593335701622),(16, 37, -78615011228279),(15, 23, -788540900396723),(14, 9, -311480173899399),(13, 14, -160182034453564),(12, 14, -568222667273986),(11, 5, -181980782997565),(10, 9, -361618603573593),(9, 4, -142416908472378),(8, 1, -35039719500839),(7, 5, -182048233716765),(6, 2, -65477041143058),(5, 3, -107420357431827),(4, 1, -35047813587143),(3, 2, -65493229315666),(2, 1, -32752010715369),(1, 1, -32752010715369),(0, 1, -32754708744137)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,7,[2,3,4,5,6]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,5,[1,2,3,4]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨277,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09636

namespace NOTTKernel.R09636
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09636

namespace NOTTKernel.R09636
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09636

namespace NOTTKernel.R09636
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09636

namespace NOTTKernel.R09636
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09636

namespace NOTTKernel.R09636
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09636

namespace NOTTKernel.R09636
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,31,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09636
