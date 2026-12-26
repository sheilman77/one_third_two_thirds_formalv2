import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,47,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026693891190,[],[[259613829173400000,4,4,5],[23314680687020000,7,6,7],[24762553478300000,7,7,8],[25961382917340000000,32,8,100,997,9970,5],[29659879100000000,1,0],[29659879100000000,1,1],[29659879100000000,1,2],[29659879100000000,1,3],[29659879100000000,1,4],[29659879100000000,1,5],[29659879100000000,1,6],[29659879100000000,1,7],[29659879100000000,1,8]]⟩
def wire : List Int := (([9,7,-22926136699758,27,0,0,0,2622832182920,0,0,1,1,0,2619866195010,0,1,0,2965987910,2,1,0,2619866195010,0,1,0,2965987910,3,2,1,2616900207100,0,2,2,5931975820,1,5931975820,5,2,1,2805899074739,0,1,1,-372065759458,7,3,1,3418406353533] ++ ([0,2,5,-1837521836382,3,-2404518439299,11,3,1,2613934219190,0,1,3,8897963730,15,4,1,3604439233262,0,2,11,-3962020056288,7,-744131518916,21,3,1,17795927457,0,1,5,8364309441846,23,4,1,630303206251,0,2,21,-2450029115176,7,11152412589128,31,5,1,816336085980,0,2] ++ [23,-930164398645,15,13940515736410,47,5,1,6588099057924,0,1,15,-14918299123310,63,6,1,3799995910642,0,2,47,16728618883692,31,-17901958947972,127,7,1,886075465555,0,1,63,20397443115609,175,6,1,5824872524183,0,1,47,4579359202446,191,7,1,3036769376901,0,2,175,19516722030974,63,5342585736187])) ++ ([255,8,1,122848931814,0,2,191,23311363560696,127,6105812269928,263,4,1,3295557421719,0,1,7,491395727256,271,5,1,3481590301448,0,2,263,-930164398645,15,614244659070,279,5,1,507454274437,0,2,263,13940515736410,23,614244659070,287,6,1,693487154166,0,3,279,-1116197278374,271,16728618883692] ++ ([31,737093590884,303,6,1,6465250126110,0,2,271,-17901958947972,47,737093590884,319,7,1,3677146978828,0,3,303,19516722030974,287,-20885618772634,63,859942522698,383,8,1,763226533741,0,2,319,23311363560696,127,982791454512,431,7,1,5702023592369,0,2,303,5342585736187,175,859942522698,447,8,1,2913920445087] ++ [0,3,431,22304825178256,319,6105812269928,191,982791454512,511,9,1,0,0,3,447,26225284005783,383,6869038803669,255,1105640386326])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511],27,511,-22926136699758,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2622832182920,0,14321952980368,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511]⟩] (HAppend.hAppend [⟨1,2619866195010,0,14318986992458,[(0, 2965987910)],[1,3,5,7,11,15,21,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511]⟩] [⟨2,2619866195010,0,17530598550895,[(0, 2965987910)],[2,3,7,11,15,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,2616900207100,0,17524666575075,[(2, 5931975820),(1, 5931975820)],[3,7,11,15,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2805899074739,0,14691052751916,[(1, -372065759458)],[5,7,15,21,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3418406353533,0,19929185014374,[(5, -1837521836382),(3, -2404518439299)],[7,15,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,2613934219190,0,19685432504013,[(3, 8897963730)],[11,15,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3604439233262,0,23647452560301,[(11, -3962020056288),(7, -744131518916)],[15,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,17795927457,0,6326743310070,[(5, 8364309441846)],[21,23,31,63,127,191,255,279,287,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,630303206251,0,8776772425246,[(21, -2450029115176),(7, 11152412589128)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,816336085980,0,9706936823891,[(23, -930164398645),(15, 13940515736410)],[31,63,127,191,255,287,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,6588099057924,0,44337514655555,[(15, -14918299123310)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3799995910642,0,27608895771863,[(47, 16728618883692),(31, -17901958947972)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,886075465555,0,7211452656254,[(63, 20397443115609)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5824872524183,0,43933725977996,[(47, 4579359202446)],[175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,3036769376901,0,24417003947022,[(175, 19516722030974),(63, 5342585736187)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,122848931814,0,1105640386326,[(191, 23311363560696),(127, 6105812269928)],[255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3295557421719,0,22119102049767,[(7, 491395727256)],[263,271,279,287,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,3481590301448,0,26023402475423,[(263, -930164398645),(15, 614244659070)],[271,287,303,319,383,431,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,507454274437,0,8178586313357,[(263, 13940515736410),(23, 614244659070)],[279,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,693487154166,0,9294783591731,[(279, -1116197278374),(271, 16728618883692),(31, 737093590884)],[287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6465250126110,0,49697124395339,[(271, -17901958947972),(47, 737093590884)],[303,319,383,431,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,3677146978828,0,30180402364365,[(303, 19516722030974),(287, -20885618772634),(63, 859942522698)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,763226533741,0,6869038803669,[(319, 23311363560696),(127, 982791454512)],[383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨24,5702023592369,0,48530109184039,[(303, 5342585736187),(175, 859942522698)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2913920445087,0,26225284005783,[(431, 22304825178256),(319, 6105812269928),(191, 982791454512)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 26225284005783),(383, 6869038803669),(255, 1105640386326)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447]⟩
def initial : Sparse.Cells := [(26, 186, 534455961533465),(25, 88, -1834858756397614),(24, 18, -661332593660250),(23, 65, -405815375755744),(22, 51, -1484735321910448),(21, 13, -551641832367589),(20, 24, -288312341297591),(19, 7, -89723550666658),(18, 8, -205770744249421),(17, 3, -74302085476574),(16, 33, -15668553809324),(15, 19, -420347157437580),(14, 5, -183444088476582),(13, 14, -123718675803960),(12, 14, -409282879422486),(11, 5, -206340884488812),(10, 9, -125467458820386),(9, 4, -59699991035594),(8, 1, -14930927029460),(7, 5, -131749388872262),(6, 2, -45816681544596),(5, 3, -75776272658342),(4, 1, -23295236471306),(3, 2, -45834477472056),(2, 1, -22923170711848),(1, 1, -22923170711848),(0, 1, -22926136699758)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,14,[]⟩,⟨5,32,[]⟩,⟨7,12,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩]
def batchB005 : List Choice := [⟨21,31,[]⟩,⟨23,14,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,4,[]⟩,⟨271,2,[]⟩,⟨279,4,[]⟩,⟨287,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09651

namespace NOTTKernel.R09651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09651

namespace NOTTKernel.R09651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09651

namespace NOTTKernel.R09651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09651

namespace NOTTKernel.R09651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09651

namespace NOTTKernel.R09651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09651

namespace NOTTKernel.R09651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09651

namespace NOTTKernel.R09651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,47,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09651
