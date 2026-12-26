import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056694344157,[],[[47575278452270000,7,7,8],[47972985460400000,26,6,5000,37427],[250130361373550000000,26,8,20,177],[62993715730000000,1,0],[62993715730000000,1,1],[62993715730000000,1,2],[62993715730000000,1,3],[62993715730000000,1,4],[62993715730000000,1,5],[62993715730000000,1,6],[62993715730000000,1,7],[62993715730000000,1,8]]⟩
def wire : List Int := (([9,1,-42862178426882,20,0,0,0,5299166498929,0,0,1,1,1,5292867127356,0,1,0,6299371573,2,1,1,5292867127356,0,1,0,6299371573,3,2,1,5286567755783,0,2,2,12598743146,1,12598743146,5,2,1,5286567755783,0,1,1,12598743146,7,3,1,5280268384210] ++ [0,2,5,18898114719,3,18898114719,15,4,1,6456452558569,0,1,7,-4704736697436,31,5,1,6450153186996,0,1,15,31496857865,63,6,1,6443853815423,0,1,31,37796229438,95,6,1,6203988888121,0,1,31,1476985793250,127,7,1,6197689516548,0,2,95,44095601011,63,1723150092125]) ++ ([191,7,1,497543052692,0,1,63,41624175339117,255,8,1,251378753817,0,2,191,1969314391000,127,47570486101848,271,5,1,6205073804752,0,1,15,1256893769085,287,6,1,6198774433179,0,2,271,37796229438,31,1508272522902,319,7,1,6192475061606,0,2,287,44095601011,63,1759651276719,351,7] ++ [1,5952610134304,0,2,287,1723150092125,95,1759651276719,383,8,1,5946310762731,0,3,351,50394972584,319,1969314391000,127,2011030030536,447,8,1,246164298875,0,2,319,47570486101848,191,2011030030536,511,9,1,0,0,3,447,2215478689875,383,53516796864579,255,2262408784353]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,271,287,319,351,383,447,511],20,511,-42862178426882,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5299166498929,0,41253036678833,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] [⟨1,5292867127356,0,41246737307260,[(0, 6299371573)],[1,3,5,7,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,5292867127356,0,41246737307260,[(0, 6299371573)],[2,3,7,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] [⟨3,5286567755783,0,41234138564114,[(2, 12598743146),(1, 12598743146)],[3,7,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5286567755783,0,41234138564114,[(1, 12598743146)],[5,7,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5280268384210,0,41215240449395,[(5, 18898114719),(3, 18898114719)],[7,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6456452558569,0,45919977146831,[(7, -4704736697436)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,6450153186996,0,45888480288966,[(15, 31496857865)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,6443853815423,0,45850684059528,[(31, 37796229438)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨9,6203988888121,0,49876990487212,[(31, 1476985793250)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,6197689516548,0,49832894886201,[(95, 44095601011),(63, 1723150092125)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,497543052692,0,4226508720411,[(63, 41624175339117)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,251378753817,0,2262408784353,[(191, 1969314391000),(127, 47570486101848)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6205073804752,0,49867856622172,[(15, 1256893769085)],[271,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,6198774433179,0,49830060392734,[(271, 37796229438),(31, 1508272522902)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6192475061606,0,49785964791723,[(287, 44095601011),(63, 1759651276719)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,5952610134304,0,53567191837163,[(287, 1723150092125),(95, 1759651276719)],[351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5946310762731,0,53516796864579,[(351, 50394972584),(319, 1969314391000),(127, 2011030030536)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,246164298875,0,2215478689875,[(319, 47570486101848),(191, 2011030030536)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 2215478689875),(383, 53516796864579),(255, 2262408784353)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,63,95,127,191,255,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(19, 45, 275669276359743),(18, 12, 3153228384942),(17, 24, -1057518759416862),(16, 9, -399115389579798),(15, 9, -413507285217918),(14, 6, -276671335231410),(13, 3, -138816675377385),(12, 9, -1315740695910),(11, 3, -17506951405380),(10, 6, -275139649074618),(9, 3, -138061908731295),(8, 3, -142379477422731),(7, 3, -142492866111045),(6, 3, -142587356684640),(5, 3, -128473146592332),(4, 1, -42843280312163),(3, 2, -85686560624326),(2, 1, -42855879055309),(1, 1, -42855879055309),(0, 1, -42862178426882)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07996

namespace NOTTKernel.R07996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07996

namespace NOTTKernel.R07996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07996

namespace NOTTKernel.R07996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07996

namespace NOTTKernel.R07996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07996

namespace NOTTKernel.R07996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07996

namespace NOTTKernel.R07996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07996
