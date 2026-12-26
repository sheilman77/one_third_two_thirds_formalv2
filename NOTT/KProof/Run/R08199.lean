import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,11,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052968830500,[],[[18887225211620000,7,4,5],[175940616782700000,4,5,6],[31759356555060000,7,6,7],[17652915934380000000,1,8],[1416529487679000000000,5,7,8],[58854256110000000,1,0],[58854256110000000,1,1],[58854256110000000,1,2],[58854256110000000,1,3],[58854256110000000,1,4],[58854256110000000,1,5],[58854256110000000,1,6],[58854256110000000,1,7]]⟩
def wire : List Int := ((([9,7,-16192805740490,34,0,0,0,1812374998322,0,0,1,1,0,1806489572711,0,1,0,5885425611,2,1,0,1806489572711,0,1,0,5885425611,3,2,1,1800604147100,0,2,2,11770851222,1,11770851222,5,2,1,2398130898753,0,1,1,-1183282652084,7,3,1,2392245473142] ++ [0,2,5,17656276833,3,-1774923978126,11,3,1,4000627016345,0,1,3,-6600068607735,15,4,1,4720353111405,0,2,11,-2878904380240,7,-9312430553052,21,3,1,34080969346,0,1,5,7092149788221,23,4,1,28195543735,0,2,21,23541702444,7,9456199717628,31,5,1,2356303181998,0,2]) ++ ([23,-11640538191315,15,11820249647035,37,3,1,2393477057460,0,1,5,13961523879,39,4,1,2387591631849,0,2,37,23541702444,7,18615365172,47,5,1,4715699270112,0,2,39,-11640538191315,15,23269206465,53,4,1,29427128053,0,2,37,9456199717628,21,18615365172,55,5,1,23541702442,0,3] ++ [53,29427128055,39,11820249647035,23,23269206465,63,6,1,2351649340705,0,3,55,-13968645829578,47,14184299576442,31,27923047758,79,5,1,2380474621922,0,1,15,11699392447415,95,6,1,16424692515,0,2,79,14184299576442,31,14039270936898,111,6,1,2375820780629,0,2,79,27923047758,47,14039270936898,127,7])) ++ (([1,11770851222,0,3,111,16548349505849,95,32576889051,63,16379149426381,139,4,1,4337618270882,0,1,11,-1347965018148,143,5,1,5057344365942,0,2,139,-3598630475300,15,-1684956272685,159,6,1,2693294436535,0,2,143,14184299576442,31,-2021947527222,175,6,1,5052690524649,0,2,143,27923047758,47,-2021947527222] ++ [191,7,1,2688640595242,0,3,175,16548349505849,159,32576889051,63,-2358938781759,207,6,1,2717465876459,0,2,143,14039270936898,79,-2021947527222,223,7,1,353415947052,0,3,207,16548349505849,159,16379149426381,95,-2358938781759,239,7,1,2712812035166,0,3,207,32576889051,175,16379149426381,111,-2358938781759,255,8]) ++ ([1,348762105759,0,4,239,18912399435256,223,37230730344,191,18719027915864,127,-2695930036296,431,7,1,4703928418890,0,1,175,2441334740313,447,8,1,2339878489483,0,2,431,18912399435256,191,2790096846072,495,8,1,2364049929407,0,2,431,18719027915864,239,2790096846072,511,9,1,0,0,3,495,21276449364663] ++ [447,21058906405347,255,3138858951831])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,431,447,495,511],34,511,-16192805740490,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1812374998322,0,8812532814361,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,431,447,495,511]⟩] [⟨1,1806489572711,0,8806647388750,[(0, 5885425611)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,431,447,495,511]⟩]) (HAppend.hAppend [⟨2,1806489572711,0,10567285140893,[(0, 5885425611)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,431,447,495,511]⟩] [⟨3,1800604147100,0,10555514289671,[(2, 11770851222),(1, 11770851222)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2398130898753,0,9989930040834,[(1, -1183282652084)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2392245473142,0,12330438267797,[(5, 17656276833),(3, -1774923978126)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4000627016345,0,23456122008279,[(3, -6600068607735)],[11,15,31,47,63,79,95,111,127,139,143,159,175,191,207,223,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4720353111405,0,26335026388519,[(11, -2878904380240),(7, -9312430553052)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,34080969346,0,2897780252613,[(5, 7092149788221)],[21,23,31,53,55,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,28195543735,0,2874238550169,[(21, 23541702444),(7, 9456199717628)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2356303181998,0,14514776741484,[(23, -11640538191315),(15, 11820249647035)],[31,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,2393477057460,0,12339059358021,[(5, 13961523879)],[37,39,47,53,55,63,111,127,175,191,239,255,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,2387591631849,0,14673682159373,[(37, 23541702444),(7, 18615365172)],[39,47,55,63,111,127,175,191,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4715699270112,0,31006377918358,[(39, -11640538191315),(15, 23269206465)],[47,63,111,127,175,191,239,255,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,29427128053,0,2882859640393,[(37, 9456199717628),(21, 18615365172)],[53,55,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,23541702442,0,2853432512338,[(53, 29427128055),(39, 11820249647035),(23, 23269206465)],[55,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2351649340705,0,16822078341916,[(55, -13968645829578),(47, 14184299576442),(31, 27923047758)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,2380474621922,0,14659805381028,[(15, 11699392447415)],[79,95,111,127,207,223,239,255,495,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,16424692515,0,475505804586,[(79, 14184299576442),(31, 14039270936898)],[95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,2375820780629,0,16991278421384,[(79, 27923047758),(47, 14039270936898)],[111,127,239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,11770851222,0,442928915535,[(111, 16548349505849),(95, 32576889051),(63, 16379149426381)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨21,4337618270882,0,30140908209698,[(11, -1347965018148)],[139,143,159,175,191,207,223,239,255,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,5057344365942,0,33739538684998,[(139, -3598630475300),(15, -1684956272685)],[143,159,175,191,207,223,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,2693294436535,0,19555239108556,[(143, 14184299576442),(31, -2021947527222)],[159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,5052690524649,0,38406236373544,[(143, 27923047758),(47, -2021947527222)],[175,191,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2688640595242,0,21857886867695,[(175, 16548349505849),(159, 32576889051),(63, -2358938781759)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,2717465876459,0,19724439188024,[(143, 14039270936898),(79, -2021947527222)],[207,223,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,353415947052,0,3176089682175,[(207, 16548349505849),(159, 16379149426381),(95, -2358938781759)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,2712812035166,0,22051258387087,[(207, 32576889051),(175, 16379149426381),(111, -2358938781759)],[239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,348762105759,0,3138858951831,[(239, 18912399435256),(223, 37230730344),(191, 18719027915864),(127, -2695930036296)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨30,4703928418890,0,39971305840603,[(175, 2441334740313)],[431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,2339878489483,0,21058906405347,[(431, 18912399435256),(191, 2790096846072)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨32,2364049929407,0,21276449364663,[(431, 18719027915864),(239, 2790096846072)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨33,0,0,0,[(495, 21276449364663),(447, 21058906405347),(255, 3138858951831)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,431,447,495]⟩
def initial : Sparse.Cells := [(33, 334, 1897277843691622),(32, 58, -621687083597756),(31, 76, -982488776469440),(30, 16, -424780933282776),(29, 200, 39170963435792),(28, 42, -613594664503828),(27, 42, -56777187708924),(26, 12, -182202747606086),(25, 60, -1027712044915080),(24, 16, -463842289127784),(23, 16, -270371809902436),(22, 7, -196366638629221),(21, 2, -48246366179080),(20, 56, -30799199310840),(19, 14, -196981798316040),(18, 14, -31824072148060),(17, 5, -74001267899041),(16, 28, -492742482314008),(15, 10, -76394702984846),(14, 2, -18159479539026),(13, 9, -249473584087871),(12, 4, -70529547218820),(11, 1, -17356241443084),(10, 9, -155097740563311),(9, 4, -35138605897110),(8, 1, -10278053178742),(7, 5, -132498230136116),(6, 2, -45550436142784),(5, 3, -53252693573696),(4, 1, -17370202966963),(3, 2, -32350298927314),(2, 1, -16186920314879),(1, 1, -16186920314879),(0, 1, -16192805740490)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,20,[]⟩,⟨5,70,[]⟩]
def batchB002 : List Choice := [⟨7,14,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,46,[]⟩,⟨23,17,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨37,10,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,6,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,5,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R08199

namespace NOTTKernel.R08199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08199

namespace NOTTKernel.R08199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08199

namespace NOTTKernel.R08199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08199

namespace NOTTKernel.R08199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08199

namespace NOTTKernel.R08199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08199

namespace NOTTKernel.R08199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08199

namespace NOTTKernel.R08199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB008))
end NOTTKernel.R08199

namespace NOTTKernel.R08199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,11,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08199
