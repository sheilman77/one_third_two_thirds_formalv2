import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,0,1,1,2],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001860910827,[],[[163779289336700000,0,0,1],[243859000634700000,0,1,2],[260400364343400000,0,2,3],[166986125271900000,0,3,4],[123061165387400000,0,4,5],[1884730527300000,4,2,3],[862256877550000,7,3,4],[2007742148930000000,1,5],[11360349414500000,4,4,5],[3101518040000000,1,0],[3101518040000000,1,1],[3101518040000000,1,2],[3101518040000000,1,3],[3101518040000000,1,4]]⟩
def wire : List Int := (([6,3,-4601356135551,30,0,0,0,203697057733,0,0,1,1,1,234460718819,0,1,0,-30763661086,2,1,1,211657240303,0,1,0,1629832710797,3,2,1,242420901389,0,2,2,-61527322172,1,-15920365140,4,1,1,183167516833,0,1,0,2459119547247,5,2,1,213931177919] ++ ([0,2,4,-61527322172,1,2479649088147,6,2,1,191127699403,0,2,4,1621872528227,2,41059081800,7,3,1,221891360489,0,3,6,-92290983258,5,-23880547710,3,61588622700,9,2,1,143968706018,0,1,1,2784987669036,11,3,1,151928888588,0,2,9,-23880547710,3,2875479681837,13,3] ++ [1,123439165118,0,2,9,2500178629047,5,271476038403,15,4,1,131399347688,0,3,13,-31840730280,11,82118163600,7,361968051204,17,2,1,198502426252,0,1,1,1741777837853,19,3,1,206462608822,0,2,17,-23880547710,3,1777736130420,21,3,1,177972885352,0,2,17,2500178629047,5,1777736130420])) ++ (([23,4,1,185933067922,0,3,21,-31840730280,19,82118163600,7,1813694422987,25,3,1,108010413451,0,2,17,2875479681837,9,107874877701,27,4,1,115970596021,0,3,25,-31840730280,19,2965971694638,11,143833170268,29,4,1,87480872551,0,3,25,2520708169947,21,361968051204,13,143833170268,31,5] ++ [1,95441055121,0,4,29,-39800912850,27,102647704500,23,452460064005,15,179791462835,34,2,1,116216185182,0,1,2,1421493764116,35,3,1,146979846268,0,2,34,-92290983258,3,1516934819237,38,3,1,95686644282,0,2,34,61588622700,6,1516934819237,39,4,1,126450305368,0,3,38,-123054644344]) ++ ([35,82118163600,7,1612375874358,43,4,1,56487833467,0,2,35,2965971694638,11,1612375874358,47,5,1,35958292567,0,3,43,102647704500,39,452460064005,15,1707816929479,51,4,1,111021553701,0,2,35,1813694422987,19,381764220484,55,5,1,90492012801,0,3,51,102647704500,39,1849652715554,23,477205275605] ++ [59,5,1,20529540900,0,3,51,3056463707439,43,179791462835,27,477205275605,63,6,1,0,0,4,59,123177245400,55,542952076806,47,215749755402,31,572646330726])))
def view : Image := ⟨[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,34,35,38,39,43,47,51,55,59,63],30,63,-4601356135551,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,203697057733,0,1129310441239,[],[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,34,35,38,39,43,47,51,55,59,63]⟩] (HAppend.hAppend [⟨1,234460718819,0,1160074102325,[(0, -30763661086)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,35,39,43,47,51,55,59,63]⟩] [⟨2,211657240303,0,1063173943307,[(0, 1629832710797)],[2,3,6,7,11,15,19,23,27,31,34,35,38,39,43,47,51,55,59,63]⟩])) (HAppend.hAppend [⟨3,242420901389,0,1175994467465,[(2, -61527322172),(1, -15920365140)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63]⟩] (HAppend.hAppend [⟨4,183167516833,0,886627304375,[(0, 2459119547247)],[4,5,6,7,13,15,21,23,29,31,38,39,47,55,63]⟩] [⟨5,213931177919,0,948154626547,[(4, -61527322172),(1, 2479649088147)],[5,7,13,15,21,23,29,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨6,191127699403,0,1022114861507,[(4, 1621872528227),(2, 41059081800)],[6,7,15,23,31,38,39,47,55,63]⟩] (HAppend.hAppend [⟨7,221891360489,0,1114405844765,[(6, -92290983258),(5, -23880547710),(3, 61588622700)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨8,143968706018,0,676416668426,[(1, 2784987669036)],[9,11,13,15,25,27,29,31,43,47,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,151928888588,0,744215691273,[(9, -23880547710),(3, 2875479681837)],[11,15,27,31,43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,123439165118,0,676678588144,[(9, 2500178629047),(5, 271476038403)],[13,15,29,31,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,131399347688,0,752437793561,[(13, -31840730280),(11, 82118163600),(7, 361968051204)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,198502426252,0,1003483454080,[(1, 1741777837853)],[17,19,21,23,25,27,29,31,51,55,59,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,206462608822,0,1027364001790,[(17, -23880547710),(3, 1777736130420)],[19,23,27,31,51,55,59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,177972885352,0,894813469080,[(17, 2500178629047),(5, 1777736130420)],[21,23,29,31,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,185933067922,0,1020157352411,[(21, -31840730280),(19, 82118163600),(7, 1813694422987)],[23,31,55,63]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,108010413451,0,568541790725,[(17, 2875479681837),(9, 107874877701)],[25,27,29,31,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,115970596021,0,600382521005,[(25, -31840730280),(19, 2965971694638),(11, 143833170268)],[27,31,59,63]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,87480872551,0,532845417876,[(25, 2520708169947),(21, 361968051204),(13, 143833170268)],[29,31,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,95441055121,0,572646330726,[(29, -39800912850),(27, 102647704500),(23, 452460064005),(15, 179791462835)],[31,63]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨20,116216185182,0,606743797763,[(2, 1421493764116)],[34,35,38,39,43,47,51,55,59,63]⟩])) (HAppend.hAppend [⟨21,146979846268,0,750327983007,[(34, -92290983258),(3, 1516934819237)],[35,39,43,47,51,55,59,63]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨22,95686644282,0,545155175063,[(34, 61588622700),(6, 1516934819237)],[38,39,47,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,126450305368,0,668209819407,[(38, -123054644344),(35, 82118163600),(7, 1612375874358)],[39,47,55,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,56487833467,0,302968708235,[(35, 2965971694638),(11, 1612375874358)],[43,47,59,63]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨25,35958292567,0,215749755402,[(43, 102647704500),(39, 452460064005),(15, 1707816929479)],[47,63]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,111021553701,0,645599781306,[(35, 1813694422987),(19, 381764220484)],[51,55,59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,90492012801,0,542952076806,[(51, 102647704500),(39, 1849652715554),(23, 477205275605)],[55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,20529540900,0,123177245400,[(51, 3056463707439),(43, 179791462835),(27, 477205275605)],[59,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,0,0,0,[(59, 123177245400),(55, 542952076806),(47, 215749755402),(31, 572646330726)],[63]⟩]))))))).toArray,[1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,34,35,38,39,43,47,51,55,59]⟩
def initial : Sparse.Cells := [(29, 120, 27586379712542),(28, 20, 16807150893552),(27, 30, -5240728428675),(26, 6, -6743007138069),(25, 30, -4293308339715),(24, 6, 3644356572523),(23, 12, -14240815659940),(22, 3, -1905399802495),(21, 3, -6289541914125),(20, 1, -1550029660638),(19, 40, -27817187515900),(18, 8, 453538748886),(17, 8, -3329371767386),(16, 2, -1754119526847),(15, 12, -12795087751574),(14, 3, -1190925687863),(13, 3, -7039841154357),(12, 1, -2890341958784),(11, 12, -20236059401106),(10, 3, -3160236040714),(9, 3, -3801144220340),(8, 1, -1847132127601),(7, 6, -15597319747236),(6, 2, -3450828403031),(5, 2, -4356234618966),(4, 1, -2142236588304),(3, 2, -7681090908703),(2, 1, -2971523424754),(1, 1, -4632119796637),(0, 1, -4601356135551)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,52,53,56,70,79,80,88,92]
def hB000P00000_2 : List Nat := [97,106,122,126,127,130,131]
def batchB000 : List Choice := [⟨1,133,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,89,[24,32,36,39,43,47,51,54,58,59,61,63,70,80,85]⟩]
def batchB002 : List Choice := [⟨3,69,[1,15,27,28,31,37,41,44,46,49,50,52,54,61,66,67]⟩]
def batchB003 : List Choice := [⟨4,39,[22,31]⟩,⟨5,24,[14,18]⟩,⟨6,21,[8,9,11,12,14,15,18]⟩]
def batchB006 : List Choice := [⟨7,20,[6,7,9,10,12,13,16]⟩,⟨9,18,[1,10]⟩,⟨11,8,[2,4,7]⟩,⟨13,8,[2,4,7]⟩,⟨15,10,[1,5,6,8,9]⟩,⟨17,18,[8]⟩]
def batchB012 : List Choice := [⟨19,10,[1]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,1,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,1,[]⟩,⟨34,36,[1,8,16,23,24,28,32,33]⟩,⟨35,8,[4,5]⟩,⟨38,10,[1,4,6,8]⟩,⟨39,5,[1,3]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,1,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB012)))⟩
end NOTTKernel.R00011

namespace NOTTKernel.R00011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00011

namespace NOTTKernel.R00011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00011

namespace NOTTKernel.R00011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00011

namespace NOTTKernel.R00011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 24, 487809690402755414631477155173080334998032593658571473975647158538051423954740155459653640712107103306669383927129513901617200763348427712831843244628531108374920475939300945136386509503842303344587230382720759266361493601941058866216908391156991230359046081397041081338070426551313360066844611432807009012966651171399811274151250030042638356294420014796237980156579223788077808388102609688667316919517536339565342427199045885255193617766421563930408753138900126913571826497809482562497838201228721887719939977775971632111701801875565238499804461844291486905016215384191002219047203682631994791687754603429038117874500977636264434243600919028323513700021366352550485225930084640996617706745058007704107518597466678888283286043738515061687711131832772629200295773294932261299120597590045)] 14 568881431837913163964530768333505270082705409)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 8, 106110985649426243703146448355246244743979984664015362903796177449446534715015666623182694447890352600169113883299478108911845027971649215026025672090288971156352280048902229103807039026364289383289499155377153673867553513080692351001678243328444106100044324966490141)] 1 39),(Sparse.frame 127 [(562949953421312, 24, 487809690402755414631477155173080334998032593658571473975647158538051423954740155459653640712107103306669383927129513901617200763348427712831843244628531108374920475939300945136386509503842303344587230382720759266361493601941058866216908391156991230359046081397041081338070426551313360066844611432807009012966651171399811274151250030042638356294420014796237980156579223788077808388102609688667316919517536339565342427199045885255193617766421563930408753138900126913571826497809482562497838201228721887719939977775971632111701801875565238499804461844291486905016215384191002219047203682631994791687754603429038117874500977636264434243600919028323513700021366352550485225930084640996617706745058007704107518597466678888283286043738515061687711131832772629200295773294932261299120597590045)] 10 32337165512098702263559219337225)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 133 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 37 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00011

namespace NOTTKernel.R00011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00011

namespace NOTTKernel.R00011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00011

namespace NOTTKernel.R00011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00011

namespace NOTTKernel.R00011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00011

namespace NOTTKernel.R00011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00011

namespace NOTTKernel.R00011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00011

namespace NOTTKernel.R00011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB006 passB012)))
end NOTTKernel.R00011

namespace NOTTKernel.R00011
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,0,1,1,2],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00011
