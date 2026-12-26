import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05496
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,11,39],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032540121384,[],[[41506442121030000,7,4,5],[84935578789700000,4,6,7],[414486072054000000000,5,5,7],[4585513927946000000,27,8688],[40675151730000000,1,0],[40675151730000000,1,1],[40675151730000000,1,2],[40675151730000000,1,3],[40675151730000000,1,4],[40675151730000000,1,5],[40675151730000000,1,6],[40675151730000000,1,7]]⟩
def wire : List Int := (([8,6,-38316528542163,29,0,0,0,4618054049327,-27513083567676,0,1,1,0,4613986534154,-27513083567676,1,0,4067515173,2,1,1,4613986534154,0,1,0,4067515173,3,2,1,4609919018981,0,2,2,8135030346,1,8135030346,5,2,1,6056047709954,-27513083567676,1,1,-2884122351600,7,3,1,6051980194781] ++ ([0,2,5,12202545519,3,-4326183527400,9,2,1,4609919018981,-27513083567676,1,1,8135030346,11,3,1,4667684605167,0,2,9,-173296758558,3,-173296758558,13,3,1,6051980194781,-27513083567676,2,9,-4326183527400,5,12202545519,15,4,1,6109745780967,0,3,13,-231062344744,11,-5768244703200,7,-231062344744,23,4] ++ [1,865625848587,0,1,7,20745417384776,31,5,1,923391434773,0,2,23,-288827930930,15,25931771730970,37,3,1,9373652262776,-27513083567676,1,5,-9952813658466,39,4,1,9431417848962,0,2,37,-231062344744,7,-13517750616724,45,4,1,9369584747603,-27513083567676,2,37,16270060692,13,-13270418211288,47,5,1,9489183435148])) ++ ([0,3,45,-597993437725,39,-288827930930,15,-16897188270905,55,5,1,4245063502768,0,2,39,25931771730970,23,-16897188270905,63,6,1,4302829088954,0,3,55,-346593517116,47,31118126077164,31,-20276625925086,75,4,1,3752428200739,0,1,11,3661025617712,79,5,1,5194489376539,0,2,75,-7210305879000,15,4576282022140] ++ ([95,6,1,8135030345,0,2,79,31118126077164,31,5491538426568,111,6,1,8573927030720,0,2,79,-20276625925086,47,5491538426568,127,7,1,3387572684526,0,3,111,36304480423358,95,-23656063579267,63,6406794830996,167,5,1,6043845164436,0,1,39,16937863422630,175,6,1,6101610750622,0,2,167,-346593517116] ++ [47,20325436107156,183,6,1,857490818242,0,2,167,31118126077164,55,20325436107156,191,7,1,915256404428,0,3,183,-404359103302,175,36304480423358,63,23713008791682,239,7,1,5186354346194,0,2,175,6406794830996,111,23713008791682,255,8,1,0,0,3,239,41490834769552,191,7322051235424,127,27100581476208])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,167,175,183,191,239,255],29,255,-38316528542163,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4618054049327,-27513083567676,25078664795474,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,4613986534154,-27513083567676,25074597280301,[(0, 4067515173)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] [⟨2,4613986534154,0,25074597280301,[(0, 4067515173)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,4609919018981,0,25066462249955,[(2, 8135030346),(1, 8135030346)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6056047709954,-27513083567676,29404848322874,[(1, -2884122351600)],[5,7,13,15,23,31,37,39,45,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6051980194781,0,29392645777355,[(5, 12202545519),(3, -4326183527400)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4609919018981,-27513083567676,28926286592721,[(1, 8135030346)],[9,11,13,15,31,45,47,63,75,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4667684605167,0,29099583351279,[(9, -173296758558),(3, -173296758558)],[11,15,31,47,63,75,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6051980194781,-27513083567676,34636765709735,[(9, -4326183527400),(5, 12202545519)],[13,15,31,45,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6109745780967,0,34867828054479,[(13, -231062344744),(11, -5768244703200),(7, -231062344744)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,865625848587,0,8647228392579,[(7, 20745417384776)],[23,31,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,923391434773,0,8936056323509,[(23, -288827930930),(15, 25931771730970)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨12,9373652262776,-27513083567676,52943837625504,[(5, -9952813658466)],[37,39,45,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,9431417848962,0,53174899970248,[(37, -231062344744),(7, -13517750616724)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,9369584747603,-27513083567676,61555192666545,[(37, 16270060692),(13, -13270418211288)],[45,47,63,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,9489183435148,0,62153186104270,[(45, -597993437725),(39, -288827930930),(15, -16897188270905)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4245063502768,0,27243128239278,[(39, 25931771730970),(23, -16897188270905)],[55,63,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4302829088954,0,31035060027106,[(55, -346593517116),(47, 31118126077164),(31, -20276625925086)],[63,127,191,255]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3752428200739,0,27352338095105,[(11, 3661025617712)],[75,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,5194489376539,0,34562643974105,[(75, -7210305879000),(15, 4576282022140)],[79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,8135030345,0,3444517896941,[(79, 31118126077164),(31, 5491538426568)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,8573927030720,0,63405061899566,[(79, -20276625925086),(47, 5491538426568)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,3387572684526,0,27100581476208,[(111, 36304480423358),(95, -23656063579267),(63, 6406794830996)],[127,255]⟩] (List.replicate 39 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,6043845164436,0,38035818209286,[(39, 16937863422630)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,6101610750622,0,43626531658782,[(167, -346593517116),(47, 20325436107156)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,857490818242,0,6917692132122,[(167, 31118126077164),(55, 20325436107156)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,915256404428,0,7322051235424,[(183, -404359103302),(175, 36304480423358),(63, 23713008791682)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨27,5186354346194,0,41490834769552,[(175, 6406794830996),(111, 23713008791682)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 41490834769552),(191, 7322051235424),(127, 27100581476208)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(28, 189, 622654354399265),(27, 45, -1407454560319097),(26, 63, -407016341140607),(25, 11, -113429837092660),(24, 19, -709280457294256),(23, 4, -150627657422611),(22, 81, -2086398636175431),(21, 26, -1436441433397497),(20, 22, -232692009677559),(19, 11, -433623657209550),(18, 3, -104449791412470),(17, 33, -1052172514786677),(16, 7, -229552736728797),(15, 15, -862147967410521),(14, 3, -244028104459083),(13, 4, -218379111113131),(12, 1, -78662480604732),(11, 11, -201774662009061),(10, 3, -64209147726831),(9, 8, -344153204337200),(8, 2, -138841057492467),(7, 3, -115432868265606),(6, 1, -65817409564320),(5, 3, -126445399881159),(4, 1, -68709666946266),(3, 2, -76608651993288),(2, 1, -38312461026990),(1, 1, -65825544594666),(0, 1, -65829612109839)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,31,[]⟩,⟨3,26,[]⟩]
def batchB002 : List Choice := [⟨5,66,[]⟩,⟨7,18,[]⟩]
def batchB004 : List Choice := [⟨9,42,[]⟩,⟨11,8,[]⟩,⟨13,19,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,17,[]⟩,⟨31,4,[]⟩,⟨37,2,[]⟩,⟨39,0,[]⟩,⟨45,1,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,2,[]⟩,⟨175,0,[]⟩,⟨183,1,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB008))⟩
end NOTTKernel.R05496

namespace NOTTKernel.R05496
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05496

namespace NOTTKernel.R05496
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05496

namespace NOTTKernel.R05496
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05496

namespace NOTTKernel.R05496
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05496

namespace NOTTKernel.R05496
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05496

namespace NOTTKernel.R05496
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05496

namespace NOTTKernel.R05496
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05496

namespace NOTTKernel.R05496
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB008))
end NOTTKernel.R05496

namespace NOTTKernel.R05496
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,11,39],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05496
