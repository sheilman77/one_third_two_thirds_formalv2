import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,0,1,3,9],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003421638048,[],[[316136479309800000,0,0,1],[354399595595600000,0,1,2],[293379257038400000,0,2,3],[18784642172400000,0,3,4],[3675318074500000,4,2,3],[1368173511010000000,1,5],[5702730080000000,1,0],[5702730080000000,1,1],[5702730080000000,1,2],[5702730080000000,1,3],[5702730080000000,1,4]]⟩
def wire : List Int := (([6,3,-4284384167316,22,0,0,0,142344347698,0,0,1,1,1,144449706249,0,1,0,-2105358551,2,1,1,141774074690,0,1,0,3161935066106,3,2,1,143879433241,0,2,2,-4210717102,1,1140546016,4,1,1,102345262387,0,1,0,3583995041267,5,2,1,104450620938] ++ [0,2,4,-4210717102,1,3623994126578,6,2,1,101774989379,0,2,4,3162505339114,2,79998170622,7,3,1,103880347930,0,3,6,-6316075653,5,1710819024,3,119997255933,9,2,1,177956982428,0,1,1,2866778018026,11,3,1,177386709420,0,2,9,1710819024,3,2833270741847,13,3]) ++ ([1,137957897117,0,2,9,3663993211889,5,-100521828537,15,4,1,137387624109,0,3,13,2281092032,11,159996341244,7,-134029104716,19,3,1,143309160233,0,1,3,189557240748,23,4,1,103310074922,0,2,19,159996341244,7,190127513756,27,4,1,176816436412,0,2,19,2799763465668,11,2281092032] ++ ([31,5,1,136817351101,0,3,27,199995426555,23,-167536380895,15,2851365040,41,3,1,41139631327,0,1,9,410452053303,43,4,1,40569358319,0,2,41,2281092032,11,547269404404,45,4,1,1140546016,0,2,41,3703992297200,13,547269404404,47,5,1,570273008,0,3,45,2851365040] ++ [43,199995426555,15,684086755505,59,5,1,39999085311,0,2,43,2851365040,27,684086755505,63,6,1,0,0,3,59,239994511866,47,3421638048,31,820904106606])))
def view : Image := ⟨[0,1,2,3,4,5,6,7,9,11,13,15,19,23,27,31,41,43,45,47,59,63],22,63,-4284384167316,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,142344347698,0,672511732235,[],[0,1,2,3,4,5,6,7,9,11,13,15,19,23,27,31,41,43,45,47,59,63]⟩] [⟨1,144449706249,0,674617090786,[(0, -2105358551)],[1,3,5,7,9,11,13,15,19,23,27,31,41,43,45,47,59,63]⟩]) (HAppend.hAppend [⟨2,141774074690,0,627161383806,[(0, 3161935066106)],[2,3,6,7,11,15,19,23,27,31,43,47,59,63]⟩] [⟨3,143879433241,0,673476544770,[(2, -4210717102),(1, 1140546016)],[3,7,11,15,19,23,27,31,43,47,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨4,102345262387,0,448809861853,[(0, 3583995041267)],[4,5,6,7,13,15,23,31,45,47,63]⟩] [⟨5,104450620938,0,453020578955,[(4, -4210717102),(1, 3623994126578)],[5,7,13,15,23,31,45,47,63]⟩]) (HAppend.hAppend [⟨6,101774989379,0,547163213184,[(4, 3162505339114),(2, 79998170622)],[6,7,15,23,31,47,63]⟩] (HAppend.hAppend [⟨7,103880347930,0,553479288837,[(6, -6316075653),(5, 1710819024),(3, 119997255933)],[7,15,23,31,47,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,177956982428,0,616150209938,[(1, 2866778018026)],[9,11,13,15,27,31,41,43,45,47,59,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,177386709420,0,750686469007,[(9, 1710819024),(3, 2833270741847)],[11,15,27,31,43,47,59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,137957897117,0,553542407492,[(9, 3663993211889),(5, -100521828537)],[13,15,31,45,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,137387624109,0,687508393553,[(13, 2281092032),(11, 159996341244),(7, -134029104716)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,143309160233,0,813364066955,[(3, 189557240748)],[19,23,27,31,59,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,103310074922,0,653367725711,[(19, 159996341244),(7, 190127513756)],[23,31,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,176816436412,0,924081267371,[(19, 2799763465668),(11, 2281092032)],[27,31,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,136817351101,0,820904106606,[(27, 199995426555),(23, -167536380895),(15, 2851365040)],[31,63]⟩]) (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨16,41139631327,0,205698156635,[(9, 410452053303)],[41,43,45,47,59,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,40569358319,0,203417064603,[(41, 2281092032),(11, 547269404404)],[43,47,59,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,1140546016,0,6273003088,[(41, 3703992297200),(13, 547269404404)],[45,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,570273008,0,3421638048,[(45, 2851365040),(43, 199995426555),(15, 684086755505)],[47,63]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨20,39999085311,0,239994511866,[(43, 2851365040),(27, 684086755505)],[59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,0,0,0,[(59, 239994511866),(47, 3421638048),(31, 820904106606)],[63]⟩]))))))).toArray,[1,2,3,4,5,6,7,9,11,13,15,19,23,27,31,41,43,45,47,59]⟩
def initial : Sparse.Cells := [(21, 54, 17105143414693),(20, 9, 2313208972584),(19, 20, 7571151653530),(18, 4, 5012683860408),(17, 4, -528638152580),(16, 1, -1009259454538),(15, 25, -15530203244325),(14, 5, -589992112521),(13, 8, -8700791311161),(12, 2, -5032894316667),(11, 12, -5933322286738),(10, 3, 676142804534),(9, 3, -1163468003286),(8, 1, -1419711507841),(7, 6, -5128654759518),(6, 2, 1419665282477),(5, 2, -1367095242440),(4, 1, -700389126049),(3, 2, -5412008798163),(2, 1, -1122449101210),(1, 1, -4286489525867),(0, 1, -4284384167316)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,29,43,67,68,69,75,90]
def hB000P00000_2 : List Nat := [100,103,107,108,109,120,121,122,123,124,128,129,131,132,134,135,137,138,140]
def batchB000 : List Choice := [⟨1,141,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,18,[]⟩,⟨3,21,[]⟩,⟨4,2,[]⟩,⟨5,3,[]⟩,⟨6,0,[]⟩,⟨7,2,[]⟩,⟨9,27,[4,5,6,7,8,12,13,14,16,17,18,20,21,23,24,26]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,4,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]
def batchB015 : List Choice := [⟨41,42,[1,2,3,4,5,6,10,11,12,13,15,16,17,18,20,21,22,23,27,28,29,30,32,33,34,35,37,38,39,41]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB015))⟩
end NOTTKernel.R00037

namespace NOTTKernel.R00037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00037

namespace NOTTKernel.R00037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00037

namespace NOTTKernel.R00037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00037

namespace NOTTKernel.R00037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 18, 178885904939990386853157858689987177434397043541638676474951072921346369988077281748471670409138480639567956269381685727585436909596267382986765039691836649930540037194181030667332511916935591466664533012392281268636165602709779304458554150842271065380143278266367180515412200611341001404362101098689994534649665860631451931732661660121795674829910380318505837790190461328085066367609782434061871589561829557261247218571437664065826154794031738796834162238581478863607720518094582797839395497833283809260687572910586209206503368076573784747468926647248497841927653389330765996053)] 8 6197442610685288984352769)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 6, 304467758873648316620594882487846941564614747533720134078699069183477179331236935925887143451291862163059860962235875518211270470186732478565417982740687027878308322358839131844616142606368235541)] 1 23),(Sparse.frame 126 [(562949953421312, 12, 175358929721625881516215000473655881864144044867944532167392393590228800089374124707100003780212484882882886855705521659668410910741667051627433249633006246926755780899658922937079961149090616595910423307758272846468161018397035144735124031430171432487530189070845005756654722297445597676659152978936679963585439226480623297904729217929857877344806468215812263921972958067634011277152027443221)] 1 23),(Sparse.frame 127 [(281474976710656, 18, 178885904939990386853157858689987177434397043541638676474951072921346369988077281748471670409138480639567956269381685727585436909596267382986765039691836649930540037194181030667332511916935591466664533012392281268636165602709779304458554150842271065380143278266367180515412200611341001404362101098689994534649665860631451931732661660121795674829910380318505837790190461328085066367609782434061871589561829557261247218571437664065826154794031738796834162238581478863607720518094582797839395497833283809260687572910586209206503368076573784747468926647248497841927653389330765996053)] 6 1477585461303064581)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 141 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 45 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00037

namespace NOTTKernel.R00037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00037

namespace NOTTKernel.R00037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00037

namespace NOTTKernel.R00037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00037

namespace NOTTKernel.R00037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB015))
end NOTTKernel.R00037

namespace NOTTKernel.R00037
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,0,1,3,9],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00037
