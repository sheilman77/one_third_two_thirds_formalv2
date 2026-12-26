import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,9,73],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10054250892327,[],[[28113572427650000,7,4,5],[282198306495000000,4,5,6],[876046191304000000000,5,3,6],[19527182351870000000,1,7],[1544676627334000000000,5,6,7],[67813615410000000,1,0],[67813615410000000,1,1],[67813615410000000,1,2],[67813615410000000,1,3],[67813615410000000,1,4],[67813615410000000,1,5],[67813615410000000,1,6]]⟩
def wire : List Int := ((([8,6,-16497806497037,34,0,0,0,2000187765972,0,0,1,1,0,2869452595735,0,1,0,-869264829763,2,1,1,1993406404431,0,1,0,6781361541,3,2,1,2862671234194,0,2,2,-1738529659526,1,13562723082,5,2,1,3766874444012,0,1,1,-1794843696554,7,3,1,3760093082471] ++ [0,2,5,20344084623,3,-2692265544831,9,2,1,2860695846049,0,1,1,17513499372,11,3,1,2853914484508,0,2,9,20344084623,3,26270249058,13,3,1,3758117694326,0,2,9,-2692265544831,5,26270249058,15,4,1,3751336332785,0,3,13,27125446164,11,-3589687393108,7,35026998744,23,4]) ++ ([1,243191635476,0,1,7,14067605787980,31,5,1,234434885790,0,2,23,43783748430,15,17584507234975,37,3,1,3544026893158,0,1,5,668542652562,39,4,1,3537245531617,0,2,37,27125446164,7,891390203416,45,4,1,3535270143472,0,2,37,35026998744,13,891390203416,47,5,1,3528488781931] ++ [0,3,45,33906807705,39,43783748430,15,1114237754270,55,5,1,20344084622,0,2,39,17584507234975,23,1114237754270,63,6,1,11587334936,0,3,55,52540498116,47,21101408681970,31,1337085305124,73,3,1,3257150118966,0,1,9,-1189362818751,75,4,1,3250368757425,0,2,73,27125446164,11,-1585817091668])) ++ (([77,4,1,4154571967243,0,2,73,-3589687393108,13,-1585817091668,79,5,1,4147790605702,0,3,77,33906807705,75,-4487109241385,15,-1982271364585,95,6,1,630889158707,0,2,79,21101408681970,31,-2378725637502,109,5,1,3931724416389,0,2,77,1114237754270,45,-1982271364585,111,6,1,3924943054848,0,3] ++ [109,40688169246,79,1337085305124,47,-2378725637502,127,7,1,408041607853,0,3,111,24618310128965,95,1559932855978,63,-2775179910419,201,4,1,2849108511113,0,1,73,1632166431412,203,5,1,2842327149572,0,2,201,33906807705,75,2040208039265,205,5,1,3746530359390,0,2,201,-4487109241385,77,2040208039265,207,6]) ++ ([1,3739748997849,0,3,205,40688169246,203,-5384531089662,79,2448249647118,223,7,1,222847550854,0,2,207,24618310128965,95,2856291254971,237,6,1,3523682808536,0,2,205,1337085305124,109,2448249647118,239,7,1,3516901446995,0,3,237,47469530787,207,1559932855978,111,2856291254971,255,8,1,0,0,3] ++ [239,28135211575960,223,1782780406832,127,3264332862824])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,201,203,205,207,223,237,239,255],34,255,-16497806497037,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2000187765972,0,11299523149955,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,201,203,205,207,223,237,239,255]⟩] [⟨1,2869452595735,0,13044834171022,[(0, -869264829763)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,201,203,205,207,223,237,239,255]⟩]) (HAppend.hAppend [⟨2,1993406404431,0,11292741788414,[(0, 6781361541)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] [⟨3,2862671234194,0,13031271447940,[(2, -1738529659526),(1, 13562723082)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3766874444012,0,15743881077394,[(1, -1794843696554)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,205,207,223,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3760093082471,0,15723536992771,[(5, 20344084623),(3, -2692265544831)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2860695846049,0,15841402184019,[(1, 17513499372)],[9,11,13,15,31,45,47,63,73,75,77,79,95,109,111,127,201,203,205,207,223,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2853914484508,0,15821058099396,[(9, 20344084623),(3, 26270249058)],[11,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3758117694326,0,19437870938668,[(9, -2692265544831),(5, 26270249058)],[13,15,31,45,47,63,77,79,95,109,111,127,205,207,223,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3751336332785,0,19410745492504,[(13, 27125446164),(11, -3589687393108),(7, 35026998744)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,243191635476,0,1655931204791,[(7, 14067605787980)],[23,31,55,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,234434885790,0,1826238257529,[(23, 43783748430),(15, 17584507234975)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,3544026893158,0,18153326131660,[(5, 668542652562)],[37,39,45,47,55,63,109,111,127,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,3537245531617,0,18126200685496,[(37, 27125446164),(7, 891390203416)],[39,47,55,63,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,3535270143472,0,21624468442080,[(37, 35026998744),(13, 891390203416)],[45,47,63,109,111,127,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3528488781931,0,21590561634375,[(45, 33906807705),(39, 43783748430),(15, 1114237754270)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,20344084622,0,541693450521,[(39, 17584507234975),(23, 1114237754270)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,11587334936,0,489152952405,[(55, 52540498116),(47, 21101408681970),(31, 1337085305124)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨18,3257150118966,0,21280496548552,[(9, -1189362818751)],[73,75,77,79,95,109,111,127,201,203,205,207,223,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,3250368757425,0,21253371102388,[(73, 27125446164),(11, -1585817091668)],[75,79,95,111,127,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,4154571967243,0,25774387151478,[(73, -3589687393108),(13, -1585817091668)],[77,79,95,109,111,127,205,207,223,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,4147790605702,0,25740480343773,[(77, 33906807705),(75, -4487109241385),(15, -1982271364585)],[79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,630889158707,0,4639071661803,[(79, 21101408681970),(31, -2378725637502)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨23,3931724416389,0,27923331161035,[(77, 1114237754270),(45, -1982271364585)],[109,111,127,237,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,3924943054848,0,27882642991789,[(109, 40688169246),(79, 1337085305124),(47, -2378725637502)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,408041607853,0,3264332862824,[(111, 24618310128965),(95, 1559932855978),(63, -2775179910419)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 73 (default : Site)) [⟨26,2849108511113,0,21050466253840,[(73, 1632166431412)],[201,203,205,207,223,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,2842327149572,0,21016559446135,[(201, 33906807705),(75, 2040208039265)],[203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨28,3746530359390,0,26441778705043,[(201, -4487109241385),(77, 2040208039265)],[205,207,223,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,3739748997849,0,26401090535797,[(205, 40688169246),(203, -5384531089662),(79, 2448249647118)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,222847550854,0,1782780406832,[(207, 24618310128965),(95, 2856291254971)],[223,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨31,3523682808536,0,28182681106747,[(205, 1337085305124),(109, 2448249647118)],[237,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨32,3516901446995,0,28135211575960,[(237, 47469530787),(207, 1559932855978),(111, 2856291254971)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨33,0,0,0,[(239, 28135211575960),(223, 1782780406832),(127, 3264332862824)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,201,203,205,207,223,237,239]⟩
def initial : Sparse.Cells := [(33, 215, 1135509951583294),(32, 70, -1294306793127950),(31, 10, -182647954916225),(30, 50, 86839655445685),(29, 24, -491695787595153),(28, 4, -79750949707535),(27, 5, -84840998368450),(26, 1, -16906754214767),(25, 95, -25738363361521),(24, 36, -760702619646870),(23, 6, -122934844311894),(22, 26, -86567572683568),(21, 15, -337067681454612),(20, 3, -64477710369178),(19, 4, -76128983118448),(18, 1, -18538920646179),(17, 33, -13704652885424),(16, 7, -20126847601996),(15, 15, -285319617910170),(14, 3, -55853033111771),(13, 4, -75901241741513),(12, 1, -18493372370792),(11, 11, -39855039445984),(10, 3, -17906348063193),(9, 8, -162756100507881),(8, 2, -39177468146555),(7, 3, -52859736643429),(6, 1, -17349557827428),(5, 3, -60109165427133),(4, 1, -19161915023354),(3, 2, -35583063398740),(2, 1, -16491025135496),(1, 1, -17367071326800),(0, 1, -16497806497037)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,20,[]⟩,⟨3,19,[]⟩,⟨5,17,[]⟩,⟨7,18,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨23,79,[1,2,3,4,21,31,32,43,44,45,59,60,61,73]⟩,⟨31,4,[]⟩,⟨37,5,[]⟩,⟨39,4,[]⟩]
def batchB012 : List Choice := [⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨201,0,[]⟩,⟨203,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨237,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB008 batchB012))⟩
end NOTTKernel.R05477

namespace NOTTKernel.R05477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05477

namespace NOTTKernel.R05477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05477

namespace NOTTKernel.R05477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05477

namespace NOTTKernel.R05477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05477

namespace NOTTKernel.R05477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05477

namespace NOTTKernel.R05477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05477

namespace NOTTKernel.R05477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB008 passB012))
end NOTTKernel.R05477

namespace NOTTKernel.R05477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,9,73],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05477
