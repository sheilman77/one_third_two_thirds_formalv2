import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,11,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029503130580,[],[[17732255628990000,7,4,5],[170425893035100000,4,5,6],[32612577533750000,7,6,7],[17075370559710000000,1,8],[1556998823024000000000,5,7,8],[32781256200000000,1,0],[32781256200000000,1,1],[32781256200000000,1,2],[32781256200000000,1,3],[32781256200000000,1,4],[32781256200000000,1,5],[32781256200000000,1,6],[32781256200000000,1,7]]⟩
def wire : List Int := (([9,7,-15503738024125,32,0,0,0,1733762060927,0,0,1,1,0,1730483935307,0,1,0,3278125620,2,1,0,1730483935307,0,1,0,3278125620,3,2,1,1727205809687,0,2,2,6556251240,1,6556251240,5,2,1,2292011073476,0,1,1,-1123054276338,7,3,1,2288732947856] ++ ([0,2,5,9834376860,3,-1684581414507,11,3,1,4091512121693,0,1,3,-7092918936018,15,4,1,4777109309992,0,2,11,-2742388753196,7,-9953505448544,21,3,1,74772171299,0,1,5,6651716706531,23,4,1,71494045679,0,2,21,13112502480,7,8868955608708,31,5,1,2559870407815,0,2] ++ [23,-12441881810680,15,11086194510885,37,3,1,2233629530275,0,1,5,175144629603,39,4,1,2230351404655,0,2,37,13112502480,7,233526172804,47,5,1,4718727766791,0,2,39,-12441881810680,15,291907716005,53,4,1,16390628098,0,2,37,8868955608708,21,233526172804,55,5,1,13112502478,0,3])) ++ (([53,16390628100,39,11086194510885,23,291907716005,63,6,1,2501488864614,0,3,55,-14930258172816,47,13303433413062,31,350289259206,79,5,1,2282176696618,0,1,15,12474663066870,95,6,1,64937794441,0,2,79,13303433413062,31,14969595680244,111,6,1,2223795153417,0,2,79,350289259206,47,14969595680244,127,7] ++ [1,6556251240,0,3,111,15520672315239,95,408670802407,63,17464528293618,139,4,1,4235494103400,0,1,11,-575927926828,143,5,1,4921091291699,0,2,139,-3427985941495,15,-719909908535,159,6,1,2703852389522,0,2,143,13303433413062,31,-863891890242,175,6,1,4862709748498,0,2,143,350289259206,47,-863891890242]) ++ ([191,7,1,2645470846321,0,3,175,15520672315239,159,408670802407,63,-1007873871949,207,6,1,2426158678325,0,2,143,14969595680244,79,-863891890242,223,7,1,208919776148,0,3,207,15520672315239,159,17464528293618,95,-1007873871949,239,7,1,2367777135124,0,3,207,408670802407,175,17464528293618,111,-1007873871949,255,8] ++ [1,150538232947,0,4,239,17737911217416,223,467052345608,191,19959460906992,127,-1151855853656,479,8,1,58381543201,0,1,223,1204305863576,511,9,1,0,0,2,479,525433888809,255,1354844096523])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,479,511],32,511,-15503738024125,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1733762060927,0,8519115720386,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,479,511]⟩] (HAppend.hAppend [⟨1,1730483935307,0,8515837594766,[(0, 3278125620)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,479,511]⟩] [⟨2,1730483935307,0,10220096525115,[(0, 3278125620)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1727205809687,0,10213540273875,[(2, 6556251240),(1, 6556251240)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2292011073476,0,9638891871104,[(1, -1123054276338)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2288732947856,0,11898121688382,[(5, 9834376860),(3, -1684581414507)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,4091512121693,0,23647366772010,[(3, -7092918936018)],[11,15,31,47,63,79,95,111,127,139,143,159,175,191,207,223,239,255,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4777109309992,0,26389755525206,[(11, -2742388753196),(7, -9953505448544)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,74772171299,0,2987175164573,[(5, 6651716706531)],[21,23,31,53,55,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,71494045679,0,3029166079674,[(21, 13112502480),(7, 8868955608708)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2559870407815,0,15581254725518,[(23, -12441881810680),(15, 11086194510885)],[31,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,2233629530275,0,11622604600477,[(5, 175144629603)],[37,39,47,53,55,63,111,127,175,191,239,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,2230351404655,0,13823452874554,[(37, 13112502480),(7, 233526172804)],[39,47,55,63,111,127,175,191,239,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4718727766791,0,30693256238350,[(39, -12441881810680),(15, 291907716005)],[47,63,111,127,175,191,239,255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,16390628098,0,2753648991769,[(37, 8868955608708),(21, 233526172804)],[53,55,63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,13112502478,0,2737258363669,[(53, 16390628100),(39, 11086194510885),(23, 291907716005)],[55,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2501488864614,0,17667516536485,[(55, -14930258172816),(47, 13303433413062),(31, 350289259206)],[63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,2282176696618,0,13915092458336,[(15, 12474663066870)],[79,95,111,127,207,223,239,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,64937794441,0,611659045274,[(79, 13303433413062),(31, 14969595680244)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,2223795153417,0,15723660558106,[(79, 350289259206),(47, 14969595680244)],[111,127,239,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6556251240,0,202988242867,[(111, 15520672315239),(95, 408670802407),(63, 17464528293618)],[127,255,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨21,4235494103400,0,28792021806373,[(11, -575927926828)],[139,143,159,175,191,207,223,239,255,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,4921091291699,0,32220007747868,[(139, -3427985941495),(15, -719909908535)],[143,159,175,191,207,223,239,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨23,2703852389522,0,19194268046003,[(143, 13303433413062),(31, -863891890242)],[159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,4862709748498,0,36557283607557,[(143, 350289259206),(47, -863891890242)],[175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2645470846321,0,21314305003515,[(175, 15520672315239),(159, 408670802407),(63, -1007873871949)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,2426158678325,0,17250412067624,[(143, 14969595680244),(79, -863891890242)],[207,223,239,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,208919776148,0,1729739752385,[(207, 15520672315239),(159, 17464528293618),(95, -1007873871949)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,2367777135124,0,19092755313939,[(207, 408670802407),(175, 17464528293618),(111, -1007873871949)],[239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,150538232947,0,1354844096523,[(239, 17737911217416),(223, 467052345608),(191, 19959460906992),(127, -1151855853656)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨30,58381543201,0,525433888809,[(223, 1204305863576)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(479, 525433888809),(255, 1354844096523)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,479]⟩
def initial : Sparse.Cells := [(31, 242, 759073741492118),(30, 42, 54140384558086),(29, 200, 411896314299454),(28, 42, -505930798430442),(27, 42, 3559538287894),(26, 12, -156919174681273),(25, 60, -982388601352530),(24, 16, -440096519632427),(23, 16, -263070216196395),(22, 7, -188270611386004),(21, 2, -46325501020222),(20, 56, -1016020467260),(19, 14, -179141372236228),(18, 14, -28021357107908),(17, 5, -69116273605767),(16, 28, -505870886991472),(15, 10, -72800291575390),(14, 2, -17317685232040),(13, 9, -246502906048687),(12, 4, -66705328445875),(11, 1, -16448369545240),(10, 9, -160148611689647),(9, 4, -34322468061235),(8, 1, -9971797468312),(7, 5, -131489588940117),(6, 2, -45173645166566),(5, 3, -50970649921527),(4, 1, -16623514174843),(3, 2, -30987807294530),(2, 1, -15500459898505),(1, 1, -15500459898505),(0, 1, -15503738024125)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,20,[]⟩,⟨5,62,[]⟩]
def batchB002 : List Choice := [⟨7,12,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,41,[35]⟩,⟨23,15,[]⟩,⟨31,4,[]⟩,⟨37,12,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩]
def batchB011 : List Choice := [⟨53,4,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,5,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB011))⟩
end NOTTKernel.R08202

namespace NOTTKernel.R08202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08202

namespace NOTTKernel.R08202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08202

namespace NOTTKernel.R08202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08202

namespace NOTTKernel.R08202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08202

namespace NOTTKernel.R08202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08202

namespace NOTTKernel.R08202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08202

namespace NOTTKernel.R08202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB011))
end NOTTKernel.R08202

namespace NOTTKernel.R08202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,11,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08202
