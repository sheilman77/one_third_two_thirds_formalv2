import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,1,5],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004245091387,[],[[61783957973800000,0,1,2],[470142810536700000,0,3,4],[417732300941600000,0,4,5],[12585232637000000,2,1,2],[2524121679710000000,1,5],[7075152310000000,1,0],[7075152310000000,1,1],[7075152310000000,1,2],[7075152310000000,1,3],[7075152310000000,1,4]]⟩
def wire : List Int := (([6,3,-4874894215625,18,0,0,0,255949744126,0,0,1,1,1,255242228895,0,1,0,707515231,2,1,1,3537576155,0,1,0,252412167971,3,2,1,2830060924,0,2,2,1415030462,1,504824335942,5,2,1,506239366404,0,1,1,115845304720,7,3,1,253827198433] ++ [0,2,5,757236503913,3,-752991412527,15,4,1,253119683202,0,1,7,2830060924,17,2,1,254534713664,0,1,1,4702843135829,19,3,1,2122545693,0,2,17,757236503913,3,4703550651060,21,3,1,505531851173,0,2,17,-135151832789,5,4703550651060,23,4,1,253119683202,0,3]) ++ ([21,1009648671884,19,-1003988550036,7,4704258166291,31,5,1,252412167971,0,2,23,3537576155,15,3537576155,37,3,1,253827198433,0,1,5,4934559513329,39,4,1,1415030462,0,2,37,1009648671884,7,5186971681300,47,5,1,707515231,0,2,39,3537576155,15,5439383849271,53,4,1,253119683202] ++ [0,2,37,4704258166291,21,1009648671884,55,5,1,707515231,0,3,53,1262060839855,39,4704965681522,23,1262060839855,63,6,1,0,0,3,55,4245091386,47,4245091386,31,1514473007826]))
def view : Image := ⟨[0,1,2,3,5,7,15,17,19,21,23,31,37,39,47,53,55,63],18,63,-4874894215625,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,255949744126,0,1021676430811,[],[0,1,2,3,5,7,15,17,19,21,23,31,37,39,47,53,55,63]⟩] [⟨1,255242228895,0,1272673568320,[(0, 707515231)],[1,3,5,7,15,17,19,21,23,31,37,39,47,53,55,63]⟩]) (HAppend.hAppend [⟨2,3537576155,0,769264262840,[(0, 252412167971)],[2,3,7,15,19,23,31,39,47,55,63]⟩] [⟨3,2830060924,0,767849232378,[(2, 1415030462),(1, 504824335942)],[3,7,15,19,23,31,39,47,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,506239366404,0,2278077148818,[(1, 115845304720)],[5,7,15,21,23,31,37,39,47,53,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,253827198433,0,1520840644905,[(5, 757236503913),(3, -752991412527)],[7,15,23,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,253119683202,0,1518010583981,[(7, 2830060924)],[15,31,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,254534713664,0,1019553885118,[(1, 4702843135829)],[17,19,21,23,31,53,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2122545693,0,262317381205,[(17, 757236503913),(3, 4703550651060)],[19,23,31,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,505531851173,0,2275954603125,[(17, -135151832789),(5, 4703550651060)],[21,23,31,53,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,253119683202,0,1266305931241,[(21, 1009648671884),(19, -1003988550036),(7, 4704258166291)],[23,31,55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,252412167971,0,1514473007826,[(23, 3537576155),(15, 3537576155)],[31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,253827198433,0,1017431339425,[(5, 4934559513329)],[37,39,47,53,55,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,1415030462,0,7782667541,[(37, 1009648671884),(7, 5186971681300)],[39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,707515231,0,4245091386,[(39, 3537576155),(15, 5439383849271)],[47,63]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,253119683202,0,1266305931241,[(37, 4704258166291),(21, 1009648671884)],[53,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,707515231,0,4245091386,[(53, 1262060839855),(39, 4704965681522),(23, 1262060839855)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,0,0,0,[(55, 4245091386),(47, 4245091386),(31, 1514473007826)],[63]⟩])))))).toArray,[1,2,3,5,7,15,17,19,21,23,31,37,39,47,53,55]⟩
def initial : Sparse.Cells := [(17, 33, 46413040999401),(16, 15, 40754151997149),(15, 3, 6538487485746),(14, 7, 4092539671726),(13, 4, 2249264734980),(12, 1, 176218117655),(11, 11, -15186245766052),(10, 8, -736132188070),(9, 2, -361286141968),(8, 3, 1002564859824),(7, 1, -171343564565),(6, 3, -14489026915687),(5, 3, -14497517098459),(4, 1, -4758341395674),(3, 2, -8990429381644),(2, 1, -4622482047654),(1, 1, -4874186700394),(0, 1, -4874894215625)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,91,[1,39,40,44,59,60,64,72,73,75,79,80,84,85,86]⟩]
def hB001P00000_1 : List Nat := [1,2,3,34,35,41,54,55,66,67,68,70,74,75,88,89,95,96]
def hB001P00000_2 : List Nat := [97,102,106,107,113,114,115,119,121,123,125,126,141,142,148,152,153,159,160,161,165,167,170,174,175,176,178,180,183,184,185,186,188,189,191,192]
def hB001P00000_3 : List Nat := [194,195,197]
def batchB001 : List Choice := [⟨2,198,(HAppend.hAppend hB001P00000_1 (HAppend.hAppend hB001P00000_2 hB001P00000_3))⟩]
def batchB002 : List Choice := [⟨3,56,[1,2,15,16,26,27,28,33,37,38,39,44,45,46,47,49,51,53,55]⟩,⟨5,13,[8,9,10]⟩,⟨7,16,[6,7,8,12,14]⟩]
def batchB005 : List Choice := [⟨15,17,[1,2,3,7,8,10,11,13,14,16]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R07540

namespace NOTTKernel.R07540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07540

namespace NOTTKernel.R07540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07540

namespace NOTTKernel.R07540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07540

namespace NOTTKernel.R07540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07540

namespace NOTTKernel.R07540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 11, 141275791940890834420790589171373394757335468511031349850496172581373656062968439126929398220028285190174909296216996160684040329030883526060203053432429484962709892855053682562669416657590799102474005678258204245600916958959075660430639784907058075499910391289448958056402739857049880861518984027229534741923922252510865925556340760605830546450776411171520529)] 4 128878385154)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 123 [(4503599627370496, 4, 180742248351051756548505042636663275462798180595583229972504616594057864446199075177946975313990139911031734340036740378745138115521896465)] 2 63503),(Sparse.frame 124 [(2251799813685248, 4, 1498326427026440356008111177174821629395562822247495844218509440862320057489510475472958374422446519803778675523258128138305359207227409)] 1 31),(Sparse.frame 126 [(1125899906842624, 11, 296049895921100649519440501725440331886263081727104407536835560713329682729223274850252336129485506007316194419863499408216230584247739793255576267723134513595700640516383682345232553597493061442140427000663237711305348394047160986854242945305762682835771477932870910312380277206285287652973789244797497699685162203822711151093633340200456136108104400201845575372817)] 2 30727),(Sparse.frame 127 [(562949953421312, 11, 141275791940890834420790589171373394757335468511031349850496172581373656062968439126929398220028285190174909296216996160684040329030883526060203053432429484962709892855053682562669416657590799102474005678258204245600916958959075660430639784907058075499910391289448958056402739857049880861518984027229534741923922252510865925556340760605830546450776411171520529)] 3 62928899)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB001P00000_2 : Sparse.Jobs := [(Sparse.frame 122 [(562949953421312, 2, 157806467061571211333489642452552511786342759806115531033040683025)] 1 31),(Sparse.frame 125 [(562949953421312, 4, 24431665737754794609419215382360892524168763981903355362565878400532095344958760701406404748352056420179216486458980209508698333201)] 1 31),(Sparse.frame 126 [(562949953421312, 4, 25867838696692258675907289082315379772678528023757311510118531434091851346920179957641721304031866381426738481930462410374661423121)] 1 31)]
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 sB001P00000_2 192 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 sB001P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_3 : Sparse.Segment view sB001P00000_2 192 hB001P00000_3 [] 198 :=
  FilterStep.segment view sB001P00000_2 192 hB001P00000_3 [] 6 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07540

namespace NOTTKernel.R07540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 (Sparse.join passB001P00000_2 passB001P00000_3))
end NOTTKernel.R07540

namespace NOTTKernel.R07540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07540

namespace NOTTKernel.R07540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07540

namespace NOTTKernel.R07540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R07540

namespace NOTTKernel.R07540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,1,5],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07540
