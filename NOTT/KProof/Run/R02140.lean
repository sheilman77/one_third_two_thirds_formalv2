import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,18],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003034472210,[],[[296274711770600000,0,2,3],[595000355496100000,0,3,4],[66106073385500000,0,5,6],[4266220895080000000,1,6],[4334960300000000,1,0],[4334960300000000,1,1],[4334960300000000,1,2],[4334960300000000,1,3],[4334960300000000,1,4],[4334960300000000,1,5]]⟩
def wire : List Int := (([7,2,-6773982288882,26,0,0,0,429223065688,0,0,1,1,0,428789569658,0,1,0,433496030,2,1,1,428789569658,0,1,0,433496030,3,2,1,428356073628,0,2,2,866992060,1,866992060,5,2,1,428356073628,0,1,1,866992060,7,3,1,427922577598] ++ ([0,2,5,1300488090,3,1300488090,9,2,1,428356073628,0,1,1,2963614109766,11,3,1,427922577598,0,2,9,1300488090,3,2964047605796,13,3,1,427922577598,0,2,9,1300488090,5,1300488090,15,4,1,427489081568,0,3,13,1733984120,11,1733984120,7,1733984120,18,2] ++ [1,428356073628,0,1,2,5950870547021,19,3,1,427922577598,0,2,18,1300488090,3,5951304043051,23,4,1,427489081568,0,2,19,1733984120,7,5951737539081,27,4,1,427489081568,0,2,19,2964481101826,11,1733984120,31,5,1,427055585538,0,3,27,2167480150,23,2167480150,15,2167480150])) ++ ([39,4,1,427489081568,0,1,7,1733984120,47,5,1,427055585538,0,2,39,2167480150,15,2167480150,55,5,1,427055585538,0,2,39,5952171035111,23,2167480150,63,6,1,426622089508,0,3,55,2600976180,47,2600976180,31,2600976180,82,3,1,1733984120,0,1,18,1940927002379] ++ ([83,4,1,1300488090,0,2,82,1733984120,19,2367549091887,87,5,1,866992060,0,2,83,2167480150,23,2794171181395,91,5,1,866992060,0,2,83,2964914597856,27,2794171181395,95,6,1,433496030,0,3,91,2600976180,87,2600976180,31,3220793270903,119,6,1,433496030,0,2] ++ [87,2600976180,55,2559732537048,127,7,1,0,0,3,119,3034472210,95,3034472210,63,2986354626556])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,82,83,87,91,95,119,127],26,127,-6773982288882,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,429223065688,0,2995458043186,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,82,83,87,91,95,119,127]⟩] [⟨1,428789569658,0,2995024547156,[(0, 433496030)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩]) (HAppend.hAppend [⟨2,428789569658,0,2995024547156,[(0, 433496030)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,82,83,87,91,95,119,127]⟩] (HAppend.hAppend [⟨3,428356073628,0,2994157555096,[(2, 866992060),(1, 866992060)],[3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,428356073628,0,2994157555096,[(1, 866992060)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,427922577598,0,2992857067006,[(5, 1300488090),(3, 1300488090)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,428356073628,0,2802841101995,[(1, 2963614109766)],[9,11,13,15,27,31,47,63,91,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,427922577598,0,2801540613905,[(9, 1300488090),(3, 2964047605796)],[11,15,27,31,47,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,427922577598,0,2992857067006,[(9, 1300488090),(5, 1300488090)],[13,15,31,47,63,95,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,427489081568,0,2991123082886,[(13, 1733984120),(11, 1733984120),(7, 1733984120)],[15,31,47,63,95,127]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,428356073628,0,1950463915039,[(2, 5950870547021)],[18,19,23,27,31,55,63,82,83,87,91,95,119,127]⟩] (HAppend.hAppend [⟨11,427922577598,0,2375352020427,[(18, 1300488090),(3, 5951304043051)],[19,23,27,31,55,63,83,87,91,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,427489081568,0,2564934489408,[(19, 1733984120),(7, 5951737539081)],[23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,427489081568,0,2799806629785,[(19, 2964481101826),(11, 1733984120)],[27,31,63,91,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,427055585538,0,2988955602736,[(27, 2167480150),(23, 2167480150),(15, 2167480150)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,427489081568,0,2991123082886,[(7, 1733984120)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨16,427055585538,0,2988955602736,[(39, 2167480150),(15, 2167480150)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,427055585538,0,2562767009258,[(39, 5952171035111),(23, 2167480150)],[55,63,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,426622089508,0,2986354626556,[(55, 2600976180),(47, 2600976180),(31, 2600976180)],[63,127]⟩] (List.replicate 18 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,1733984120,0,9536912660,[(18, 1940927002379)],[82,83,87,91,95,119,127]⟩] (HAppend.hAppend [⟨20,1300488090,0,7802928540,[(82, 1733984120),(19, 2367549091887)],[83,87,91,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,866992060,0,5635448390,[(83, 2167480150),(23, 2794171181395)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,866992060,0,5635448390,[(83, 2964914597856),(27, 2794171181395)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,433496030,0,3034472210,[(91, 2600976180),(87, 2600976180),(31, 3220793270903)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨24,433496030,0,3034472210,[(87, 2600976180),(55, 2559732537048)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 3034472210),(95, 3034472210),(63, 2986354626556)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,82,83,87,91,95,119]⟩
def initial : Sparse.Cells := [(25, 99, 90239148611681),(24, 19, 33320647064343),(23, 40, 59301913877606),(22, 10, 29391791622527),(21, 10, 17614331110350),(20, 4, 5758496743106),(19, 1, 1118248756548),(18, 40, -122016631252898),(17, 9, -7357286641239),(16, 11, -62591289861928),(15, 3, -20308941985746),(14, 20, -52172093796931),(13, 6, -4991390600373),(12, 6, -4917862641726),(11, 3, -2464133273223),(10, 1, -822678245831),(9, 8, -42306190157832),(8, 2, -10580015507698),(7, 3, -11425902584988),(6, 1, -3809934683086),(5, 3, -20314143938106),(4, 1, -6772681800792),(3, 2, -13545363601584),(2, 1, -6773548792852),(1, 1, -6773548792852),(0, 1, -6773982288882)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,58,[]⟩,⟨3,33,[]⟩]
def batchB002 : List Choice := [⟨5,54,[23,36,40,45,52]⟩,⟨7,16,[]⟩,⟨9,23,[20]⟩]
def batchB005 : List Choice := [⟨11,13,[10]⟩,⟨13,18,[13,14]⟩,⟨15,10,[7]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,4,[1]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨82,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R02140

namespace NOTTKernel.R02140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02140

namespace NOTTKernel.R02140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02140

namespace NOTTKernel.R02140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02140

namespace NOTTKernel.R02140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02140

namespace NOTTKernel.R02140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02140

namespace NOTTKernel.R02140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02140

namespace NOTTKernel.R02140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB005))
end NOTTKernel.R02140

namespace NOTTKernel.R02140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,18],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02140
