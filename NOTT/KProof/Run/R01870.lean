import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,3,31],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003046671816,[],[[400491908850600000,0,2,3],[550968755959100000,0,3,4],[295563160410000000,1,5],[4567075135230000000,1,6],[4352388310000000,1,0],[4352388310000000,1,1],[4352388310000000,1,2],[4352388310000000,1,3],[4352388310000000,1,4]]⟩
def wire : List Int := (([7,2,-7220121754103,25,0,0,0,488440023719,0,0,1,1,0,488004784888,0,1,0,435238831,2,1,1,488004784888,0,1,0,435238831,3,2,1,487569546057,0,2,2,870477662,1,870477662,5,2,1,487569546057,0,1,1,870477662,7,3,1,487134307226] ++ ([0,2,5,1305716493,3,1305716493,9,2,1,487569546057,0,1,1,4005789566168,11,3,1,487134307226,0,2,9,1305716493,3,4006224804999,13,3,1,487134307226,0,2,9,1305716493,5,1305716493,15,4,1,486699068395,0,3,13,1740955324,11,1740955324,7,1740955324,18,2] ++ [1,487569546057,0,1,2,5510558037253,19,3,1,487134307226,0,2,18,1305716493,3,5510993276084,23,4,1,486699068395,0,2,19,1740955324,7,5511428514915,27,4,1,486699068395,0,2,19,4006660043830,11,1740955324,31,5,1,486263829564,0,3,27,2176194155,23,2176194155,15,2176194155])) ++ ([35,3,1,458013230016,0,1,3,88668948123,39,4,1,457577991185,0,2,35,1740955324,7,118225264164,43,4,1,457577991185,0,2,35,4006660043830,11,118225264164,47,5,1,457142752354,0,3,43,2176194155,39,2176194155,15,147781580205,51,4,1,457577991185,0,2,35,5511428514915] ++ ([19,118225264164,55,5,1,457142752354,0,3,51,2176194155,39,5511863753746,23,147781580205,59,5,1,457142752354,0,3,51,4007095282661,43,2176194155,27,147781580205,63,6,1,456707513523,0,4,59,2611432986,55,2611432986,47,2611432986,31,177337896246,95,6,1,29556316041,0,1,31,2740245081138] ++ [127,7,1,0,0,2,95,206894212287,63,3196952594661])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,95,127],25,127,-7220121754103,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,488440023719,0,2953667875890,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩] [⟨1,488004784888,0,2953232637059,[(0, 435238831)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩]) (HAppend.hAppend [⟨2,488004784888,0,2953232637059,[(0, 435238831)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩] (HAppend.hAppend [⟨3,487569546057,0,2952362159397,[(2, 870477662),(1, 870477662)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,487569546057,0,2952362159397,[(1, 870477662)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,487134307226,0,2951056442904,[(5, 1305716493),(3, 1305716493)],[7,15,23,31,39,47,55,63,95,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,487569546057,0,2952362159397,[(1, 4005789566168)],[9,11,13,15,27,31,43,47,59,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,487134307226,0,2951056442904,[(9, 1305716493),(3, 4006224804999)],[11,15,27,31,43,47,59,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,487134307226,0,2951056442904,[(9, 1305716493),(5, 1305716493)],[13,15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,486699068395,0,2949315487580,[(13, 1740955324),(11, 1740955324),(7, 1740955324)],[15,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,487569546057,0,2952362159397,[(2, 5510558037253)],[18,19,23,27,31,51,55,59,63,95,127]⟩] [⟨11,487134307226,0,2951056442904,[(18, 1305716493),(3, 5510993276084)],[19,23,27,31,51,55,59,63,95,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,486699068395,0,2949315487580,[(19, 1740955324),(7, 5511428514915)],[23,31,55,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,486699068395,0,2949315487580,[(19, 4006660043830),(11, 1740955324)],[27,31,59,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,486263829564,0,2947139293425,[(27, 2176194155),(23, 2176194155),(15, 2176194155)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,458013230016,0,3203481177126,[(3, 88668948123)],[35,39,43,47,51,55,59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,457577991185,0,3201740221802,[(35, 1740955324),(7, 118225264164)],[39,47,55,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,457577991185,0,3201740221802,[(35, 4006660043830),(11, 118225264164)],[43,47,59,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,457142752354,0,3199564027647,[(43, 2176194155),(39, 2176194155),(15, 147781580205)],[47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,457577991185,0,3201740221802,[(35, 5511428514915),(19, 118225264164)],[51,55,59,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨20,457142752354,0,3199564027647,[(51, 2176194155),(39, 5511863753746),(23, 147781580205)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,457142752354,0,3199564027647,[(51, 4007095282661),(43, 2176194155),(27, 147781580205)],[59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,456707513523,0,3196952594661,[(59, 2611432986),(55, 2611432986),(47, 2611432986),(31, 177337896246)],[63,127]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,29556316041,0,206894212287,[(31, 2740245081138)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(95, 206894212287),(63, 3196952594661)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,95]⟩
def initial : Sparse.Cells := [(24, 90, 54868832166842),(23, 20, 169417111379),(22, 70, -173225150816547),(21, 16, -5339293757524),(20, 16, -25340498696892),(19, 5, -8006229641230),(18, 18, -91587203424970),(17, 5, -15530071996655),(16, 5, -35554667439185),(15, 2, -14260294178974),(14, 20, -54635484511381),(13, 6, -2736038984949),(12, 6, -10236490837212),(11, 3, -5123468284578),(10, 1, -1709128478019),(9, 8, -41706478572320),(8, 2, -10430101553728),(7, 3, -9637773697833),(6, 1, -3213896949104),(5, 3, -21652530963351),(4, 1, -7218816037610),(3, 2, -14437632075220),(2, 1, -7219686515272),(1, 1, -7219686515272),(0, 1, -7220121754103)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,49,[]⟩,⟨3,26,[]⟩]
def batchB002 : List Choice := [⟨5,81,[1,14,19,21,36,37,42,43,44,45,46,48,52,53,54,55,59,60,61,62,64,71,72,73]⟩,⟨7,12,[]⟩]
def batchB004 : List Choice := [⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,12,[1]⟩,⟨15,3,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨35,10,[]⟩,⟨39,4,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R01870

namespace NOTTKernel.R01870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01870

namespace NOTTKernel.R01870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01870

namespace NOTTKernel.R01870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01870

namespace NOTTKernel.R01870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01870

namespace NOTTKernel.R01870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01870

namespace NOTTKernel.R01870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01870

namespace NOTTKernel.R01870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB004))
end NOTTKernel.R01870

namespace NOTTKernel.R01870
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,3,31],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01870
