import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,15,239],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015053089654,[],[[13458647688000000,7,4,5],[178325473546300000,4,5,6],[356650947092500000,4,6,7],[17849273009800000000,1,8],[1521116289350000000000,5,7,8],[16725655170000000,1,0],[16725655170000000,1,1],[16725655170000000,1,2],[16725655170000000,1,3],[16725655170000000,1,4],[16725655170000000,1,5],[16725655170000000,1,6],[16725655170000000,1,7]]⟩
def wire : List Int := (([9,7,-16041358572015,32,0,0,0,1798307825113,0,0,1,1,0,1796635259596,0,1,0,1672565517,2,1,0,1796635259596,0,1,0,1672565517,3,2,1,1794962694079,0,2,2,3345131034,1,3345131034,5,2,1,2259298327106,0,1,1,-925326135020,7,3,1,2257625761589] ++ ([0,2,5,5017696551,3,-1387989202530,11,3,1,2182752962788,0,1,3,-1163370806127,15,4,1,4426174209132,0,2,11,-8973684985376,7,-8674193790172,21,3,1,577246304504,0,1,5,5046156067806,23,4,1,575573738987,0,2,21,6690262068,7,6728208090408,31,5,1,2744122186530,0,2] ++ [23,-10842742237715,15,8410260113010,37,3,1,1690414850185,0,1,5,1706650430763,39,4,1,1688742284668,0,2,37,6690262068,7,2275533907684,47,5,1,3857290732211,0,2,39,-10842742237715,15,2844417384605,53,4,1,8362827583,0,2,37,6728208090408,21,2275533907684,55,5,1,6690262066,0,3])) ++ (([53,8362827585,39,8410260113010,23,2844417384605,63,6,1,2175238709609,0,3,55,-13011290685258,47,10092312135612,31,3413300861526,75,4,1,8362827584,0,1,11,8697560540816,79,5,1,2251784073928,0,2,75,-11217106231720,15,10871950676020,95,6,1,569732051326,0,2,79,10092312135612,31,13046340811224,111,6] ++ [1,1682900597007,0,2,79,3413300861526,47,13046340811224,127,7,1,848574405,0,3,111,11774364158214,95,3982184338447,63,15220730946428,143,5,1,4689136646357,0,1,15,-1314812186125,159,6,1,3007084623755,0,2,143,10092312135612,31,-1577774623350,175,6,1,4120253169436,0,2,143,3413300861526,47,-1577774623350]) ++ ([191,7,1,2438201146834,0,3,175,11774364158214,159,3982184338447,63,-1840737060575,207,6,1,2514746511153,0,2,143,13046340811224,79,-1577774623350,223,7,1,832694488551,0,3,207,11774364158214,159,15220730946428,95,-1840737060575,239,7,1,1945863034232,0,3,207,3982184338447,175,15220730946428,111,-1840737060575,255,8] ++ [1,263811011630,0,4,239,13456416180816,223,4551067815368,191,17395121081632,127,-2103699497800,495,8,1,1682052022602,0,1,239,2110488093040,511,9,1,0,0,2,495,15138468203418,255,2374299104670])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,495,511],32,511,-16041358572015,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1798307825113,0,8886439101612,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] (HAppend.hAppend [⟨1,1796635259596,0,8884766536095,[(0, 1672565517)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] [⟨2,1796635259596,0,10665524714932,[(0, 1672565517)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1794962694079,0,10662179583898,[(2, 3345131034),(1, 3345131034)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2259298327106,0,9810092671115,[(1, -925326135020)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2257625761589,0,12052665343053,[(5, 5017696551),(3, -1387989202530)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,2182752962788,0,11825550390025,[(3, -1163370806127)],[11,15,31,47,63,75,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4426174209132,0,25217046756949,[(11, -8973684985376),(7, -8674193790172)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,577246304504,0,4763936603309,[(5, 5046156067806)],[21,23,31,53,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,575573738987,0,5324457252645,[(21, 6690262068),(7, 6728208090408)],[23,31,55,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2744122186530,0,17299124756541,[(23, -10842742237715),(15, 8410260113010)],[31,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,1690414850185,0,9216610786033,[(5, 1706650430763)],[37,39,47,53,55,63,111,127,175,191,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,1688742284668,0,10890299981050,[(37, 6690262068),(7, 2275533907684)],[39,47,55,63,111,127,175,191,239,255,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3857290732211,0,25091304576308,[(39, -10842742237715),(15, 2844417384605)],[47,63,111,127,175,191,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,8362827583,0,2488402695625,[(37, 6728208090408),(21, 2275533907684)],[53,55,63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,6690262066,0,2480039868040,[(53, 8362827585),(39, 8410260113010),(23, 2844417384605)],[55,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2175238709609,0,15491330553298,[(55, -13011290685258),(47, 10092312135612),(31, 3413300861526)],[63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨17,8362827584,0,3127989849209,[(11, 8697560540816)],[75,79,95,111,127,207,223,239,255,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,2251784073928,0,14345096080929,[(75, -11217106231720),(15, 10871950676020)],[79,95,111,127,207,223,239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,569732051326,0,4252783945317,[(79, 10092312135612),(31, 13046340811224)],[95,127,223,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1682900597007,0,12044963765084,[(79, 3413300861526),(47, 13046340811224)],[111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨21,848574405,0,270599606870,[(111, 11774364158214),(95, 3982184338447),(63, 15220730946428)],[127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,4689136646357,0,31746071889476,[(15, -1314812186125)],[143,159,175,191,207,223,239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨23,3007084623755,0,22146097866466,[(143, 10092312135612),(31, -1577774623350)],[159,191,223,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,4120253169436,0,31051446231914,[(143, 3413300861526),(47, -1577774623350)],[175,191,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2438201146834,0,19769420186302,[(175, 11774364158214),(159, 3982184338447),(63, -1840737060575)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,2514746511153,0,18699731078252,[(143, 13046340811224),(79, -1577774623350)],[207,223,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,832694488551,0,6925366920038,[(207, 11774364158214),(159, 15220730946428),(95, -1840737060575)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1945863034232,0,15830715285486,[(207, 3982184338447),(175, 15220730946428),(111, -1840737060575)],[239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,263811011630,0,2374299104670,[(239, 13456416180816),(223, 4551067815368),(191, 17395121081632),(127, -2103699497800)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 239 (default : Site)) [⟨30,1682052022602,0,15138468203418,[(239, 2110488093040)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(495, 15138468203418),(255, 2374299104670)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,495]⟩
def initial : Sparse.Cells := [(31, 242, 488692971798830),(30, 42, -424709893160626),(29, 200, -197272620518100),(28, 42, -513350393068306),(27, 42, -250642616287590),(26, 12, -197821599213655),(25, 56, -939984426921404),(24, 14, -353446193198380),(23, 14, -275524395000710),(22, 5, -136752090236030),(21, 60, -97514322783920),(20, 16, -193507252998427),(19, 16, -102227432252585),(18, 7, -115256790670295),(17, 2, -17004302281550),(16, 28, -480064879979468),(15, 10, -76907960608710),(14, 2, -18173475786375),(13, 9, -219560635659830),(12, 4, -60233724326590),(11, 1, -15258361710755),(10, 9, -175033893832590),(9, 4, -43536196141375),(8, 1, -11918856073712),(7, 5, -130178029305405),(6, 2, -34399423363182),(5, 3, -51808654600955),(4, 1, -16965012141518),(3, 2, -32072681750928),(2, 1, -16039686006498),(1, 1, -16039686006498),(0, 1, -16041358572015)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,28,[]⟩,⟨5,54,[]⟩]
def batchB002 : List Choice := [⟨7,12,[]⟩,⟨11,4,[]⟩,⟨15,0,[]⟩,⟨21,42,[39]⟩,⟨23,12,[]⟩,⟨31,6,[]⟩]
def batchB008 : List Choice := [⟨37,18,[]⟩,⟨39,8,[]⟩,⟨47,0,[]⟩,⟨53,14,[11]⟩,⟨55,8,[]⟩,⟨63,2,[]⟩,⟨75,7,[]⟩,⟨79,6,[]⟩,⟨95,6,[]⟩,⟨111,2,[]⟩,⟨127,3,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R08137

namespace NOTTKernel.R08137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08137

namespace NOTTKernel.R08137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08137

namespace NOTTKernel.R08137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08137

namespace NOTTKernel.R08137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08137

namespace NOTTKernel.R08137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08137

namespace NOTTKernel.R08137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08137

namespace NOTTKernel.R08137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB008))
end NOTTKernel.R08137

namespace NOTTKernel.R08137
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,15,239],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08137
