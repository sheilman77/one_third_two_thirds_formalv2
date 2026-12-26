import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,47,21],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002737821186,[],[[367607900387200000,0,6,7],[344636318239700000,0,7,8],[109470273534300000,4,7,8],[89142753919400000000,26,8,20,177],[3042023540000000,1,0],[3042023540000000,1,1],[3042023540000000,1,2],[3042023540000000,1,3],[3042023540000000,1,4],[3042023540000000,1,5],[3042023540000000,1,6],[3042023540000000,1,7],[3042023540000000,1,8]]⟩
def wire : List Int := (([9,1,-17746709060263,26,0,0,0,1785592899572,0,0,1,1,1,1785288697218,0,1,0,304202354,2,1,1,1785288697218,0,1,0,304202354,3,2,1,1784984494864,0,2,2,608404708,1,608404708,5,2,1,1784984494864,0,1,1,608404708,7,3,1,1784680292510] ++ ([0,2,5,912607062,3,912607062,11,3,1,1784680292510,0,1,3,912607062,15,4,1,1784376090156,0,2,11,1216809416,7,1216809416,21,3,1,1864374651643,0,1,5,-238170470337,23,4,1,1864070449289,0,2,21,1216809416,7,-317560627116,31,5,1,1863766246935,0,2] ++ [23,1521011770,15,-396950783895,47,5,1,1863766246935,0,1,15,-396950783895,63,6,1,1943156403714,0,2,47,-476340940674,31,-476340940674,95,6,1,1863462044581,0,1,31,1825214124,127,7,1,1942852201360,0,2,95,-555731097453,63,2129416478,175,6,1,689064950106,0,1,47,10724286784846])) ++ ([191,7,1,768455106885,0,2,175,-555731097453,63,11898988081675,255,8,1,768150904531,0,2,191,2433618832,127,9397610374632,277,4,1,1096223747112,0,1,21,6518966800521,279,5,1,1095919544758,0,2,277,1521011770,23,7287117705052,287,6,1,1095615342404,0,2,279,1825214124,31,8055268609583] ++ ([319,7,1,1175005499183,0,2,287,-555731097453,63,8823419514114,351,7,1,1095311140050,0,2,287,2129416478,95,8823419514114,383,8,1,1174701296829,0,3,351,-635121254232,319,2433618832,127,9591570418645,447,8,1,304202354,0,2,319,13073689378504,191,6145207236248,511,9,1,0,0,3] ++ [447,2737821186,383,10572311671461,255,6913358140779])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,277,279,287,319,351,383,447,511],26,511,-17746709060263,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1785592899572,0,15363153871727,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,277,279,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,1785288697218,0,15362849669373,[(0, 304202354)],[1,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,277,279,287,319,351,383,447,511]⟩] [⟨2,1785288697218,0,15362849669373,[(0, 304202354)],[2,3,7,11,15,23,31,47,63,95,127,175,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,1784984494864,0,15362241264665,[(2, 608404708),(1, 608404708)],[3,7,11,15,23,31,47,63,95,127,175,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1784984494864,0,15362241264665,[(1, 608404708)],[5,7,15,21,23,31,47,63,95,127,175,191,255,277,279,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1784680292510,0,15361328657603,[(5, 912607062),(3, 912607062)],[7,15,23,31,47,63,95,127,175,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,1784680292510,0,15361328657603,[(3, 912607062)],[11,15,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1784376090156,0,15360111848187,[(11, 1216809416),(7, 1216809416)],[15,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1864374651643,0,15759800453268,[(5, -238170470337)],[21,23,31,63,95,127,191,255,277,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1864070449289,0,15758583643852,[(21, 1216809416),(7, -317560627116)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1863766246935,0,15757062632082,[(23, 1521011770),(15, -396950783895)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,1863766246935,0,15836756991215,[(15, -396950783895)],[47,63,127,175,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,1943156403714,0,16313097931889,[(47, -476340940674),(31, -476340940674)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,1863462044581,0,15755237417958,[(31, 1825214124)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,1942852201360,0,16310968515411,[(95, -555731097453),(63, 2129416478)],[127,255,383,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨15,689064950106,0,5592213959981,[(47, 10724286784846)],[175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,768455106885,0,6147945057434,[(175, -555731097453),(63, 11898988081675)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,768150904531,0,6913358140779,[(191, 2433618832),(127, 9397610374632)],[255,511]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend [⟨18,1096223747112,0,9942666059601,[(21, 6518966800521)],[277,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,1095919544758,0,9941145047831,[(277, 1521011770),(23, 7287117705052)],[279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,1095615342404,0,9939319833707,[(279, 1825214124),(31, 8055268609583)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,1175005499183,0,10574745290293,[(287, -555731097453),(63, 8823419514114)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,1095311140050,0,9937190417229,[(287, 2129416478),(95, 8823419514114)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1174701296829,0,10572311671461,[(351, -635121254232),(319, 2433618832),(127, 9591570418645)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,304202354,0,2737821186,[(319, 13073689378504),(191, 6145207236248)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 2737821186),(383, 10572311671461),(255, 6913358140779)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,277,279,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(25, 163, 47841544015894),(24, 47, 59971861814601),(23, 74, -739587569412938),(22, 23, -228255711063019),(21, 28, -289336949887125),(20, 14, -144845636857956),(19, 5, -54485091824926),(18, 1, -11465000123017),(17, 42, -345383531582343),(16, 19, -133513428385098),(15, 5, -37081655178860),(14, 23, -428061380571589),(13, 9, -162850661662781),(12, 14, -260238950862423),(11, 5, -90703089103090),(10, 9, -162867088589897),(9, 4, -72170083533887),(8, 1, -17983966923538),(7, 5, -88718335183615),(6, 2, -35489767692278),(5, 3, -53234651538417),(4, 1, -17745796453201),(3, 2, -35491592906402),(2, 1, -17746404857909),(1, 1, -17746404857909),(0, 1, -17746709060263)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,14,[]⟩,⟨2,12,[]⟩,⟨3,11,[]⟩,⟨5,11,[]⟩,⟨7,9,[]⟩,⟨11,8,[]⟩,⟨15,7,[]⟩,⟨21,7,[]⟩,⟨23,5,[]⟩]
def batchB009 : List Choice := [⟨31,4,[]⟩,⟨47,4,[]⟩,⟨63,2,[]⟩,⟨95,3,[]⟩,⟨127,2,[]⟩,⟨175,3,[]⟩,⟨191,2,[]⟩,⟨255,1,[]⟩,⟨277,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R07254

namespace NOTTKernel.R07254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07254

namespace NOTTKernel.R07254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07254

namespace NOTTKernel.R07254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07254

namespace NOTTKernel.R07254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07254

namespace NOTTKernel.R07254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07254

namespace NOTTKernel.R07254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R07254

namespace NOTTKernel.R07254
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,47,21],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07254
