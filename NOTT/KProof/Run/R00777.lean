import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,5,15],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003667964230,[],[[358450715709700000,0,1,2],[257629441975700000,0,4,5],[345671116789700000,0,5,6],[19124362762450000000,25,6,20,157],[5239948900000000,1,0],[5239948900000000,1,1],[5239948900000000,1,2],[5239948900000000,1,3],[5239948900000000,1,4],[5239948900000000,1,5],[5239948900000000,1,6]]⟩
def wire : List Int := (([7,4,-6231549254905,26,0,0,0,386155219479,0,0,1,1,1,385631224589,0,1,0,523994890,2,1,1,385631224589,0,1,0,523994890,3,2,1,385107229699,0,2,2,1047989780,1,1047989780,5,2,1,385107229699,0,1,1,3585555146877,7,3,1,384583234809] ++ ([0,2,5,1571984670,3,1571984670,9,2,1,385107229699,0,1,1,1047989780,11,3,1,384583234809,0,2,9,1571984670,3,1571984670,13,3,1,384583234809,0,2,9,3586079141767,5,1571984670,15,4,1,384059239919,0,3,13,2095979560,11,2095979560,7,2095979560,21,3] ++ [1,384583234809,0,1,5,1571984670,23,4,1,384059239919,0,2,21,2095979560,7,2095979560,29,4,1,384059239919,0,2,21,2095979560,13,2095979560,31,5,1,383535245029,0,3,29,2619974450,23,2619974450,15,2619974450,37,3,1,384583234809,0,1,5,2577866404427,39,4])) ++ ([1,384059239919,0,2,37,2095979560,7,2578390399317,45,4,1,384059239919,0,2,37,2095979560,13,2578390399317,47,5,1,383535245029,0,3,45,2619974450,39,2619974450,15,2578914394207,53,4,1,384059239919,0,2,37,2095979560,21,2095979560,55,5,1,383535245029,0,3,53,2619974450] ++ ([39,2619974450,23,2619974450,61,5,1,383535245029,0,3,53,2619974450,45,2619974450,29,2619974450,63,6,1,383011250139,0,4,61,3143969340,55,3143969340,47,3143969340,31,3143969340,79,5,1,1047989780,0,1,15,5371767418592,95,6,1,523994890,0,2,79,3143969340,31,5754778668731] ++ [111,6,1,523994890,0,2,79,2579438389097,47,2298067500834,127,7,1,0,0,3,111,3667964230,95,3667964230,63,2681078750973])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,79,95,111,127],26,127,-6231549254905,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,386155219479,0,2692082643663,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,79,95,111,127]⟩] (HAppend.hAppend [⟨1,385631224589,0,2691558648773,[(0, 523994890)],[1,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,79,95,111,127]⟩] [⟨2,385631224589,0,2691558648773,[(0, 523994890)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127]⟩])) (HAppend.hAppend [⟨3,385107229699,0,2690510658993,[(2, 1047989780),(1, 1047989780)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,385107229699,0,2690510658993,[(1, 3585555146877)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,384583234809,0,2688938674323,[(5, 1571984670),(3, 1571984670)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,385107229699,0,2690510658993,[(1, 1047989780)],[9,11,13,15,29,31,45,47,61,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,384583234809,0,2688938674323,[(9, 1571984670),(3, 1571984670)],[11,15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,384583234809,0,2688938674323,[(9, 3586079141767),(5, 1571984670)],[13,15,29,31,45,47,61,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,384059239919,0,2686842694763,[(13, 2095979560),(11, 2095979560),(7, 2095979560)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,384583234809,0,2688938674323,[(5, 1571984670)],[21,23,29,31,53,55,61,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,384059239919,0,2686842694763,[(21, 2095979560),(7, 2095979560)],[23,31,55,63,95,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,384059239919,0,2686842694763,[(21, 2095979560),(13, 2095979560)],[29,31,61,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,383535245029,0,2684222720313,[(29, 2619974450),(23, 2619974450),(15, 2619974450)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,384583234809,0,2306451419074,[(5, 2577866404427)],[37,39,45,47,53,55,61,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,384059239919,0,2304355439514,[(37, 2095979560),(7, 2578390399317)],[39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,384059239919,0,2304355439514,[(37, 2095979560),(13, 2578390399317)],[45,47,61,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,383535245029,0,2301735465064,[(45, 2619974450),(39, 2619974450),(15, 2578914394207)],[47,63,111,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨18,384059239919,0,2686842694763,[(37, 2095979560),(21, 2095979560)],[53,55,61,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,383535245029,0,2684222720313,[(53, 2619974450),(39, 2619974450),(23, 2619974450)],[55,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨20,383535245029,0,2684222720313,[(53, 2619974450),(45, 2619974450),(29, 2619974450)],[61,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,383011250139,0,2681078750973,[(61, 3143969340),(55, 3143969340),(47, 3143969340),(31, 3143969340)],[63,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,1047989780,0,6811933570,[(15, 5371767418592)],[79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,523994890,0,3667964230,[(79, 3143969340),(31, 5754778668731)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,523994890,0,3667964230,[(79, 2579438389097),(47, 2298067500834)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(111, 3667964230),(95, 3667964230),(63, 2681078750973)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,79,95,111]⟩
def initial : Sparse.Cells := [(25, 94, 58214184820244),(24, 23, 32988839577079),(23, 23, 25584735441123),(22, 8, 3917186371987),(21, 48, -129219896599242),(20, 8, -10808279716636),(19, 10, -27848378274183),(18, 2, -2707309878059),(17, 15, -26034866420194),(16, 3, -196523187453),(15, 4, -7431045230798),(14, 1, -67603708711),(13, 15, -64679282716549),(12, 3, -7925406446724),(11, 4, -17736222909826),(10, 1, -2643898128468),(9, 8, -39056952976749),(8, 2, -5287796256936),(7, 3, -18685215856695),(6, 1, -6229977270235),(5, 3, -15100708699598),(4, 1, -2645470113138),(3, 2, -12459954540470),(2, 1, -6231025260015),(1, 1, -6231025260015),(0, 1, -6231549254905)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,72,[]⟩]
def hB001P00000_1 : List Nat := [1]
def hB001P00000_2 : List Nat := [134,137]
def batchB001 : List Choice := [⟨2,147,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,54,[]⟩,⟨5,12,[]⟩,⟨7,12,[]⟩]
def batchB005 : List Choice := [⟨9,17,[]⟩,⟨11,10,[]⟩,⟨13,4,[]⟩,⟨15,4,[]⟩,⟨21,4,[]⟩,⟨23,4,[]⟩,⟨29,2,[]⟩,⟨31,2,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R00777

namespace NOTTKernel.R00777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00777

namespace NOTTKernel.R00777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00777

namespace NOTTKernel.R00777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00777

namespace NOTTKernel.R00777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00777

namespace NOTTKernel.R00777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 17032828949352284210257831039048521910950007087292866734606426557603094110866088544179457724998150707172998964173700946187752504903500432873290617507769111682724151911932964654130171098056578018786521188482781070214435551439050978393840414587967350207165570631965654357359412703648216931969170542341125826087607698523467088384978686425052284461340805719507341416735007257350977337318415835431274364616029067762752165511049128061766098694094587606403150926326510566195950341774185337408188904900419609)] 11 81813550465121074656927472544651266)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 12, 1611706435099593966360245800045433615823479908223848320634767275597344083715157468219320437868726617200423584797786078800502441756263024623980228025921456457815912969821540736354994712109066531960279263937704450667066924873149778783060817163671131124101268897525517394208028455992262991903184914378180285133472679923345090601590653222577692709674350248601121799121907233253905382402531972205275919264759833)] 2 63511),(Sparse.frame 126 [(2251799813685248, 14, 174042889020118546579610161886664874889946116301142344905875195712023812769391662093457030128670016828571600075290104050594808062754536182041358828615129966154112378604940230204252305032960732327104959463339112112562655604173819641454915731252683664685334293045647849270846018742349962134587205953334651805482283980588862859880329318526364318051194040865338699129805743666274374014722537454735725219200769657549560010996718239970103384545387332141598795373734448649893347353)] 8 9524350807201242383677451),(Sparse.frame 127 [(1125899906842624, 15, 17032828949352284210257831039048521910950007087292866734606426557603094110866088544179457724998150707172998964173700946187752504903500432873290617507769111682724151911932964654130171098056578018786521188482781070214435551439050978393840414587967350207165570631965654357359412703648216931969170542341125826087607698523467088384978686425052284461340805719507341416735007257350977337318415835431274364616029067762752165511049128061766098694094587606403150926326510566195950341774185337408188904900419609)] 9 19505870453148144401771419655)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 147 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 51 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00777

namespace NOTTKernel.R00777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R00777

namespace NOTTKernel.R00777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00777

namespace NOTTKernel.R00777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00777

namespace NOTTKernel.R00777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R00777

namespace NOTTKernel.R00777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,5,15],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00777
