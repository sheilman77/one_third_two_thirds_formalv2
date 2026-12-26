import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,63,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003522115232,[],[[445621952488000000,0,4,5],[67099670058500000,2,4,5],[151780027160900000,4,6,7],[13419934011700000,7,7,8],[6709967005850000000,32,8,200,1849,9245,3],[3913461370000000,1,0],[3913461370000000,1,1],[3913461370000000,1,2],[3913461370000000,1,3],[3913461370000000,1,4],[3913461370000000,1,5],[3913461370000000,1,6],[3913461370000000,1,7],[3913461370000000,1,8]]⟩
def wire : List Int := (([9,7,-11986856570839,20,0,0,0,1345515516400,0,0,1,1,0,1345124170263,0,1,0,391346137,2,1,0,1345124170263,0,1,0,391346137,3,2,1,1344732824126,0,2,2,782692274,1,782692274,5,2,1,1344732824126,0,1,1,782692274,7,3,1,1344341477989] ++ [0,2,5,1174038411,3,1174038411,15,4,1,1343950131852,0,1,7,1565384548,23,4,1,1956730682,0,1,7,5369538989228,31,5,1,335117844406,0,2,23,-1665805568620,15,5044161437230,47,5,1,2796048046659,0,1,15,-2804270049155,63,6,1,1897711618987,0,2,47,5390018566032]) ++ ([31,-9375562647486,111,6,1,1167360569140,0,1,47,9772124865114,127,7,1,269024141468,0,2,111,6288354993704,63,11400812342633,191,7,1,1629078823656,0,1,63,1880429567317,255,8,1,391346137,0,2,191,13029499820152,127,2149062362648,287,6,1,334726498269,0,1,31,2348076822,319,7] ++ [1,1897320272850,0,2,287,-10938156422067,63,2739422959,383,8,1,268632795331,0,2,319,13029499820152,127,3130769096,447,8,1,1628687477519,0,2,319,2149062362648,191,3130769096,511,9,1,0,0,3,447,14658187297671,383,2417695157979,255,3522115233]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,287,319,383,447,511],20,511,-11986856570839,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1345515516400,0,7883915670458,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,287,319,383,447,511]⟩] [⟨1,1345124170263,0,7883524324321,[(0, 391346137)],[1,3,5,7,15,23,31,47,63,111,127,191,255,287,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,1345124170263,0,7883524324321,[(0, 391346137)],[2,3,7,15,23,31,47,63,111,127,191,255,287,319,383,447,511]⟩] [⟨3,1344732824126,0,7882741632047,[(2, 782692274),(1, 782692274)],[3,7,15,23,31,47,63,111,127,191,255,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1344732824126,0,7882741632047,[(1, 782692274)],[5,7,15,23,31,47,63,111,127,191,255,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1344341477989,0,7881567593636,[(5, 1174038411),(3, 1174038411)],[7,15,23,31,47,63,111,127,191,255,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1343950131852,0,9221995610258,[(7, 1565384548)],[15,31,47,63,111,127,191,255,287,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,1956730682,0,2512028604408,[(7, 5369538989228)],[23,31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,335117844406,0,4177834173028,[(23, -1665805568620),(15, 5044161437230)],[31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,2796048046659,0,18213064336699,[(15, -2804270049155)],[47,63,111,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1897711618987,0,13553396820514,[(47, 5390018566032),(31, -9375562647486)],[63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨11,1167360569140,0,8440939471585,[(47, 9772124865114)],[111,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,269024141468,0,2152584477881,[(111, 6288354993704),(63, 11400812342633)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,1629078823656,0,13033021935385,[(63, 1880429567317)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,391346137,0,3522115233,[(191, 13029499820152),(127, 2149062362648)],[255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,334726498269,0,4509038556064,[(31, 2348076822)],[287,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,1897320272850,0,15447194978131,[(287, -10938156422067),(63, 2739422959)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,268632795331,0,2417695157979,[(319, 13029499820152),(127, 3130769096)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,1628687477519,0,14658187297671,[(319, 2149062362648),(191, 3130769096)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 14658187297671),(383, 2417695157979),(255, 3522115233)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,111,127,191,255,287,319,383,447]⟩
def initial : Sparse.Cells := [(19, 72, 31529098634472),(18, 24, -322268146833618),(17, 27, -69548947585344),(16, 15, -241352495401419),(15, 6, -45644581776012),(14, 21, 6197964224004),(13, 9, -113179763793783),(12, 12, -23676518715357),(11, 3, -15045264880530),(10, 9, -130103629899636),(9, 3, -44361639475872),(8, 6, -45658670236944),(7, 3, -19844908514367),(6, 3, -35948829328407),(5, 3, -35953525482051),(4, 1, -11985682532428),(3, 2, -23971365064856),(2, 1, -11986465224702),(1, 1, -11986465224702),(0, 1, -11986856570839)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,30,[]⟩,⟨5,30,[]⟩,⟨7,23,[]⟩,⟨15,8,[]⟩]
def batchB004 : List Choice := [⟨23,35,[1,17,18,21,26,30,31]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨287,1,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10430

namespace NOTTKernel.R10430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10430

namespace NOTTKernel.R10430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10430

namespace NOTTKernel.R10430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10430

namespace NOTTKernel.R10430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10430

namespace NOTTKernel.R10430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10430

namespace NOTTKernel.R10430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10430

namespace NOTTKernel.R10430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,63,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10430
