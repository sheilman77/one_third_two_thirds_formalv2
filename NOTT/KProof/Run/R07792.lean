import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035644034106,[],[[294272149922200000,4,6,7],[35286392503890000,7,7,8],[176431962519450000000,26,8,20,177],[39604482340000000,1,0],[39604482340000000,1,1],[39604482340000000,1,2],[39604482340000000,1,3],[39604482340000000,1,4],[39604482340000000,1,5],[39604482340000000,1,6],[39604482340000000,1,7],[39604482340000000,1,8]]⟩
def wire : List Int := (([9,1,-28400147319722,25,0,0,0,3564283284492,0,0,1,1,1,3560322836258,0,1,0,3960448234,2,1,1,3560322836258,0,1,0,3960448234,3,2,1,3556362388024,0,2,2,7920896468,1,7920896468,5,2,1,3556362388024,0,1,1,7920896468,7,3,1,3552401939790] ++ [0,2,5,11881344702,3,11881344702,15,4,1,4425484777241,0,1,7,-3492331349804,23,4,1,3548441491556,0,1,7,15841792936,31,5,1,4635754454151,0,2,23,-5436564812975,15,-1051348384550,47,5,1,4635754454151,0,1,15,-1051348384550,63,6,1,4846024131061,0,2,47,-1261618061460]) ++ ([31,-1261618061460,95,6,1,1474842381552,0,1,31,18965472435594,127,7,1,1685112058462,0,2,95,-1471887738370,63,22126384508193,175,6,1,2954602843923,0,1,47,10086909661368,191,7,1,3164872520833,0,2,175,-1471887738370,63,11768061271596,255,8,1,3960448234,0,2,191,25287296580792,127,13449212881824] ++ ([271,5,1,4421524329007,0,1,15,19802241170,287,6,1,4631794005917,0,2,271,-1261618061460,31,23762689404,303,6,1,4631794005917,0,2,271,-1261618061460,47,23762689404,319,7,1,4842063682827,0,3,303,-1471887738370,287,-1471887738370,63,27723137638,351,7,1,1470881933318,0,2,287,22126384508193] ++ [95,27723137638,383,8,1,1681151610228,0,3,351,-1682157415280,319,25287296580792,127,31683585872,431,7,1,2950642395689,0,2,303,11768061271596,175,27723137638,447,8,1,3160912072599,0,3,431,-1682157415280,319,13449212881824,191,31683585872,511,9,1,0,0,3,447,28448208653391,383,15130364492052,255,35644034106])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511],25,511,-28400147319722,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3564283284492,0,25581481282519,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] [⟨1,3560322836258,0,25577520834285,[(0, 3960448234)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩]) (HAppend.hAppend [⟨2,3560322836258,0,25577520834285,[(0, 3960448234)],[2,3,7,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨3,3556362388024,0,25569599937817,[(2, 7920896468),(1, 7920896468)],[3,7,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3556362388024,0,25569599937817,[(1, 7920896468)],[5,7,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3552401939790,0,25557718593115,[(5, 11881344702),(3, 11881344702)],[7,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4425484777241,0,29927093228604,[(7, -3492331349804)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3548441491556,0,25541876800179,[(7, 15841792936)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4635754454151,0,30978441613154,[(23, -5436564812975),(15, -1051348384550)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,4635754454151,0,33937962537896,[(15, -1051348384550)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,4846024131061,0,35611241424123,[(47, -1261618061460),(31, -1261618061460)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,1474842381552,0,12012969177560,[(31, 18965472435594)],[95,127,255,351,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨12,1685112058462,0,13484856915930,[(95, -1471887738370),(63, 22126384508193)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2954602843923,0,23851052876528,[(47, 10086909661368)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,3164872520833,0,25322940614898,[(175, -1471887738370),(63, 11768061271596)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,3960448234,0,35644034106,[(191, 25287296580792),(127, 13449212881824)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,4421524329007,0,34312973523505,[(15, 19802241170)],[271,287,303,319,351,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,4631794005917,0,35574591584965,[(271, -1261618061460),(31, 23762689404)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,4631794005917,0,38534112509707,[(271, -1261618061460),(47, 23762689404)],[303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,4842063682827,0,40417661072844,[(303, -1471887738370),(287, -1471887738370),(63, 27723137638)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,1470881933318,0,13448207076772,[(287, 22126384508193),(95, 27723137638)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,1681151610228,0,15130364492052,[(351, -1682157415280),(319, 25287296580792),(127, 31683585872)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨22,2950642395689,0,26766051238111,[(303, 11768061271596),(175, 27723137638)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,3160912072599,0,28448208653391,[(431, -1682157415280),(319, 13449212881824),(191, 31683585872)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 28448208653391),(383, 15130364492052),(255, 35644034106)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(24, 126, 485205710571138),(23, 45, -994531494876633),(22, 9, -195828427494462),(21, 54, -640032341090208),(20, 15, -186395417341857),(19, 24, -829456115265990),(18, 6, -198020500427040),(17, 9, -299340535309899),(16, 3, -95546741216856),(15, 27, 21598085643714),(14, 12, -277268847572901),(13, 3, -68499464109912),(12, 15, -206318818980249),(11, 6, -86358681431523),(10, 9, -310266271692243),(9, 3, -98760193094016),(8, 6, -200151516045087),(7, 3, -85081628512146),(6, 3, -95606147940366),(5, 3, -85129153890954),(4, 1, -28388265975020),(3, 2, -56776531950040),(2, 1, -28396186871488),(1, 1, -28396186871488),(0, 1, -28400147319722)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07792

namespace NOTTKernel.R07792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07792

namespace NOTTKernel.R07792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07792

namespace NOTTKernel.R07792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07792

namespace NOTTKernel.R07792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07792

namespace NOTTKernel.R07792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07792

namespace NOTTKernel.R07792
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07792
