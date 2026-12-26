import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08067
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,7,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028563074112,[],[[228573340680100000,4,3,4],[38434352365950000,7,4,5],[309665042720000000,1,6],[22619076710570000000,1,7],[1585097949803000000000,5,5,7],[35703842640000000,1,0],[35703842640000000,1,1],[35703842640000000,1,2],[35703842640000000,1,3],[35703842640000000,1,4],[35703842640000000,1,5]]⟩
def wire : List Int := ((([8,7,-19365086020998,33,0,0,0,2314296480910,0,0,1,1,0,2310726096646,0,1,0,3570384264,2,1,0,2310726096646,0,1,0,3570384264,3,2,1,2473557104398,0,2,2,-325662015504,1,-325662015504,5,2,1,5013940882257,0,1,1,-5406429571222,7,3,1,5176771890009] ++ [0,2,5,-488493023256,3,-8109644356833,11,3,1,17851921318,0,1,3,7367115549240,15,4,1,2721066706929,0,2,11,-10812859142444,7,9822820732320,21,3,1,2330981448129,0,1,5,8048878302384,23,4,1,2493812455881,0,2,21,-651324031008,7,10731837736512,31,5,1,38107272801,0,2]) ++ ([23,12278525915400,15,13414797170640,37,3,1,5683609834982,0,1,5,-2009006858175,39,4,1,5846440842734,0,2,37,-651324031008,7,-2678675810900,47,5,1,3390735659654,0,2,39,12278525915400,15,-3348344763625,53,4,1,3000650400854,0,2,37,10731837736512,21,-2678675810900,55,5,1,3163481408606,0,3] ++ [53,-814155038760,39,13414797170640,23,-3348344763625,63,6,1,707776225526,0,3,55,14734231098480,47,16097756604768,31,-4018013716350,71,4,1,5145805385737,0,1,7,123866017088,79,5,1,2690100202657,0,2,71,12278525915400,15,154832521360,87,5,1,2462845951609,0,2,71,13414797170640,23,154832521360,95,6])) ++ (([1,7140768529,0,3,87,14734231098480,79,16097756604768,31,185799025632,103,5,1,5815474338462,0,2,71,-3348344763625,39,154832521360,111,6,1,3359769155382,0,3,103,14734231098480,79,-4018013716350,47,185799025632,119,6,1,3132514904334,0,3,103,16097756604768,87,-4018013716350,55,185799025632,127,7,1,676809721254] ++ [0,4,119,17189936281560,111,18780716038896,95,-4687682669075,63,216765529904,167,5,1,5169631121480,0,1,39,3384048606270,175,6,1,2713925938400,0,2,167,14734231098480,47,4060858327524,183,6,1,2486671687352,0,2,167,16097756604768,55,4060858327524,191,7,1,30966504272,0,3,183,17189936281560,175,18780716038896]) ++ ([63,4737668048778,231,6,1,5138664617208,0,2,167,185799025632,103,4060858327524,239,7,1,2682959434128,0,3,231,17189936281560,175,216765529904,111,4737668048778,247,7,1,2455705183080,0,3,231,18780716038896,183,216765529904,119,4737668048778,255,8,1,0,0,4,247,19645641464640,239,21463675473024,191,247732034176] ++ [127,5414477770032])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255],33,255,-19365086020998,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2314296480910,0,10559556072785,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩] (HAppend.hAppend [⟨1,2310726096646,0,10555985688521,[(0, 3570384264)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩] [⟨2,2310726096646,0,10555985688521,[(0, 3570384264)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2473557104398,0,10881647704025,[(2, -325662015504),(1, -325662015504)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5013940882257,0,20588674313365,[(1, -5406429571222)],[5,7,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5176771890009,0,23922957778501,[(5, -488493023256),(3, -8109644356833)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,17851921318,0,3514532154785,[(3, 7367115549240)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2721066706929,0,14327391297229,[(11, -10812859142444),(7, 9822820732320)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,2330981448129,0,12539796010981,[(5, 8048878302384)],[21,23,31,53,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2493812455881,0,13191120041989,[(21, -651324031008),(7, 10731837736512)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,38107272801,0,912594126589,[(23, 12278525915400),(15, 13414797170640)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,5683609834982,0,29637313879186,[(5, -2009006858175)],[37,39,47,53,55,63,103,111,119,127,167,175,183,191,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨12,5846440842734,0,33134428352074,[(37, -651324031008),(7, -2678675810900)],[39,47,55,63,103,111,119,127,167,175,183,191,231,239,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3390735659654,0,21083156687722,[(39, 12278525915400),(15, -3348344763625)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,3000650400854,0,18905476142674,[(37, 10731837736512),(21, -2678675810900)],[53,55,63,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,3163481408606,0,19719631181434,[(53, -814155038760),(39, 13414797170640),(23, -3348344763625)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,707776225526,0,4985400082954,[(55, 14734231098480),(47, 16097756604768),(31, -4018013716350)],[63,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,5145805385737,0,28875823370077,[(7, 123866017088)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,2690100202657,0,16824551705725,[(71, 12278525915400),(15, 154832521360)],[79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2462845951609,0,15461026199437,[(71, 13414797170640),(23, 154832521360)],[87,95,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,7140768529,0,726795100957,[(87, 14734231098480),(79, 16097756604768),(31, 185799025632)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5815474338462,0,38702170656360,[(71, -3348344763625),(39, 154832521360)],[103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,3359769155382,0,24195193808928,[(103, 14734231098480),(79, -4018013716350),(47, 185799025632)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,3132514904334,0,22604414051592,[(103, 16097756604768),(87, -4018013716350),(55, 185799025632)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,676809721254,0,5414477770032,[(119, 17189936281560),(111, 18780716038896),(95, -4687682669075),(63, 216765529904)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨25,5169631121480,0,33535424920504,[(39, 3384048606270)],[167,175,183,191,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,2713925938400,0,19028448073072,[(167, 14734231098480),(47, 4060858327524)],[175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,2486671687352,0,17437668315736,[(167, 16097756604768),(55, 4060858327524)],[183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,30966504272,0,247732034176,[(183, 17189936281560),(175, 18780716038896),(63, 4737668048778)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨29,5138664617208,0,38426357503536,[(167, 185799025632),(103, 4060858327524)],[231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,2682959434128,0,21463675473024,[(231, 17189936281560),(175, 216765529904),(111, 4737668048778)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,2455705183080,0,19645641464640,[(231, 18780716038896),(183, 216765529904),(119, 4737668048778)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨32,0,0,0,[(247, 19645641464640),(239, 21463675473024),(191, 247732034176),(127, 5414477770032)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247]⟩
def initial : Sparse.Cells := [(32, 252, 1175109785210550),(31, 49, -538011028571136),(30, 48, -618755837337358),(29, 11, -279827561141635),(28, 55, 99498318656404),(27, 14, -176923284910943),(26, 13, -188883010491473),(25, 4, -102778191354113),(24, 100, -315587560892752),(23, 24, -404586809535742),(22, 24, -455656549860834),(21, 7, -206218574182718),(20, 24, -60046400212180),(19, 7, -105639722577128),(18, 8, -140516206388368),(17, 3, -80478484198090),(16, 28, -152158507754452),(15, 10, -179144703251142),(14, 2, -35442857046091),(13, 9, -181589468478996),(12, 4, -116314385779193),(11, 1, -26776952066131),(10, 9, -47484333004876),(9, 4, -66024959976398),(8, 1, -16719066905572),(7, 5, -97647462543278),(6, 2, -24640124205996),(5, 3, -80850082249354),(4, 1, -24767945207956),(3, 2, -39374355304476),(2, 1, -19361515636734),(1, 1, -19361515636734),(0, 1, -19365086020998)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,15,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨11,37,[16,17,18,19,20]⟩,⟨15,14,[2,3]⟩,⟨21,8,[]⟩]
def batchB006 : List Choice := [⟨23,7,[]⟩,⟨31,46,[1,2,3,4,5,11,12,13,14,15,16,20,21,22,23,24,25,26,30,31,32,33,34,36,41,44]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,2,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R08067

namespace NOTTKernel.R08067
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08067

namespace NOTTKernel.R08067
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08067

namespace NOTTKernel.R08067
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08067

namespace NOTTKernel.R08067
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08067

namespace NOTTKernel.R08067
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08067

namespace NOTTKernel.R08067
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R08067

namespace NOTTKernel.R08067
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,7,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08067
