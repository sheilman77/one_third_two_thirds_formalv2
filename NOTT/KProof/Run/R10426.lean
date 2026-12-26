import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,63,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018281160495,[],[[285327288991100000,4,4,5],[132510142527700000,2,6,7],[22828009360030000,7,7,8],[221372332353200000,6,8],[20312400550000000,1,0],[20312400550000000,1,1],[20312400550000000,1,2],[20312400550000000,1,3],[20312400550000000,1,4],[20312400550000000,1,5],[20312400550000000,1,6],[20312400550000000,1,7],[20312400550000000,1,8]]⟩
def wire : List Int := (([9,7,-19228452338174,26,0,0,0,2232004484023,0,0,1,1,0,2229973243968,0,1,0,2031240055,2,1,0,2229973243968,0,1,0,2031240055,3,2,1,2227942003913,0,2,2,4062480110,1,4062480110,5,2,1,3001208445646,0,1,1,-1542470403356,7,3,1,3206895471977] ++ ([0,2,5,-617061078993,3,-2936860404192,15,4,1,3412582498308,0,1,7,-822748105324,23,4,1,143873075626,0,1,7,12252089585404,31,5,1,349560101957,0,2,23,-1028435131655,15,15315111981755,47,5,1,6056105881779,0,1,15,-13217616917355,63,6,1,2993083485428,0,2,47,18378134378106] ++ [31,-15861140300826,111,6,1,3403871791170,0,1,47,15913404543654,127,7,1,340849394819,0,2,111,21441156774457,63,18565638634263,191,7,1,2791063987281,0,1,63,1414136487029,255,8,1,138829896672,0,2,191,21217872724872,127,1616155985176,261,3,1,2862378548974,0,1,5,416489690016,263,4])) ++ ([1,3068065575305,0,2,261,-822748105324,7,555319586688,271,5,1,3273752601636,0,2,263,-1028435131655,15,694149483360,279,5,1,5043178954,0,2,263,15315111981755,23,694149483360,287,6,1,210730205285,0,3,279,-1234122157986,271,18378134378106,31,832979380032,303,6,1,5917275985107,0,2,271,-15861140300826] ++ ([47,832979380032,319,7,1,2854253588756,0,3,303,21441156774457,287,-18504663684297,63,971809276704,367,7,1,3265041894498,0,2,303,18565638634263,111,971809276704,383,8,1,202019498147,0,3,367,24504179170808,319,21217872724872,127,1110639173376,447,8,1,2652234090609,0,2,319,1616155985176,191,1110639173376,511,9] ++ [1,0,0,3,447,23870106815481,383,1818175483323,255,1249469070048])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,261,263,271,279,287,303,319,367,383,447,511],26,511,-19228452338174,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2232004484023,0,13312734750649,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,261,263,271,279,287,303,319,367,383,447,511]⟩] (HAppend.hAppend [⟨1,2229973243968,0,13310703510594,[(0, 2031240055)],[1,3,5,7,15,23,31,47,63,111,127,191,255,261,263,271,279,287,303,319,367,383,447,511]⟩] [⟨2,2229973243968,0,13310703510594,[(0, 2031240055)],[2,3,7,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩])) (HAppend.hAppend [⟨3,2227942003913,0,13306641030484,[(2, 4062480110),(1, 4062480110)],[3,7,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3001208445646,0,15626440355683,[(1, -1542470403356)],[5,7,15,23,31,47,63,111,127,191,255,261,263,271,279,287,303,319,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3206895471977,0,16243501434676,[(5, -617061078993),(3, -2936860404192)],[7,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,3412582498308,0,20679475885685,[(7, -822748105324)],[15,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,143873075626,0,3991411849272,[(7, 12252089585404)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,349560101957,0,5364363903930,[(23, -1028435131655),(15, 15315111981755)],[31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,6056105881779,0,39809398067593,[(15, -13217616917355)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,2993083485428,0,21431263689487,[(47, 18378134378106),(31, -15861140300826)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨11,3403871791170,0,24306781829681,[(47, 15913404543654)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,340849394819,0,2865625055224,[(111, 21441156774457),(63, 18565638634263)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,2791063987281,0,22467341794920,[(63, 1414136487029)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,138829896672,0,1249469070048,[(191, 21217872724872),(127, 1616155985176)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨15,2862378548974,0,17789626242343,[(5, 416489690016)],[261,263,271,279,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,3068065575305,0,18612374347667,[(261, -822748105324),(7, 555319586688)],[263,271,279,287,303,319,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3273752601636,0,22909518902004,[(263, -1028435131655),(15, 694149483360)],[271,287,303,319,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,5043178954,0,3297262365912,[(263, 15315111981755),(23, 694149483360)],[279,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,210730205285,0,4531384523898,[(279, -1234122157986),(271, 18378134378106),(31, 832979380032)],[287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,5917275985107,0,44477204982652,[(271, -15861140300826),(47, 832979380032)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,2854253588756,0,23036048208195,[(303, 21441156774457),(287, -18504663684297),(63, 971809276704)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨22,3265041894498,0,26322354654131,[(303, 18565638634263),(111, 971809276704)],[367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,202019498147,0,1818175483323,[(367, 24504179170808),(319, 21217872724872),(127, 1110639173376)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,2652234090609,0,23870106815481,[(319, 1616155985176),(191, 1110639173376)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 23870106815481),(383, 1818175483323),(255, 1249469070048)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,111,127,191,255,261,263,271,279,287,303,319,367,383,447]⟩
def initial : Sparse.Cells := [(25, 133, 334844672231103),(24, 48, -972682778298865),(23, 64, 28986642529676),(22, 13, -243285496346767),(21, 39, -856317192041629),(20, 10, -371772038457564),(19, 20, -135491080510286),(18, 7, -50818807273147),(17, 7, -155417508798971),(16, 4, -85213581781589),(15, 1, -20352401811459),(14, 21, -9826400546476),(13, 9, -189391422239484),(12, 12, -30789704652952),(11, 3, -60085272061945),(10, 9, -202118650622745),(9, 3, -107825485692907),(8, 6, -54260726259200),(7, 3, -28948121868658),(6, 3, -68172634940842),(5, 3, -65704390624870),(4, 1, -20768891501475),(3, 2, -38444717236018),(2, 1, -19226421098119),(1, 1, -19226421098119),(0, 1, -19228452338174)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,28,[]⟩,⟨5,26,[]⟩,⟨7,24,[]⟩,⟨15,6,[]⟩]
def batchB004 : List Choice := [⟨23,22,[]⟩,⟨31,5,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨261,7,[]⟩,⟨263,6,[]⟩,⟨271,2,[]⟩,⟨279,4,[]⟩,⟨287,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10426

namespace NOTTKernel.R10426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10426

namespace NOTTKernel.R10426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10426

namespace NOTTKernel.R10426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10426

namespace NOTTKernel.R10426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10426

namespace NOTTKernel.R10426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10426

namespace NOTTKernel.R10426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10426

namespace NOTTKernel.R10426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,63,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10426
