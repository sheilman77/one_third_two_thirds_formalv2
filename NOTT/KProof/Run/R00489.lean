import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007377627390,[],[[404896130192600000,0,3,4],[517040319178000000,0,4,5],[3903177531470000,7,2,3],[19515887657350000000,25,6,20,157],[10539467700000000,1,0],[10539467700000000,1,1],[10539467700000000,1,2],[10539467700000000,1,3],[10539467700000000,1,4],[10539467700000000,1,5],[10539467700000000,1,6]]⟩
def wire : List Int := (([7,4,-6050006027111,23,0,0,0,397695380536,0,0,1,1,1,493654911311,0,1,0,-95959530775,2,1,1,396641433766,0,1,0,1053946770,3,2,1,492600964541,0,2,2,-191919061550,1,2107893540,5,2,1,5269733850,0,1,1,976770354922,7,3,1,4215787080] ++ [0,2,5,3161840310,3,1465155532383,9,2,1,882918717688,0,1,1,-778527612754,11,3,1,881864770918,0,2,9,3161840310,3,-1167791419131,13,3,1,394533540227,0,2,9,1465155532383,5,-1167791419131,15,4,1,393479593457,0,3,13,4215787080,11,1953540709844,7,-1557055225508,18,2]) ++ ([1,395587486996,0,1,2,4051069195466,19,3,1,491547017771,0,2,18,-287878592325,3,4052123142236,23,4,1,3161840310,0,2,19,1953540709844,7,4053177089006,27,4,1,880810824148,0,2,19,-1557055225508,11,4215787080,31,5,1,392425646687,0,3,27,2441925887305,23,-1946319031885,15,5269733850] ++ ([37,3,1,4215787080,0,1,5,5173565032090,39,4,1,3161840310,0,2,37,4215787080,7,5174618978860,45,4,1,393479593457,0,2,37,-1557055225508,13,5174618978860,47,5,1,392425646687,0,3,45,5269733850,39,-1946319031885,15,5175672925630,55,5,1,2107893540,0,2,39,4054231035776] ++ [23,5269733850,63,6,1,391371699917,0,3,55,-2335582838262,47,6323680620,31,6323680620,111,6,1,1053946770,0,1,47,2348230199502,127,7,1,0,0,2,111,7377627390,63,2739601899419])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,111,127],23,127,-6050006027111,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,397695380536,0,2078112752838,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,111,127]⟩] [⟨1,493654911311,0,2174072283613,[(0, -95959530775)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,111,127]⟩]) (HAppend.hAppend [⟨2,396641433766,0,2467376559214,[(0, 1053946770)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,111,127]⟩] (HAppend.hAppend [⟨3,492600964541,0,2659295620764,[(2, -191919061550),(1, 2107893540)],[3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5269733850,0,1197301928691,[(1, 976770354922)],[5,7,13,15,23,31,37,39,45,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4215787080,0,1194140088381,[(5, 3161840310),(3, 1465155532383)],[7,15,23,31,39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,882918717688,0,4220566633352,[(1, -778527612754)],[9,11,13,15,27,31,45,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,881864770918,0,4704736023733,[(9, 3161840310),(3, -1167791419131)],[11,15,27,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,394533540227,0,2755411100969,[(9, 1465155532383),(5, -1167791419131)],[13,15,31,45,47,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,393479593457,0,2751195313889,[(13, 4215787080),(11, 1953540709844),(7, -1557055225508)],[15,31,47,63,111,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨10,395587486996,0,2074950912526,[(2, 4051069195466)],[18,19,23,27,31,55,63,127]⟩] (HAppend.hAppend [⟨11,491547017771,0,2362829504851,[(18, -287878592325),(3, 4052123142236)],[19,23,27,31,55,63,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,3161840310,0,409288795007,[(19, 1953540709844),(7, 4053177089006)],[23,31,55,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,880810824148,0,5187851467344,[(19, -1557055225508),(11, 4215787080)],[27,31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,392425646687,0,2745925580039,[(27, 2441925887305),(23, -1946319031885),(15, 5269733850)],[31,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,4215787080,0,413504582087,[(5, 5173565032090)],[37,39,45,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,3161840310,0,409288795007,[(37, 4215787080),(7, 5174618978860)],[39,47,55,63,111,127]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,393479593457,0,2360877560742,[(37, -1557055225508),(13, 5174618978860)],[45,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,392425646687,0,2355607826892,[(45, 5269733850),(39, -1946319031885),(15, 5175672925630)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2107893540,0,404019061157,[(39, 4054231035776),(23, 5269733850)],[55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,391371699917,0,2739601899419,[(55, -2335582838262),(47, 6323680620),(31, 6323680620)],[63,127]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨21,1053946770,0,7377627390,[(47, 2348230199502)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(111, 7377627390),(63, 2739601899419)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,111]⟩
def initial : Sparse.Cells := [(22, 60, 38973229133322),(21, 15, 19911058909089),(20, 45, -104330579660472),(19, 10, 13993992288325),(18, 15, -15312394083441),(17, 3, -2999771699014),(16, 4, 911991448661),(15, 1, 4369829126),(14, 20, -79877678304436),(13, 6, -32866405289078),(12, 6, -3166541706540),(11, 3, -6566243998965),(10, 1, -1997882884875),(9, 8, -46860530312138),(8, 2, -11796324260352),(7, 3, -21641642974829),(6, 1, -6924493170640),(5, 3, -14620451104125),(4, 1, -5169195202964),(3, 2, -12384728806237),(2, 1, -6048952080341),(1, 1, -6145965557886),(0, 1, -6050006027111)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,101,[]⟩]
def batchB001 : List Choice := [⟨2,40,[]⟩,⟨3,20,[]⟩]
def batchB003 : List Choice := [⟨5,46,[]⟩,⟨7,14,[]⟩,⟨9,21,[]⟩,⟨11,10,[]⟩]
def batchB007 : List Choice := [⟨13,8,[]⟩,⟨15,4,[]⟩,⟨18,5,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R00489

namespace NOTTKernel.R00489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00489

namespace NOTTKernel.R00489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00489

namespace NOTTKernel.R00489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00489

namespace NOTTKernel.R00489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 20, 1942435509733678487647255357703375155814784274362158149948395249919861229677117514757341688228562437995201269826566734196118307220708503406365683815435609834444162799576488650125670331254058082292226507390191853503813198167502953655389479251684275247414208697680526902227507939243101477032866391211975735410001383748542210950477957946791803214861933422542130587888012405021798022877167812958446608440993526136073436328775312423832292541884097466715991283411431955614235214615103452618211996057295574823949835753814200145367237932671815269332628189497219295502121874732751731884224030163459589791298862373355099992307014358399765507563705943070714548379373232455217174)] 12 82447198326324279713311236525094082561)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 6, 13148637300246718979376104233690961555632988089515113459163018098348292513081702855295996172290148145261051698947793602237094196285341405705611795313194204163026867332058008700991068274250799586206117910)] 1 31),(Sparse.frame 127 [(1125899906842624, 20, 1942435509733678487647255357703375155814784274362158149948395249919861229677117514757341688228562437995201269826566734196118307220708503406365683815435609834444162799576488650125670331254058082292226507390191853503813198167502953655389479251684275247414208697680526902227507939243101477032866391211975735410001383748542210950477957946791803214861933422542130587888012405021798022877167812958446608440993526136073436328775312423832292541884097466715991283411431955614235214615103452618211996057295574823949835753814200145367237932671815269332628189497219295502121874732751731884224030163459589791298862373355099992307014358399765507563705943070714548379373232455217174)] 4 266401265683)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 101 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 5 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00489

namespace NOTTKernel.R00489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00489

namespace NOTTKernel.R00489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00489

namespace NOTTKernel.R00489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00489

namespace NOTTKernel.R00489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00489

namespace NOTTKernel.R00489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R00489

namespace NOTTKernel.R00489
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00489
