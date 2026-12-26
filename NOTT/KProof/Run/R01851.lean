import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052124711085,[],[[96210610089300000,4,3,4],[38269551935450000,7,4,5],[23535360002080000000,1,6],[1480865580634000000000,5,5,6],[1383983512017000,13,2,4,5],[74463872980000000,1,0],[74463872980000000,1,1],[74463872980000000,1,2],[74463872980000000,1,3],[74463872980000000,1,4],[74463872980000000,1,5]]⟩
def wire : List Int := (([7,2,-16355000539536,29,0,0,0,2398214323993,0,0,1,1,0,2460809260841,0,1,0,-62594936848,2,1,1,4892864554831,0,1,0,-2494650230838,3,2,1,4955459491679,0,2,2,-125189873696,1,-4989300461676,5,2,1,1069379361526,0,1,1,2782859798630,7,3,1,3564029592364] ++ ([0,2,5,-7483950692514,3,4174289697945,9,2,1,1421215448505,0,1,1,2079187624672,11,3,1,3915865679343,0,2,9,-7483950692514,3,3118781437008,13,3,1,29785549190,0,2,9,4174289697945,5,3118781437008,15,4,1,2524435780028,0,3,13,-9978600923352,11,5565719597260,7,4158375249344,18,2] ++ [1,2383321549398,0,1,2,5019086010866,19,3,1,2445916486246,0,2,18,-187784810544,3,7528629016299,23,4,1,1054486586931,0,2,19,5565719597260,7,10038172021732,27,4,1,1406322673910,0,2,19,4158375249344,11,10038172021732,31,5,1,14892774595,0,3,27,6957149496575,23,5197969061680,15,12547715027165])) ++ (([34,2,1,5750642199810,0,1,2,-1715555289958,35,3,1,5813237136658,0,2,34,-187784810544,3,-2573332934937,39,4,1,4421807237343,0,2,35,5565719597260,7,-3431110579916,43,4,1,4773643324322,0,2,35,4158375249344,11,-3431110579916,47,5,1,3382213425007,0,3,43,6957149496575,39,5197969061680] ++ [15,-4288888224895,50,3,1,3241099194377,0,2,34,7528629016299,18,-2573332934937,51,4,1,3303694131225,0,3,50,-250379747392,35,10038172021732,19,-3431110579916,55,5,1,1912264231910,0,3,51,6957149496575,39,12547715027165,23,-4288888224895,59,5,1,2264100318889,0,3,51,5197969061680,43,12547715027165,27,-4288888224895]) ++ ([63,6,1,872670419574,0,4,59,8348579395890,55,6237562874016,47,15057258032598,31,-5146665869874,107,5,1,3900972904748,0,1,43,4363352097870,111,6,1,2509543005433,0,2,107,8348579395890,47,5236022517444,123,6,1,1391429899315,0,2,107,15057258032598,59,5236022517444,127,7,1,0,0,3] ++ [123,9740009295205,111,17566801038031,63,6108692937018])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,107,111,123,127],29,127,-16355000539536,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2398214323993,0,9370187469747,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,107,111,123,127]⟩] (HAppend.hAppend [⟨1,2460809260841,0,9432782406595,[(0, -62594936848)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩] [⟨2,4892864554831,0,16557016926406,[(0, -2494650230838)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,107,111,123,127]⟩])) (HAppend.hAppend [⟨3,4955459491679,0,19254344742383,[(2, -125189873696),(1, -4989300461676)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1069379361526,0,6649922607965,[(1, 2782859798630)],[5,7,13,15,23,31,39,47,55,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3564029592364,0,16198168150556,[(5, -7483950692514),(3, 4174289697945)],[7,15,23,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1421215448505,0,7705430868902,[(1, 2079187624672)],[9,11,13,15,27,31,43,47,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3915865679343,0,17957348585451,[(9, -7483950692514),(3, 3118781437008)],[11,15,27,31,43,47,59,63,107,111,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,29785549190,0,3531141170957,[(9, 4174289697945),(5, 3118781437008)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2524435780028,0,13509742094309,[(13, -9978600923352),(11, 5565719597260),(7, 4158375249344)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,2383321549398,0,11537930915540,[(2, 5019086010866)],[18,19,23,27,31,50,51,55,59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,2445916486246,0,11725715726084,[(18, -187784810544),(3, 7528629016299)],[19,23,27,31,51,55,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1054486586931,0,6159996128824,[(19, 5565719597260),(7, 10038172021732)],[23,31,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1406322673910,0,7919176563719,[(19, 4158375249344),(11, 10038172021732)],[27,31,59,63,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,14892774595,0,962027067144,[(27, 6957149496575),(23, 5197969061680),(15, 12547715027165)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨15,5750642199810,0,26581654576516,[(2, -1715555289958)],[34,35,39,43,47,50,51,55,59,63,107,111,123,127]⟩] [⟨16,5813237136658,0,29341577329341,[(34, -187784810544),(3, -2573332934937)],[35,39,43,47,51,55,59,63,107,111,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,4421807237343,0,24893970838199,[(35, 5565719597260),(7, -3431110579916)],[39,47,55,63,111,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4773643324322,0,27004987360073,[(35, 4158375249344),(11, -3431110579916)],[43,47,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3382213425007,0,21165950969616,[(43, 6957149496575),(39, 5197969061680),(15, -4288888224895)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨20,3241099194377,0,19053025560217,[(34, 7528629016299),(18, -2573332934937)],[50,51,55,59,63,123,127]⟩]) (HAppend.hAppend [⟨21,3303694131225,0,19303405307609,[(50, -250379747392),(35, 10038172021732),(19, -3431110579916)],[51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,1912264231910,0,12346255811034,[(51, 6957149496575),(39, 12547715027165),(23, -4288888224895)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,2264100318889,0,14457272332908,[(51, 5197969061680),(43, 12547715027165),(27, -4288888224895)],[59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨24,872670419574,0,6108692937018,[(59, 8348579395890),(55, 6237562874016),(47, 15057258032598),(31, -5146665869874)],[63,127]⟩] (List.replicate 43 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,3900972904748,0,24797267327803,[(43, 4363352097870)],[107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,2509543005433,0,17566801038031,[(107, 8348579395890),(47, 5236022517444)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨27,1391429899315,0,9740009295205,[(107, 15057258032598),(59, 5236022517444)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,0,0,0,[(123, 9740009295205),(111, 17566801038031),(63, 6108692937018)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,107,111,123]⟩
def initial : Sparse.Cells := [(28, 132, 610885490009637),(27, 26, -96215428604098),(26, 26, -254133393609671),(25, 6, -93886018979716),(24, 80, -237438191402170),(23, 20, -197393408168850),(22, 20, -169246521210530),(21, 8, -115744271350278),(20, 2, -29440474738478),(19, 20, -315059301354175),(18, 6, -120066131566936),(17, 6, -113029409827356),(16, 3, -66281393322880),(15, 1, -20565206060332),(14, 20, -45673649321215),(13, 6, -52719718558696),(12, 6, -45682996819116),(11, 3, -39342828119584),(10, 1, -13830564759508),(9, 8, -120583365510253),(8, 2, -20680072394513),(7, 3, -55966532252340),(6, 1, -14338407851712),(5, 3, -53151843556508),(4, 1, -13634735677754),(3, 2, -40381736582130),(2, 1, -18849650770374),(1, 1, -16417595476384),(0, 1, -16355000539536)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨9,8,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨18,5,[]⟩,⟨19,4,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01851

namespace NOTTKernel.R01851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01851

namespace NOTTKernel.R01851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01851

namespace NOTTKernel.R01851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01851

namespace NOTTKernel.R01851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01851

namespace NOTTKernel.R01851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01851

namespace NOTTKernel.R01851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01851
