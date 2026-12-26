import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005558608816,[],[[913112913523600000,0,4,5],[21080976443100000,3,3,4,3],[6587559264350000000,1,7],[6948261020000000,1,0],[6948261020000000,1,1],[6948261020000000,1,2],[6948261020000000,1,3],[6948261020000000,1,4],[6948261020000000,1,5],[6948261020000000,1,6]]⟩
def wire : List Int := (([8,2,-9145989557240,24,0,0,0,663619709148,0,0,1,1,0,682530191139,0,1,0,-18910481991,2,1,1,662924883046,0,1,0,694826102,3,2,1,681835365037,0,2,2,-37820963982,1,1389652204,5,2,1,681835365037,0,1,1,1389652204,7,3,1,681140538935] ++ [0,2,5,2084478306,3,2084478306,9,2,1,451420292514,0,1,1,462219797250,11,3,1,450725466412,0,2,9,2084478306,3,693329695875,13,3,1,450725466412,0,2,9,2084478306,5,693329695875,15,4,1,450030640310,0,3,13,2779304408,11,2779304408,7,924439594500,23,4]) ++ ([1,891255477264,0,1,7,-840459753316,31,5,1,660145578639,0,2,23,1155549493125,15,-1050574691645,35,3,1,681140538935,0,1,3,9133213613542,39,4,1,680445712833,0,2,35,2779304408,7,9133908439644,43,4,1,450030640310,0,2,35,924439594500,11,9133908439644,47,5,1,449335814208] ++ ([0,3,43,3474130510,39,1155549493125,15,9134603265746,55,5,1,890560651162,0,2,39,-1050574691645,23,3474130510,63,6,1,659450752537,0,3,55,1386659391750,47,-1260689629974,31,4168956612,87,5,1,890560651162,0,1,23,3474130510,95,6,1,659450752537,0,2,87,1386659391750,31,4168956612] ++ [119,6,1,889865825060,0,2,87,4168956612,55,4168956612,127,7,1,658755926435,0,3,119,1617769290375,95,4863782714,63,4863782714,191,7,1,694826102,0,1,63,4611291485045,255,8,1,0,0,2,191,5558608816,127,5270047411480])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,191,255],24,255,-9145989557240,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,663619709148,0,4018617456801,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,191,255]⟩] [⟨1,682530191139,0,4037527938792,[(0, -18910481991)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,191,255]⟩]) (HAppend.hAppend [⟨2,662924883046,0,4228732395129,[(0, 694826102)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend [⟨3,681835365037,0,4266553359111,[(2, -37820963982),(1, 1389652204)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,681835365037,0,4266553359111,[(1, 1389652204)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,681140538935,0,4494883953328,[(5, 2084478306),(3, 2084478306)],[7,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,451420292514,0,3575308141542,[(1, 462219797250)],[9,11,13,15,31,43,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,450725466412,0,3573223663236,[(9, 2084478306),(3, 693329695875)],[11,15,31,43,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,450725466412,0,3573223663236,[(9, 2084478306),(5, 693329695875)],[13,15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,450030640310,0,3570444358828,[(13, 2779304408),(11, 2779304408),(7, 924439594500)],[15,31,47,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,891255477264,0,5776568543598,[(7, -840459753316)],[23,31,55,63,87,95,119,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,660145578639,0,4621019050473,[(23, 1155549493125),(15, -1050574691645)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,681140538935,0,4284074188897,[(3, 9133213613542)],[35,39,43,47,55,63,119,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,680445712833,0,4511709957012,[(35, 2779304408),(7, 9133908439644)],[39,47,55,63,119,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,450030640310,0,3359634594397,[(35, 924439594500),(11, 9133908439644)],[43,47,63,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,449335814208,0,3356160463887,[(43, 3474130510),(39, 1155549493125),(15, 9134603265746)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,890560651162,0,6003509485611,[(39, -1050574691645),(23, 3474130510)],[55,63,119,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,659450752537,0,4616850093861,[(55, 1386659391750),(47, -1260689629974),(31, 4168956612)],[63,127,191,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,890560651162,0,6661570585944,[(23, 3474130510)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,659450752537,0,5274911194194,[(87, 1386659391750),(31, 4168956612)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,889865825060,0,6887816701855,[(87, 4168956612),(55, 4168956612)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,658755926435,0,5270047411480,[(119, 1617769290375),(95, 4863782714),(63, 4863782714)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,694826102,0,5558608816,[(63, 4611291485045)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 5558608816),(127, 5270047411480)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,191]⟩
def initial : Sparse.Cells := [(23, 99, 52172141910208),(22, 37, 35765758799545),(21, 62, -310542224927289),(20, 11, -65413492702412),(19, 14, -128320221190296),(18, 3, -30014839902674),(17, 37, -134852026147120),(16, 8, -35444511322470),(15, 18, 14656982843754),(14, 5, 3509843198797),(13, 5, -176797961571),(12, 2, -80198855063),(11, 11, -102511217985604),(10, 3, -30025262294204),(9, 8, -67548006637615),(8, 2, -17170776454827),(7, 3, -25660562454072),(6, 1, -8702680241981),(5, 3, -27503883034256),(4, 1, -9163510387027),(3, 2, -18346626082147),(2, 1, -9145294731138),(1, 1, -9164900039231),(0, 1, -9145989557240)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,116,[]⟩]
def batchB001 : List Choice := [⟨3,66,[]⟩]
def batchB002 : List Choice := [⟨5,57,[]⟩,⟨7,22,[]⟩]
def batchB004 : List Choice := [⟨9,64,[59]⟩,⟨11,22,[17]⟩]
def batchB006 : List Choice := [⟨13,15,[10]⟩,⟨15,10,[5]⟩,⟨23,11,[]⟩,⟨31,5,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB006)))⟩
end NOTTKernel.R04927

namespace NOTTKernel.R04927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04927

namespace NOTTKernel.R04927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04927

namespace NOTTKernel.R04927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04927

namespace NOTTKernel.R04927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 19, 21209378941032102116588130079795715964507190352174777375446349476830089993776519010051105602625901299765501457165031986160443599043847845525510325977049975242347015994404220549247297509715803493402315224837941341395683593802190468825812542538361991376809620257709135204634585730554686714624866967016209949389742326480999509777152195665371794541250861142038885856254605807061855726662881731067808335478853434451406140213651186620476825557310462949355834186090374586063067678383892468468276214164946045327512942262044675757040967141708155774010045200512959711266239529016314116878680184892363688666002451870438997846497110006566366058441854822012912140976151)] 9 29414225289541282069859014658)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 8, 348264735526251946719371140536165731544255812929763025531809360999003572780300435622081234184692059435857582734404343321823261454513320489449042397965043302589135838711110144883640206129249967470334826633964455246031876970253872625676087563042750111932263768823569350185757548567)] 3 398522383),(Sparse.frame 126 [(9007199254740992, 10, 9629383860407783410594274958827448035698979906915470703870994338959258430100430319052588969040509220337971689037489802194303819992360137956949581275877231896568842190419846827538995984814922062161734793288282479961418644826962206044991390725404226735837561632707488939458960325192455102832140370521848253122101629174824709203994828509832465023111191)] 2 194591),(Sparse.frame 127 [(4503599627370496, 19, 21209378941032102116588130079795715964507190352174777375446349476830089993776519010051105602625901299765501457165031986160443599043847845525510325977049975242347015994404220549247297509715803493402315224837941341395683593802190468825812542538361991376809620257709135204634585730554686714624866967016209949389742326480999509777152195665371794541250861142038885856254605807061855726662881731067808335478853434451406140213651186620476825557310462949355834186090374586063067678383892468468276214164946045327512942262044675757040967141708155774010045200512959711266239529016314116878680184892363688666002451870438997846497110006566366058441854822012912140976151)] 5 1672005128599567)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 116 :=
  Sparse.segment view sB000P00000_1 96 [] [] 20 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R04927

namespace NOTTKernel.R04927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R04927

namespace NOTTKernel.R04927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04927

namespace NOTTKernel.R04927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04927

namespace NOTTKernel.R04927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04927

namespace NOTTKernel.R04927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04927

namespace NOTTKernel.R04927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB006)))
end NOTTKernel.R04927

namespace NOTTKernel.R04927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04927
