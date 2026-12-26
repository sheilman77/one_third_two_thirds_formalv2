import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,5,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003283233041,[],[[298881451570500000,0,3,4],[592464971590900000,0,4,5],[63012764105000000,0,6,7],[4568185314670000000,1,7],[4104041300000000,1,0],[4104041300000000,1,1],[4104041300000000,1,2],[4104041300000000,1,3],[4104041300000000,1,4],[4104041300000000,1,5],[4104041300000000,1,6]]⟩
def wire : List Int := (([8,7,-7475916435400,29,0,0,0,459691360377,0,0,1,1,0,459280956247,0,1,0,410404130,2,1,0,459280956247,0,1,0,410404130,3,2,1,458870552117,0,2,2,820808260,1,820808260,5,2,1,458870552117,0,1,1,820808260,7,3,1,458460147987] ++ ([0,2,5,1231212390,3,1231212390,11,3,1,458460147987,0,1,3,1231212390,15,4,1,458049743857,0,2,11,1641616520,7,1641616520,21,3,1,458460147987,0,1,5,2990045728095,23,4,1,458049743857,0,2,21,1641616520,7,2990456132225,31,5,1,457639339727,0,2] ++ [23,2052020650,15,2052020650,39,4,1,458049743857,0,1,7,5926291332429,47,5,1,457639339727,0,2,39,2052020650,15,5926701736559,55,5,1,457639339727,0,2,39,2990866536355,23,2052020650,63,6,1,457228935597,0,3,55,2462424780,47,2462424780,31,2462424780,69,3,1,458460147987])) ++ (([0,1,5,1231212390,71,4,1,458049743857,0,2,69,1641616520,7,1641616520,79,5,1,457639339727,0,2,71,2052020650,15,2052020650,85,4,1,458049743857,0,2,69,2990456132225,21,1641616520,87,5,1,457639339727,0,3,85,2052020650,71,2990866536355,23,2052020650,95,6] ++ [1,457228935597,0,3,87,2462424780,79,2462424780,31,2462424780,103,5,1,457639339727,0,2,71,5926701736559,39,2052020650,111,6,1,457228935597,0,3,103,2462424780,79,5927112140689,47,2462424780,119,6,1,457228935597,0,3,103,2991276940485,87,2462424780,55,2462424780,127,7,1,456818531467]) ++ ([0,4,119,2872828910,111,2872828910,95,2872828910,63,2872828910,183,6,1,820808260,0,1,55,3371038829852,191,7,1,410404130,0,2,183,2872828910,63,3827857361319,247,7,1,410404130,0,2,183,2872828910,119,3197729720269,255,8,1,0,0,3,247,3283233040,191,3283233040] ++ [127,3654548251736])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,183,191,247,255],29,255,-7475916435400,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,459691360377,0,3666039567376,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend [⟨1,459280956247,0,3665629163246,[(0, 410404130)],[1,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,183,191,247,255]⟩] [⟨2,459280956247,0,3665629163246,[(0, 410404130)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩])) (HAppend.hAppend [⟨3,458870552117,0,3664808354986,[(2, 820808260),(1, 820808260)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,458870552117,0,3664808354986,[(1, 820808260)],[5,7,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,458460147987,0,3663577142596,[(5, 1231212390),(3, 1231212390)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,458460147987,0,3663577142596,[(3, 1231212390)],[11,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,458049743857,0,3661935526076,[(11, 1641616520),(7, 1641616520)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,458460147987,0,3207169015259,[(5, 2990045728095)],[21,23,31,55,63,85,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,458049743857,0,3205527398739,[(21, 1641616520),(7, 2990456132225)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,457639339727,0,3659883505426,[(23, 2052020650),(15, 2052020650)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,458049743857,0,3661935526076,[(7, 5926291332429)],[39,47,55,63,103,111,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,457639339727,0,3659883505426,[(39, 2052020650),(15, 5926701736559)],[47,63,111,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,457639339727,0,3203475378089,[(39, 2990866536355),(23, 2052020650)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,457228935597,0,3657421080646,[(55, 2462424780),(47, 2462424780),(31, 2462424780)],[63,127,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,458460147987,0,3663577142596,[(5, 1231212390)],[69,71,79,85,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,458049743857,0,3661935526076,[(69, 1641616520),(7, 1641616520)],[71,79,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,457639339727,0,3659883505426,[(71, 2052020650),(15, 2052020650)],[79,95,111,127,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,458049743857,0,3205527398739,[(69, 2990456132225),(21, 1641616520)],[85,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,457639339727,0,3203475378089,[(85, 2052020650),(71, 2990866536355),(23, 2052020650)],[87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,457228935597,0,3657421080646,[(87, 2462424780),(79, 2462424780),(31, 2462424780)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,457639339727,0,3659883505426,[(71, 5926701736559),(39, 2052020650)],[103,111,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,457228935597,0,3657421080646,[(103, 2462424780),(79, 5927112140689),(47, 2462424780)],[111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,457228935597,0,3201012953309,[(103, 2991276940485),(87, 2462424780),(55, 2462424780)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,456818531467,0,3654548251736,[(119, 2872828910),(111, 2872828910),(95, 2872828910),(63, 2872828910)],[127,255]⟩] (List.replicate 55 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,820808260,0,6156061950,[(55, 3371038829852)],[183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,410404130,0,3283233040,[(183, 2872828910),(63, 3827857361319)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨27,410404130,0,3283233040,[(183, 2872828910),(119, 3197729720269)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(247, 3283233040),(191, 3283233040),(127, 3654548251736)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,183,191,247]⟩
def initial : Sparse.Cells := [(28, 162, 91536382146938),(27, 31, 38533117809232),(26, 31, 20726242206176),(25, 7, 10004599952476),(24, 100, -333381363490550),(23, 24, -48237105232070),(22, 24, -37023557586264),(21, 7, -10815774602787),(20, 28, -167240939342890),(19, 10, -44809458577450),(18, 2, -8965995756790),(17, 9, -67227843361050),(16, 4, -29887249576400),(15, 1, -7473454010620),(14, 24, -81167044220326),(13, 7, -13592671856488),(12, 8, -12360885260328),(11, 3, -4641488034573),(10, 9, -55272585298230),(9, 4, -17931991513580),(8, 1, -4484639494915),(7, 5, -37359061970500),(6, 2, -14946908021240),(5, 3, -22420362031860),(4, 1, -7474685223010),(3, 2, -14949370446020),(2, 1, -7475506031270),(1, 1, -7475506031270),(0, 1, -7475916435400)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,85,[]⟩]
def batchB001 : List Choice := [⟨5,63,[]⟩,⟨7,26,[]⟩]
def batchB003 : List Choice := [⟨11,29,[]⟩,⟨15,14,[]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,18,[]⟩,⟨71,10,[]⟩]
def batchB014 : List Choice := [⟨79,4,[]⟩,⟨85,3,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB014))⟩
end NOTTKernel.R08446

namespace NOTTKernel.R08446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08446

namespace NOTTKernel.R08446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08446

namespace NOTTKernel.R08446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08446

namespace NOTTKernel.R08446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08446

namespace NOTTKernel.R08446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08446

namespace NOTTKernel.R08446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08446

namespace NOTTKernel.R08446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08446

namespace NOTTKernel.R08446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB014))
end NOTTKernel.R08446

namespace NOTTKernel.R08446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,5,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08446
