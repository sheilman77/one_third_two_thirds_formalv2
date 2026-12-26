import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,5,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038461666551,[],[[296129231367600000,4,1,2],[80530564850000000000,5,2,4],[26631067637710000,7,4,5],[13928642256630000000,1,6],[815981796966000,12,3,5],[2091718858867000000,27,7958],[54945237930000000,1,0],[54945237930000000,1,1],[54945237930000000,1,2],[54945237930000000,1,3],[54945237930000000,1,4],[54945237930000000,1,5]]⟩
def wire : List Int := (([7,6,-25298114569970,24,0,0,0,3733132307721,-12550313153202,0,1,1,0,4023750429214,-12550313153202,1,0,-290618121493,2,1,1,550763389817,0,1,0,3182368917904,3,2,1,841381511310,0,2,2,-581236242986,1,6364737835808,5,2,1,7264820195098,-12550313153202,1,1,-6482139531768,7,3,1,4082451277194] ++ [0,2,5,9547106753712,3,-9723209297652,9,2,1,3202274108455,-12550313153202,1,1,1642952641518,11,3,1,19905190551,0,2,9,9547106753712,3,2464428962277,13,3,1,6443343874339,-12550313153202,2,9,-9723209297652,5,2464428962277,15,4,1,3260974956435,0,3,13,12729475671616,11,-12964279063536,7,3285905283036,21,3]) ++ ([1,4014834286249,-12550313153202,1,5,9749957726547,23,4,1,832465368345,0,2,21,12729475671616,7,12999943635396,29,4,1,3193357965490,-12550313153202,2,21,3285905283036,13,12999943635396,31,5,1,10989047586,0,3,29,15911844589520,23,4107381603795,15,16249929544245,37,3,1,10738414232042,-12550313153202,1,5,-10420782110832,39,4] ++ ([1,7556045314138,0,2,37,12729475671616,7,-13894376147776,45,4,1,9916937911283,-12550313153202,2,37,3285905283036,13,-13894376147776,47,5,1,6734568993379,0,3,45,15911844589520,39,4107381603795,15,-17367970184720,53,4,1,7488428323193,-12550313153202,2,37,12999943635396,21,-13894376147776,55,5,1,4306059405289,0,3,53,15911844589520] ++ [39,16249929544245,23,-17367970184720,61,5,1,6666952002434,-12550313153202,3,53,4107381603795,45,16249929544245,29,-17367970184720,63,6,1,3484583084530,0,4,61,19094213507424,55,4928857924554,47,19499915453094,31,-20841564221664,119,6,1,821476320759,0,1,55,20907498507180,127,7,1,0,0,2,119,5750334245313,63,24392081591710])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,119,127],24,127,-25298114569970,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3733132307721,-12550313153202,11901729487950,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,119,127]⟩] [⟨1,4023750429214,-12550313153202,15665334648840,[(0, -290618121493)],[1,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,119,127]⟩]) (HAppend.hAppend [⟨2,550763389817,0,8719360570046,[(0, 3182368917904)],[2,3,7,11,15,23,31,39,47,55,63,119,127]⟩] (HAppend.hAppend [⟨3,841381511310,0,9300596813032,[(2, -581236242986),(1, 6364737835808)],[3,7,11,15,23,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7264820195098,-12550313153202,30137332372004,[(1, -6482139531768)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4082451277194,0,20657842609237,[(5, 9547106753712),(3, -9723209297652)],[7,15,23,31,39,47,55,63,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3202274108455,-12550313153202,16383274604467,[(1, 1642952641518)],[9,11,13,15,29,31,45,47,61,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,19905190551,0,6836167850755,[(9, 9547106753712),(3, 2464428962277)],[11,15,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,6443343874339,-12550313153202,32462305594962,[(9, -9723209297652),(5, 2464428962277)],[13,15,29,31,45,47,61,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3260974956435,0,19800446914291,[(13, 12729475671616),(11, -12964279063536),(7, 3285905283036)],[15,31,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,4014834286249,-12550313153202,20387374645457,[(5, 9749957726547)],[21,23,29,31,53,55,61,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,832465368345,0,7657898973841,[(21, 12729475671616),(7, 12999943635396)],[23,31,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,3193357965490,-12550313153202,19462361959566,[(21, 3285905283036),(13, 12999943635396)],[29,31,61,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,10989047586,0,3550517370046,[(29, 15911844589520),(23, 4107381603795),(15, 16249929544245)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,10738414232042,-12550313153202,55569620977409,[(5, -10420782110832)],[37,39,45,47,53,55,61,63,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,7556045314138,0,42907762296738,[(37, 12729475671616),(7, -13894376147776)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,9916937911283,-12550313153202,59736224643379,[(37, 3285905283036),(13, -13894376147776)],[45,47,61,63,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,6734568993379,0,43891997044804,[(45, 15911844589520),(39, 4107381603795),(15, -17367970184720)],[47,63,127]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,7488428323193,-12550313153202,42569677342013,[(37, 12999943635396),(21, -13894376147776)],[53,55,61,63,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,4306059405289,0,26657832752493,[(53, 15911844589520),(39, 16249929544245),(23, -17367970184720)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,6666952002434,-12550313153202,43486295099134,[(53, 4107381603795),(45, 16249929544245),(29, -17367970184720)],[61,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨21,3484583084530,0,24392081591710,[(61, 19094213507424),(55, 4928857924554),(47, 19499915453094),(31, -20841564221664)],[63,127]⟩] (List.replicate 55 (default : Site)))) (HAppend.hAppend [⟨22,821476320759,0,5750334245313,[(55, 20907498507180)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(119, 5750334245313),(63, 24392081591710)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,119]⟩
def initial : Sparse.Cells := [(23, 58, 194258487368447),(22, 10, -39099726309902),(21, 48, -994965045176861),(20, 8, -347829353789115),(19, 10, -248174711381702),(18, 2, -90807627649531),(17, 15, -562518658715190),(16, 3, -167920873414736),(15, 4, -155336467921305),(14, 1, -55041967487265),(13, 15, -118762382292852),(12, 3, -93961494011013),(11, 4, -54482768734410),(10, 1, -34871227649886),(9, 8, -202133555544735),(8, 2, -88376058914955),(7, 3, -51390792122386),(6, 1, -36496093203147),(5, 3, -83891160815530),(4, 1, -44621185376433),(3, 2, -41920976750707),(2, 1, -22115745652066),(1, 1, -38139045844665),(0, 1, -37848427723172)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,68,[]⟩,⟨3,25,[]⟩]
def batchB002 : List Choice := [⟨5,32,[]⟩,⟨7,6,[]⟩,⟨9,26,[]⟩,⟨11,8,[]⟩,⟨13,10,[]⟩,⟨15,2,[]⟩]
def batchB008 : List Choice := [⟨21,14,[]⟩,⟨23,4,[]⟩,⟨29,4,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R03373

namespace NOTTKernel.R03373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03373

namespace NOTTKernel.R03373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03373

namespace NOTTKernel.R03373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03373

namespace NOTTKernel.R03373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03373

namespace NOTTKernel.R03373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03373

namespace NOTTKernel.R03373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03373

namespace NOTTKernel.R03373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB008))
end NOTTKernel.R03373

namespace NOTTKernel.R03373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,5,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03373
