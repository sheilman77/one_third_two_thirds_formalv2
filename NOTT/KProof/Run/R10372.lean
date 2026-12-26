import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,15,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[86647921795600000,0,6,7],[43197118221810000,7,6,7],[2283380195511000000000,5,7,8],[247048568841000,28,5,7,3],[11416900977555000000,32,8,200,1849,9245,3],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,7,-20200941380204,23,0,0,0,2374289286419,0,0,1,1,0,2364188276318,0,1,0,10101010101,2,1,0,2364188276318,0,1,0,10101010101,3,2,1,2354087266217,0,2,2,20202020202,1,20202020202,5,2,1,2354087266217,0,1,1,20202020202,7,3,1,2343986256116] ++ [0,2,5,30303030303,3,30303030303,15,4,1,5690929814930,0,1,7,-13387774235256,23,4,1,2333885246015,0,1,7,40404040404,31,5,1,5680828804829,0,2,23,-16734717794070,15,50505050505,47,5,1,5433780235988,0,1,15,1285747894710,63,6,1,5423679225887,0,2,47,60606060606]) ++ ([31,1542897473652,95,6,1,277351599144,0,1,31,32420863234110,127,7,1,20202020202,0,2,95,1800047052594,63,37824340439795,143,5,1,5680828804829,0,1,15,916984268461,159,6,1,5670727794728,0,2,143,60606060606,31,927085278562,175,6,1,5423679225887,0,2,143,1542897473652,47,927085278562] ++ ([191,7,1,5413578215786,0,3,175,70707070707,159,1800047052594,63,937186288663,223,7,1,267250589043,0,2,159,37824340439795,95,70707070707,255,8,1,10101010101,0,3,223,2057196631536,191,43227817645480,127,80808080808,415,7,1,5660626784627,0,1,159,70707070707,447,8,1,5403477205685,0,2] ++ [415,2057196631536,191,80808080808,479,8,1,257149578942,0,2,415,43227817645480,223,80808080808,511,9,1,0,0,3,479,2314346210478,447,48631294851165,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511],23,511,-20200941380204,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2374289286419,0,17758919765361,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] [⟨1,2364188276318,0,17748818755260,[(0, 10101010101)],[1,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,2364188276318,0,17748818755260,[(0, 10101010101)],[2,3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨3,2354087266217,0,17728616735058,[(2, 20202020202),(1, 20202020202)],[3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2354087266217,0,17728616735058,[(1, 20202020202)],[5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2343986256116,0,17698313704755,[(5, 30303030303),(3, 30303030303)],[7,15,23,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5690929814930,0,34443132508926,[(7, -13387774235256)],[15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,2333885246015,0,17657909664351,[(7, 40404040404)],[23,31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,5680828804829,0,34392627458421,[(23, -16734717794070),(15, 50505050505)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5433780235988,0,38056663672118,[(15, 1285747894710)],[47,63,127,175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5423679225887,0,37996057611512,[(47, 60606060606),(31, 1542897473652)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,277351599144,0,1971764224311,[(31, 32420863234110)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,20202020202,0,171717171717,[(95, 1800047052594),(63, 37824340439795)],[127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,5680828804829,0,40033052222846,[(15, 916984268461)],[143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,5670727794728,0,39972446162240,[(143, 60606060606),(31, 927085278562)],[159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5423679225887,0,43389433807096,[(143, 1542897473652),(47, 927085278562)],[175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,5413578215786,0,43318726736389,[(175, 70707070707),(159, 1800047052594),(63, 937186288663)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,267250589043,0,2148105722445,[(159, 37824340439795),(95, 70707070707)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,10101010101,0,90909090909,[(223, 2057196631536),(191, 43227817645480),(127, 80808080808)],[255,511]⟩] (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨19,5660626784627,0,45542163855958,[(159, 70707070707)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,5403477205685,0,48631294851165,[(415, 2057196631536),(191, 80808080808)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,257149578942,0,2314346210478,[(415, 43227817645480),(223, 80808080808)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(479, 2314346210478),(447, 48631294851165),(255, 90909090909)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(22, 111, 1093473301520622),(21, 24, 109278955234365),(20, 33, -1045276898995032),(19, 9, -302389443102465),(18, 54, 364185115232286),(17, 15, 21405918315390),(16, 24, -763341619515783),(15, 6, -187150512582969),(14, 9, -303025806738828),(13, 3, -97833375859179),(12, 15, 36583122255999),(11, 6, -16411581328179),(10, 9, -298224642689541),(9, 3, -96727084980432),(8, 6, -210936760732839),(7, 3, -60299793837582),(6, 3, -100584328664562),(5, 3, -60421005958794),(4, 1, -20170638349901),(3, 2, -40341276699802),(2, 1, -20190840370103),(1, 1, -20190840370103),(0, 1, -20200941380204)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[1]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10372

namespace NOTTKernel.R10372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10372

namespace NOTTKernel.R10372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10372

namespace NOTTKernel.R10372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10372

namespace NOTTKernel.R10372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10372

namespace NOTTKernel.R10372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10372

namespace NOTTKernel.R10372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,15,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10372
