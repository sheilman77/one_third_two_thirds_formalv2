import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008845466374,[],[[262781987363100000,4,4,5],[109068956697600000,4,6,7],[27561258794990000,7,7,8],[17626823399475000000,32,8,200,1849,9245,3],[9828295970000000,1,0],[9828295970000000,1,1],[9828295970000000,1,2],[9828295970000000,1,3],[9828295970000000,1,4],[9828295970000000,1,5],[9828295970000000,1,6],[9828295970000000,1,7],[9828295970000000,1,8]]⟩
def wire : List Int := (([9,7,-30283921983564,27,0,0,0,3534210146264,0,0,1,1,0,3533227316667,0,1,0,982829597,2,1,0,3533227316667,0,1,0,982829597,3,2,1,3532244487070,0,2,2,1965659194,1,1965659194,5,2,1,3532244487070,0,1,1,1965659194,7,3,1,3722566944274] ++ ([0,2,5,-570967371612,3,-570967371612,15,4,1,3992291601954,0,1,7,-1078898630720,23,4,1,902458954246,0,1,7,11280431960112,31,5,1,1172183611926,0,2,23,-1348623288400,15,14100539950140,47,5,1,7192260647014,0,1,15,-15999845225300,63,6,1,4372152656986,0,2,47,16920647940168] ++ [31,-19199814270360,79,5,1,2821217004906,0,1,15,5855372985240,95,6,1,1109014878,0,2,79,16920647940168,31,7026447582288,111,6,1,6021186049966,0,2,79,-19199814270360,47,7026447582288,127,7,1,3201078059938,0,3,111,19740755930196,95,-22399783315420,63,8197522179336,175,6,1,4761404217069,0,1])) ++ ([47,14585138579670,191,7,1,1941296227041,0,2,175,19740755930196,63,17015995009615,239,7,1,3590329620021,0,2,175,8197522179336,111,17015995009615,255,8,1,770221629993,0,3,239,22560863920224,191,9368596776384,127,19446851439560,303,6,1,6422039017021,0,1,47,4621329779958,319,7,1,3601931026993,0,2] ++ ([303,19740755930196,63,5391551409951,367,7,1,5250964419973,0,2,303,8197522179336,111,5391551409951,383,8,1,2430856429945,0,3,367,22560863920224,319,9368596776384,127,6161773039944,431,7,1,3991182587076,0,2,303,17015995009615,175,5391551409951,447,8,1,1171074597048,0,3,431,22560863920224,319,19446851439560,191,6161773039944] ++ [495,8,1,2820107990028,0,3,431,9368596776384,367,19446851439560,239,6161773039944,511,9,1,0,0,4,495,25380971910252,447,10539671373432,383,21877707869505,255,6931994669937])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511],27,511,-30283921983564,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3534210146264,0,20369300165256,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (HAppend.hAppend [⟨1,3533227316667,0,20368317335659,[(0, 982829597)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] [⟨2,3533227316667,0,20368317335659,[(0, 982829597)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩])) (HAppend.hAppend [⟨3,3532244487070,0,20366351676465,[(2, 1965659194),(1, 1965659194)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3532244487070,0,20366351676465,[(1, 1965659194)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3722566944274,0,20937319048077,[(5, -570967371612),(3, -570967371612)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,3992291601954,0,25106050326505,[(7, -1078898630720)],[15,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,902458954246,0,9656887087965,[(7, 11280431960112)],[23,31,63,95,127,191,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,1172183611926,0,11005510376365,[(23, -1348623288400),(15, 14100539950140)],[31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,7192260647014,0,50237234396104,[(15, -15999845225300)],[47,63,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4372152656986,0,33316586455936,[(47, 16920647940168),(31, -19199814270360)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,2821217004906,0,20899710734245,[(15, 5855372985240)],[79,95,111,127,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1109014878,0,3979062794077,[(79, 16920647940168),(31, 7026447582288)],[95,127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,6021186049966,0,46119602039693,[(79, -19199814270360),(47, 7026447582288)],[111,127,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3201078059938,0,26378846109497,[(111, 19740755930196),(95, -22399783315420),(63, 8197522179336)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,4761404217069,0,36041347376517,[(47, 14585138579670)],[175,191,239,255,431,447,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,1941296227041,0,16300591446321,[(175, 19740755930196),(63, 17015995009615)],[191,255,447,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3590329620021,0,29492858590161,[(175, 8197522179336),(111, 17015995009615)],[239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,770221629993,0,6931994669937,[(239, 22560863920224),(191, 9368596776384),(127, 19446851439560)],[255,511]⟩])) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨19,6422039017021,0,49727278743188,[(47, 4621329779958)],[303,319,367,383,431,447,495,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3601931026993,0,29986522812992,[(303, 19740755930196),(63, 5391551409951)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,5250964419973,0,44438571789729,[(303, 8197522179336),(111, 5391551409951)],[367,383,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,2430856429945,0,21877707869505,[(367, 22560863920224),(319, 9368596776384),(127, 6161773039944)],[383,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3991182587076,0,33100535293656,[(303, 17015995009615),(175, 5391551409951)],[431,447,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,1171074597048,0,10539671373432,[(431, 22560863920224),(319, 19446851439560),(191, 6161773039944)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,2820107990028,0,25380971910252,[(431, 9368596776384),(367, 19446851439560),(239, 6161773039944)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(495, 25380971910252),(447, 10539671373432),(383, 21877707869505),(255, 6931994669937)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,303,319,367,383,431,447,495]⟩
def initial : Sparse.Cells := [(26, 144, 238840779219378),(25, 24, -439464262219194),(24, 30, -278886219007302),(23, 6, -162742063996848),(22, 45, -908785104631020),(21, 9, -331524743596653),(20, 12, -346662125540979),(19, 3, -129928064827341),(18, 45, -355793716247004),(17, 9, -231886655599533),(16, 12, -212150706744867),(15, 3, -100036638428205),(14, 24, -693951725050668),(13, 6, -258538553767026),(12, 9, -101557065446277),(11, 3, -78226399535595),(10, 9, -324480291193785),(9, 3, -143792054167215),(8, 6, -116251295224914),(7, 3, -58714526718819),(6, 3, -95792518491315),(5, 3, -92555822599155),(4, 1, -30280973494773),(3, 2, -60561946989546),(2, 1, -30282939153967),(1, 1, -30282939153967),(0, 1, -30283921983564)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,37,[]⟩,⟨5,34,[]⟩]
def batchB002 : List Choice := [⟨7,26,[]⟩,⟨15,10,[]⟩,⟨23,18,[17]⟩,⟨31,8,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,3,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,2,[]⟩,⟨239,0,[]⟩,⟨255,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R10306

namespace NOTTKernel.R10306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10306

namespace NOTTKernel.R10306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10306

namespace NOTTKernel.R10306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10306

namespace NOTTKernel.R10306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10306

namespace NOTTKernel.R10306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10306

namespace NOTTKernel.R10306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R10306

namespace NOTTKernel.R10306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10306
