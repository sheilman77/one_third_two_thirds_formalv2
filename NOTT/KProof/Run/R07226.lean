import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,47,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001869278131,[],[[210055830633100000,0,3,4],[387592698000800000,0,6,7],[313826997812600000,0,7,8],[9530128455200000,4,7,8],[39497172549200000000,26,8,20,177],[2076975700000000,1,0],[2076975700000000,1,1],[2076975700000000,1,2],[2076975700000000,1,3],[2076975700000000,1,4],[2076975700000000,1,5],[2076975700000000,1,6],[2076975700000000,1,7],[2076975700000000,1,8]]⟩
def wire : List Int := (([9,1,-10007419322307,23,0,0,0,791812729112,0,0,1,1,1,791605031542,0,1,0,207697570,2,1,1,791605031542,0,1,0,207697570,3,2,1,791397333972,0,2,2,415395140,1,415395140,5,2,1,791397333972,0,1,1,415395140,7,3,1,791189636402] ++ [0,2,5,623092710,3,623092710,11,3,1,791189636402,0,1,3,623092710,15,4,1,790981938832,0,2,11,830790280,7,830790280,21,3,1,791189636402,0,1,5,2101181399041,23,4,1,790981938832,0,2,21,830790280,7,2101389096611,31,5,1,790774241262,0,2]) ++ ([23,1038487850,15,1038487850,47,5,1,797712174778,0,1,15,-33651179730,63,6,1,804442410724,0,2,47,-40381415676,31,-82009016772,87,5,1,790774241262,0,1,23,1038487850,95,6,1,790566543692,0,2,87,1246185420,31,1246185420,127,7,1,804234713154,0,2,95,-95677186234] ++ ([63,1453882990,175,6,1,695265259141,0,1,47,4490608473830,191,7,1,701995495087,0,2,175,-47111651622,63,4593055389467,255,8,1,701787797517,0,2,191,1661580560,127,819575325096,319,7,1,102654613207,0,1,63,8050784560745,383,8,1,102446915637,0,2,319,1661580560,127,8752572358262] ++ [447,8,1,207697570,0,2,319,4695502305104,191,5614302380136,511,9,1,0,0,3,447,1869278130,383,922022240733,255,6316090177653])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,319,383,447,511],23,511,-10007419322307,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,791812729112,0,7044349965485,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,319,383,447,511]⟩] [⟨1,791605031542,0,7044142267915,[(0, 207697570)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,791605031542,0,7044142267915,[(0, 207697570)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,319,383,447,511]⟩] (HAppend.hAppend [⟨3,791397333972,0,7043726872775,[(2, 415395140),(1, 415395140)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,791397333972,0,7043726872775,[(1, 415395140)],[5,7,15,21,23,31,47,63,87,95,127,175,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,791189636402,0,7043103780065,[(5, 623092710),(3, 623092710)],[7,15,23,31,47,63,87,95,127,175,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,791189636402,0,7043103780065,[(3, 623092710)],[11,15,31,47,63,95,127,175,191,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,790981938832,0,7042272989785,[(11, 830790280),(7, 830790280)],[15,31,47,63,95,127,175,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,791189636402,0,7043103780065,[(5, 2101181399041)],[21,23,31,63,87,95,127,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,790981938832,0,7042272989785,[(21, 830790280),(7, 2101389096611)],[23,31,63,87,95,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,790774241262,0,7041234501935,[(23, 1038487850),(15, 1038487850)],[31,63,95,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,797712174778,0,7096737970063,[(15, -33651179730)],[47,63,127,175,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,804442410724,0,7137119385739,[(47, -40381415676),(31, -82009016772)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨13,790774241262,0,7041234501935,[(23, 1038487850)],[87,95,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,790566543692,0,7039988316515,[(87, 1246185420),(31, 1246185420)],[95,127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,804234713154,0,7135665502749,[(95, -95677186234),(63, 1453882990)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨16,695265259141,0,5569060006644,[(47, 4490608473830)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,701995495087,0,5616171658266,[(175, -47111651622),(63, 4593055389467)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,701787797517,0,6316090177653,[(191, 1661580560),(127, 819575325096)],[255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,102654613207,0,923683821293,[(63, 8050784560745)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨20,102446915637,0,922022240733,[(319, 1661580560),(127, 8752572358262)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,207697570,0,1869278130,[(319, 4695502305104),(191, 5614302380136)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 1869278130),(383, 922022240733),(255, 6316090177653)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(22, 120, 31842685977371),(21, 33, 55902138547359),(20, 41, -30947947439575),(19, 14, -20060473514072),(18, 46, -321516251350794),(17, 19, -96446165432609),(16, 5, -27741925262535),(15, 27, -247230189726417),(14, 13, -113235283302733),(13, 4, -31614982209704),(12, 14, -132771457364502),(11, 5, -50194967631685),(10, 9, -81636501503489),(9, 4, -31619136161104),(8, 1, -7905614830556),(7, 5, -50026711733035),(6, 2, -20012346273774),(5, 3, -30018519410661),(4, 1, -10006796229597),(3, 2, -20013592459194),(2, 1, -10007211624737),(1, 1, -10007211624737),(0, 1, -10007419322307)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,72,[]⟩]
def batchB001 : List Choice := [⟨2,57,[]⟩]
def batchB002 : List Choice := [⟨3,44,[]⟩,⟨5,31,[]⟩]
def batchB004 : List Choice := [⟨7,21,[]⟩,⟨11,25,[]⟩,⟨15,13,[]⟩,⟨21,7,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨47,4,[]⟩,⟨63,3,[]⟩,⟨87,4,[]⟩]
def batchB013 : List Choice := [⟨95,3,[]⟩,⟨127,2,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨319,1,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB013)))⟩
end NOTTKernel.R07226

namespace NOTTKernel.R07226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07226

namespace NOTTKernel.R07226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07226

namespace NOTTKernel.R07226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07226

namespace NOTTKernel.R07226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07226

namespace NOTTKernel.R07226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07226

namespace NOTTKernel.R07226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07226

namespace NOTTKernel.R07226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07226

namespace NOTTKernel.R07226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07226

namespace NOTTKernel.R07226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB013)))
end NOTTKernel.R07226

namespace NOTTKernel.R07226
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,47,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07226
