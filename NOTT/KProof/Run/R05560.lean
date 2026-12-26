import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,31,39],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021667427391,[],[[277029041855900000,4,1,2],[20361634576400000,4,3,4],[30413900458440000,7,4,5],[47165657199400000,4,6,7],[742756199279000000000,5,5,7],[2770290418559000000,27,8688],[27084284240000000,1,0],[27084284240000000,1,1],[27084284240000000,1,2],[27084284240000000,1,3],[27084284240000000,1,4],[27084284240000000,1,5],[27084284240000000,1,6],[27084284240000000,1,7]]⟩
def wire : List Int := (([8,6,-21842035615713,25,0,0,0,2993634988417,-16621742511354,0,1,1,0,3207426972437,-16621742511354,1,0,-213791984020,2,1,1,18958998963,0,1,0,2974675989454,3,2,1,232750982983,0,2,2,-427583968040,1,5949351978908,5,2,1,7272025515275,-16621742511354,1,1,-8129197085676,7,3,1,4312172795793] ++ ([0,2,5,8879558158446,3,-12238265438430,9,2,1,2986278928278,-16621742511354,1,1,442296088318,11,3,1,11602938824,0,2,9,8924027968362,3,663444132477,13,3,1,7050877471116,-16621742511354,2,9,-12193795628514,5,663444132477,15,4,1,4091024751634,0,3,13,11839410877928,11,-16317687251240,7,884592176636,23,4] ++ [1,700929901423,0,1,7,14444971577480,31,5,1,514118455706,0,2,23,934057228585,15,17884531479640,37,3,1,8825194734137,-16621742511354,1,5,-4659507656586,39,4,1,5899678613097,0,2,37,11702064484160,7,-6350023269216,45,4,1,8604046689978,-16621742511354,2,37,884592176636,13,-6212676875448,47,5,1,5678530568938])) ++ ([0,3,45,14627580605200,39,1105740220795,15,-7937529086520,55,5,1,2288435718727,0,2,39,18056214471850,23,-7937529086520,63,6,1,2101624273010,0,3,55,1120868674302,47,21461437775568,31,-9525034903824,95,6,1,5416856847,0,1,31,3052209593154,127,7,1,1592922674151,0,2,95,-11112540721128,63,3560911192013] ++ ([167,5,1,4306755938946,0,1,39,7964613370755,175,6,1,4085607894787,0,2,167,1326888264954,47,9557536044906,183,6,1,695513044576,0,2,167,21667457366220,55,9557536044906,191,7,1,508701598859,0,3,183,1307680120019,175,25038344071496,63,11150458719057,255,8,1,0,0,2,191,4069612790872] ++ [127,12743381393208])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,167,175,183,191,255],25,255,-21842035615713,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2993634988417,-16621742511354,9460430647525,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,167,175,183,191,255]⟩] [⟨1,3207426972437,-16621742511354,12862690605019,[(0, -213791984020)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,167,175,183,191,255]⟩]) (HAppend.hAppend [⟨2,18958998963,0,6485754658071,[(0, 2974675989454)],[2,3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend [⟨3,232750982983,0,6913338626111,[(2, -427583968040),(1, 5949351978908)],[3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7272025515275,-16621742511354,28941637229745,[(1, -8129197085676)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4312172795793,0,20062079071299,[(5, 8879558158446),(3, -12238265438430)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2986278928278,-16621742511354,15173922461996,[(1, 442296088318)],[9,11,13,15,31,45,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,11602938824,0,6249894493634,[(9, 8924027968362),(3, 663444132477)],[11,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,7050877471116,-16621742511354,34406992622802,[(9, -12193795628514),(5, 663444132477)],[13,15,31,45,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4091024751634,0,22567581744874,[(13, 11839410877928),(11, -16317687251240),(7, 884592176636)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,700929901423,0,5617107493819,[(7, 14444971577480)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,514118455706,0,4683050265234,[(23, 934057228585),(15, 17884531479640)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨12,8825194734137,-16621742511354,44693107911807,[(5, -4659507656586)],[37,39,45,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,5899678613097,0,32991043427647,[(37, 11702064484160),(7, -6350023269216)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,8604046689978,-16621742511354,51309089890697,[(37, 884592176636),(13, -6212676875448)],[45,47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,5678530568938,0,36681509285497,[(45, 14627580605200),(39, 1105740220795),(15, -7937529086520)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2288435718727,0,14934828955797,[(39, 18056214471850),(23, -7937529086520)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,2101624273010,0,15220071509929,[(55, 1120868674302),(47, 21461437775568),(31, -9525034903824)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,5416856847,0,1630840672080,[(31, 3052209593154)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,1592922674151,0,12743381393208,[(95, -11112540721128),(63, 3560911192013)],[127,255]⟩] (List.replicate 39 (default : Site)))) (HAppend.hAppend [⟨20,4306755938946,0,27044750277111,[(39, 7964613370755)],[167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4085607894787,0,29107956862368,[(167, 1326888264954),(47, 9557536044906)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,695513044576,0,5377292910891,[(167, 21667457366220),(55, 9557536044906)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,508701598859,0,4069612790872,[(183, 1307680120019),(175, 25038344071496),(63, 11150458719057)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 4069612790872),(127, 12743381393208)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,167,175,183,191]⟩
def initial : Sparse.Cells := [(24, 107, 230629888176378),(23, 63, -53575694313747),(22, 11, -50757104565285),(21, 19, -405028415227917),(20, 4, -91517500801410),(19, 44, -532888804635963),(18, 11, -72292595111925),(17, 33, -455868330928059),(16, 7, -112812185543097),(15, 15, -462181508159913),(14, 3, -159579429143178),(13, 4, -123375954284430),(12, 1, -51466274853349),(11, 11, -105866900636619),(10, 3, -37848501886507),(9, 8, -213896822272987),(8, 2, -96572392715569),(7, 3, -46764034493223),(6, 1, -38235274022769),(5, 3, -81183416618947),(4, 1, -46806767196763),(3, 2, -35401419215124),(2, 1, -18867359626259),(1, 1, -38677570111087),(0, 1, -38463778127067)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,122,[]⟩]
def batchB001 : List Choice := [⟨3,62,[]⟩]
def batchB002 : List Choice := [⟨5,36,[]⟩,⟨7,23,[]⟩]
def batchB004 : List Choice := [⟨9,53,[]⟩,⟨11,13,[]⟩,⟨13,13,[]⟩,⟨15,8,[]⟩]
def batchB008 : List Choice := [⟨23,14,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB008)))⟩
end NOTTKernel.R05560

namespace NOTTKernel.R05560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05560

namespace NOTTKernel.R05560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05560

namespace NOTTKernel.R05560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05560

namespace NOTTKernel.R05560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 18, 38983928160435895808823568767225940688908930925527257118355752752365421348624526949996779074102480756506215186430798905693510766751177734150486602661680408812666185047119637052652900348217080986331555458021146907698965128388617568546069562051219474844576848419675737756956081126583359804801380326159698216539813299714609913997003507210084367801650951716898397586136460962995007253374125488674760948375454203844729796409421871987581165961104746662186628795126593154064670746384051019595303636087990776107631152537386022681140213714744685254245497980381014364278427196673954358223189177047287653280944774010575627736289693428035002392)] 10 60230431082182666362639221790722)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 18, 38983928160435895808823568767225940688908930925527257118355752752365421348624526949996779074102480756506215186430798905693510766751177734150486602661680408812666185047119637052652900348217080986331555458021146907698965128388617568546069562051219474844576848419675737756956081126583359804801380326159698216539813299714609913997003507210084367801650951716898397586136460962995007253374125488674760948375454203844729796409421871987581165961104746662186628795126593154064670746384051019595303636087990776107631152537386022681140213714744685254245497980381014364278427196673954358223189177047287653280944774010575627736289693428035002392)] 7 7011745018207312836619)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 122 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 26 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05560

namespace NOTTKernel.R05560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05560

namespace NOTTKernel.R05560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05560

namespace NOTTKernel.R05560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05560

namespace NOTTKernel.R05560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05560

namespace NOTTKernel.R05560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05560

namespace NOTTKernel.R05560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB008)))
end NOTTKernel.R05560

namespace NOTTKernel.R05560
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,31,39],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05560
