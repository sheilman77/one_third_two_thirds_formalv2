import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,21,119],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021693599368,[],[[500000000000000000,4,3,4],[50027116999210000000,1,7],[27116999210000000,1,0],[27116999210000000,1,1],[27116999210000000,1,2],[27116999210000000,1,3],[27116999210000000,1,4],[27116999210000000,1,5],[27116999210000000,1,6]]⟩
def wire : List Int := (([8,7,-44982624502319,25,0,0,0,5021693599368,0,0,1,1,0,5018981899447,0,1,0,2711699921,2,1,0,5018981899447,0,1,0,2711699921,3,2,1,5380270199526,0,2,2,-722576600158,1,-722576600158,5,2,1,5380270199526,0,1,1,-722576600158,7,3,1,5741558499605] ++ ([0,2,5,-1083864900237,3,-1083864900237,11,3,1,13558499605,0,1,3,16100135099763,15,4,1,374846799684,0,2,11,-1445153200316,7,21466846799684,21,3,1,10013558499605,0,1,5,-13899864900237,23,4,1,10374846799684,0,2,21,-1445153200316,7,-18533153200316,31,5,1,5008135099763,0,2] ++ [23,26833558499605,15,-23166441500395,37,3,1,5377558499605,0,1,5,8135099763,39,4,1,5738846799684,0,2,37,-1445153200316,7,10846799684,47,5,1,372135099763,0,2,39,26833558499605,15,13558499605,53,4,1,10010846799684,0,2,37,-18533153200316,21,10846799684,55,5,1,10372135099763,0,3])) ++ ([53,-1806441500395,39,-23166441500395,23,13558499605,63,6,1,5005423399842,0,3,55,32200270199526,47,-27799729800474,31,16270199526,85,4,1,10010846799684,0,1,21,10846799684,87,5,1,10372135099763,0,2,85,-1806441500395,23,13558499605,95,6,1,5005423399842,0,2,87,32200270199526,31,16270199526,117,5] ++ ([1,10008135099763,0,2,85,13558499605,53,13558499605,119,6,1,10369423399842,0,3,117,-2167729800474,87,16270199526,55,16270199526,127,7,1,5002711699921,0,3,119,37566981899447,95,18981899447,63,18981899447,247,7,1,5366711699921,0,1,119,35018981899447,255,8,1,0,0,2,247,42933693599368] ++ [127,40021693599368])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,247,255],25,255,-44982624502319,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5021693599368,0,26189621197156,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,247,255]⟩] [⟨1,5018981899447,0,26186909497235,[(0, 2711699921)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,247,255]⟩]) (HAppend.hAppend [⟨2,5018981899447,0,26186909497235,[(0, 2711699921)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend [⟨3,5380270199526,0,26909486097393,[(2, -722576600158),(1, -722576600158)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5380270199526,0,32637486097393,[(1, -722576600158)],[5,7,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5741558499605,0,33721350997630,[(5, -1083864900237),(3, -1083864900237)],[7,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,13558499605,0,10809350997630,[(3, 16100135099763)],[11,15,31,47,63,95,127,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,374846799684,0,12254504197946,[(11, -1445153200316),(7, 21466846799684)],[15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,10013558499605,0,65445350997630,[(5, -13899864900237)],[21,23,31,53,55,63,85,87,95,117,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,10374846799684,0,66890504197946,[(21, -1445153200316),(7, -18533153200316)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,5008135099763,0,40056945698341,[(23, 26833558499605),(15, -23166441500395)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,5377558499605,0,37629350997630,[(5, 8135099763)],[37,39,47,53,55,63,117,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,5738846799684,0,39074504197946,[(37, -1445153200316),(7, 10846799684)],[39,47,55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,372135099763,0,12240945698341,[(39, 26833558499605),(15, 13558499605)],[47,63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,10010846799684,0,70434504197946,[(37, -18533153200316),(21, 10846799684)],[53,55,63,117,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,10372135099763,0,72240945698341,[(53, -1806441500395),(39, -23166441500395),(23, 13558499605)],[55,63,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5005423399842,0,40040675498815,[(55, 32200270199526),(47, -27799729800474),(31, 16270199526)],[63,127,255]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend [⟨17,10010846799684,0,70434504197946,[(21, 10846799684)],[85,87,95,117,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,10372135099763,0,72240945698341,[(85, -1806441500395),(23, 13558499605)],[87,95,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,5005423399842,0,40040675498815,[(87, 32200270199526),(31, 16270199526)],[95,127,255]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend [⟨20,10008135099763,0,75420945698341,[(85, 13558499605),(53, 13558499605)],[117,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,10369423399842,0,77588675498815,[(117, -2167729800474),(87, 16270199526),(55, 16270199526)],[119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,5002711699921,0,40021693599368,[(119, 37566981899447),(95, 18981899447),(63, 18981899447)],[127,255]⟩] (List.replicate 119 (default : Site)))) (HAppend.hAppend [⟨23,5366711699921,0,42933693599368,[(119, 35018981899447)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,0,0,0,[(247, 42933693599368),(127, 40021693599368)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,247]⟩
def initial : Sparse.Cells := [(24, 78, 361465742197286),(23, 18, -542152544281558),(22, 60, -2270489814271860),(21, 18, -1172494218471604),(20, 3, -183369847010512),(19, 14, -560759503255692),(18, 5, -318349745017520),(17, 1, -59591507503109),(16, 28, -1214239006511384),(15, 10, -664515490035040),(14, 2, -123819015006218),(13, 9, -218117541031536),(12, 4, -187466030012436),(11, 1, -45694354302793),(10, 9, -403557541031536),(9, 4, -257006030012436),(8, 1, -59602354302793),(7, 5, -138053537515545),(6, 2, -59204708605586),(5, 3, -140359062908379),(4, 1, -45702489402556),(3, 2, -91404978805112),(2, 1, -44979912802398),(1, 1, -44979912802398),(0, 1, -44982624502319)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,38,[]⟩,⟨5,18,[]⟩,⟨7,10,[]⟩,⟨11,20,[]⟩]
def batchB004 : List Choice := [⟨15,6,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,3,[]⟩,⟨39,2,[]⟩,⟨47,2,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R08331

namespace NOTTKernel.R08331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08331

namespace NOTTKernel.R08331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08331

namespace NOTTKernel.R08331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08331

namespace NOTTKernel.R08331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08331

namespace NOTTKernel.R08331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08331

namespace NOTTKernel.R08331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R08331

namespace NOTTKernel.R08331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,21,119],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08331
