import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,5,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033365025288,[],[[272451458177200000,4,4,5],[36377427091140000,7,5,6],[27286852099330000000,1,7],[913228127342000000000,5,6,7],[41706281610000000,1,0],[41706281610000000,1,1],[41706281610000000,1,2],[41706281610000000,1,3],[41706281610000000,1,4],[41706281610000000,1,5],[41706281610000000,1,6]]⟩
def wire : List Int := ((([8,2,-23425497839215,34,0,0,0,2757879607057,0,0,1,1,0,2753708978896,0,1,0,4170628161,2,1,1,2753708978896,0,1,0,4170628161,3,2,1,2947883012289,0,2,2,-388348066786,1,-388348066786,5,2,1,4765272089982,0,1,1,-4023126222172,7,3,1,4959446123375] ++ [0,2,5,-582522100179,3,-6034689333258,9,2,1,2749538350735,0,1,1,8341256322,11,3,1,2943712384128,0,2,9,-582522100179,3,12511884483,13,3,1,4761101461821,0,2,9,-6034689333258,5,12511884483,15,4,1,4955275495214,0,3,13,-776696133572,11,-8046252444344,7,16682512644,19,3]) ++ ([1,20853140803,0,1,3,8781089614458,23,4,1,2032416251889,0,2,19,-8046252444344,7,11708119485944,27,4,1,16682512642,0,2,19,16682512644,11,11708119485944,31,5,1,2028245623728,0,3,27,-10057815555430,23,20853140805,15,14635149357430,37,3,1,2745367722576,0,1,5,6059713102218,39,4] ++ [1,2939541755969,0,2,37,-776696133572,7,8079617469624,45,4,1,2741197094415,0,2,37,16682512644,13,8079617469624,47,5,1,2935371127808,0,3,45,-970870166965,39,20853140805,15,10099521837030,55,5,1,12511884483,0,2,39,14635149357430,23,10099521837030,63,6,1,8341256322,0,3,55,25023768966])) ++ (([47,17562179228916,31,12119426204436,69,3,1,6572387916251,0,1,5,-5421347478807,71,4,1,6766561949644,0,2,69,-776696133572,7,-7228463305076,77,4,1,6568217288090,0,2,69,16682512644,13,-7228463305076,79,5,1,6762391321483,0,3,77,-970870166965,71,20853140805,15,-9035579131345,87,5,1,3839532078158] ++ [0,2,71,14635149357430,23,-9035579131345,95,6,1,3835361449997,0,3,87,25023768966,79,17562179228916,31,-10842694957614,101,4,1,4552483548845,0,2,69,8079617469624,37,-7228463305076,103,5,1,4746657582238,0,3,101,-970870166965,71,10099521837030,39,-9035579131345,109,5,1,4548312920684,0,3,101,20853140805]) ++ ([77,10099521837030,45,-9035579131345,111,6,1,4742486954077,0,4,109,-1165044200358,103,25023768966,79,12119426204436,47,-10842694957614,119,6,1,1819627710752,0,3,103,17562179228916,87,12119426204436,55,-10842694957614,127,7,1,1815457082591,0,4,119,29194397127,111,20489209100402,95,14139330571842,63,-12649810783883,239,7,1,2927029871486] ++ [0,1,111,12708199578137,255,8,1,0,0,2,239,23416238971888,127,14523656660728])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,239,255],34,255,-23425497839215,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2757879607057,0,12349051214328,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,239,255]⟩] [⟨1,2753708978896,0,12344880586167,[(0, 4170628161)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,239,255]⟩]) (HAppend.hAppend [⟨2,2753708978896,0,12344880586167,[(0, 4170628161)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] [⟨3,2947883012289,0,12733228652953,[(2, -388348066786),(1, -388348066786)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4765272089982,0,21817035971887,[(1, -4023126222172)],[5,7,13,15,23,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4959446123375,0,23706510968785,[(5, -582522100179),(3, -6034689333258)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2749538350735,0,15061053911616,[(1, 8341256322)],[9,11,13,15,27,31,45,47,63,77,79,95,109,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2943712384128,0,15643576011795,[(9, -582522100179),(3, 12511884483)],[11,15,27,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4761101461821,0,26544772408420,[(9, -6034689333258),(5, 12511884483)],[13,15,31,45,47,63,77,79,95,109,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4955275495214,0,28628421438711,[(13, -776696133572),(11, -8046252444344),(7, 16682512644)],[15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,20853140803,0,3952139038495,[(3, 8781089614458)],[19,23,27,31,55,63,87,95,119,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,2032416251889,0,11998391482841,[(19, -8046252444344),(7, 11708119485944)],[23,31,55,63,87,95,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,16682512642,0,3935456525851,[(19, 16682512644),(11, 11708119485944)],[27,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2028245623728,0,13993272081281,[(27, -10057815555430),(23, 20853140805),(15, 14635149357430)],[31,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,2745367722576,0,15757322869669,[(5, 6059713102218)],[37,39,45,47,55,63,101,103,109,111,119,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,2939541755969,0,16534019003241,[(37, -776696133572),(7, 8079617469624)],[39,47,55,63,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,2741197094415,0,18465154938796,[(37, 16682512644),(13, 8079617469624)],[45,47,63,109,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,2935371127808,0,19436025105761,[(45, -970870166965),(39, 20853140805),(15, 10099521837030)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,12511884483,0,1898869645811,[(39, 14635149357430),(23, 10099521837030)],[55,63,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,8341256322,0,1873845876845,[(55, 25023768966),(47, 17562179228916),(31, 12119426204436)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,6572387916251,0,39223777589430,[(5, -5421347478807)],[69,71,77,79,87,95,101,103,109,111,119,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,6766561949644,0,41307426619721,[(69, -776696133572),(7, -7228463305076)],[71,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨22,6568217288090,0,43947343397802,[(69, 16682512644),(13, -7228463305076)],[77,79,95,109,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,6762391321483,0,46225166461486,[(77, -970870166965),(71, 20853140805),(15, -9035579131345)],[79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3839532078158,0,26672277262291,[(71, 14635149357430),(23, -9035579131345)],[87,95,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3835361449997,0,28662987232570,[(87, 25023768966),(79, 17562179228916),(31, -10842694957614)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨26,4552483548845,0,31144160119806,[(69, 8079617469624),(37, -7228463305076)],[101,103,109,111,119,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,4746657582238,0,32115030286771,[(101, -970870166965),(71, 10099521837030),(39, -9035579131345)],[103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨28,4548312920684,0,33847821560772,[(101, 20853140805),(77, 10099521837030),(45, -9035579131345)],[109,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,4742486954077,0,35012865761130,[(109, -1165044200358),(103, 25023768966),(79, 12119426204436),(47, -10842694957614)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,1819627710752,0,14552851057855,[(103, 17562179228916),(87, 12119426204436),(55, -10842694957614)],[119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,1815457082591,0,14523656660728,[(119, 29194397127),(111, 20489209100402),(95, 14139330571842),(63, -12649810783883)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨32,2927029871486,0,23416238971888,[(111, 12708199578137)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨33,0,0,0,[(239, 23416238971888),(127, 14523656660728)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,239]⟩
def initial : Sparse.Cells := [(33, 208, 674886397469282),(32, 48, -751890112131817),(31, 160, -2020988026766005),(30, 28, -396417880773188),(29, 48, -1361883691882393),(28, 8, -216439954241951),(27, 10, -279767237117426),(26, 2, -53399387078493),(25, 42, -1064264043295002),(24, 9, -228421912456660),(23, 15, -564170343047346),(22, 3, -104185661846274),(21, 4, -143043591716434),(20, 1, -32865800912033),(19, 42, -245281721848552),(18, 9, -75341104709660),(17, 15, -311587010264796),(16, 3, -62088439715849),(15, 4, -85638288811309),(14, 1, -21384740331008),(13, 18, -340161180908378),(12, 5, -66489282685269),(11, 5, -98741022513221),(10, 2, -30057171326764),(9, 8, -241827258496203),(8, 2, -56879616836733),(7, 3, -71589834841625),(6, 1, -23412985954732),(5, 3, -87715704755601),(4, 1, -27444453433226),(3, 2, -47619350555680),(2, 1, -23421327211054),(1, 1, -23421327211054),(0, 1, -23425497839215)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,82,[]⟩]
def batchB001 : List Choice := [⟨3,64,[]⟩,⟨5,20,[]⟩]
def batchB003 : List Choice := [⟨7,16,[]⟩,⟨9,17,[]⟩,⟨11,13,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩]
def batchB008 : List Choice := [⟨19,46,[]⟩,⟨23,14,[]⟩,⟨27,8,[]⟩,⟨31,4,[]⟩,⟨37,8,[]⟩,⟨39,6,[]⟩,⟨45,3,[]⟩]
def batchB015 : List Choice := [⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB008 batchB015)))⟩
end NOTTKernel.R02257

namespace NOTTKernel.R02257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02257

namespace NOTTKernel.R02257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02257

namespace NOTTKernel.R02257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02257

namespace NOTTKernel.R02257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02257

namespace NOTTKernel.R02257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02257

namespace NOTTKernel.R02257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02257

namespace NOTTKernel.R02257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02257

namespace NOTTKernel.R02257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02257

namespace NOTTKernel.R02257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB008 passB015)))
end NOTTKernel.R02257

namespace NOTTKernel.R02257
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,5,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02257
