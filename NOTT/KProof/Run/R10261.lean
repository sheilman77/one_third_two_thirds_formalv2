import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,15,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070080771987,[],[[19375715582560000,7,6,7],[432601279200000000000,5,7,8],[3062428441744000,28,4,7,3],[22836993604000000000,32,8,200,1849,9245,3],[77867524430000000,1,0],[77867524430000000,1,1],[77867524430000000,1,2],[77867524430000000,1,3],[77867524430000000,1,4],[77867524430000000,1,5],[77867524430000000,1,6],[77867524430000000,1,7],[77867524430000000,1,8]]⟩
def wire : List Int := (([9,7,-35119118064406,27,0,0,0,4637479492786,0,0,1,1,0,4629692740343,0,1,0,7786752443,2,1,0,4629692740343,0,1,0,7786752443,3,2,1,4621905987900,0,2,2,15573504886,1,15573504886,5,2,1,4621905987900,0,1,1,15573504886,7,3,1,4614119235457] ++ ([0,2,5,23360257329,3,23360257329,15,4,1,5520517173019,0,1,7,-3625591750248,23,4,1,1543904041270,0,1,7,12280860776748,31,5,1,2450301978832,0,2,23,-4531989687810,15,15351075970935,47,5,1,5512730420576,0,1,15,38933762215,63,6,1,2442515226389,0,2,47,18421291165122] ++ [31,46720514658,79,5,1,3093575451516,0,1,15,12134708607515,95,6,1,23360257329,0,2,79,18421291165122,31,14561650329018,111,6,1,3085788699073,0,2,79,46720514658,47,14561650329018,127,7,1,15573504886,0,3,111,21491506359309,95,54507267101,63,16988592050521,143,5,1,9647527862176,0,1])) ++ ([15,-20635053445785,159,6,1,6577312667989,0,2,143,18421291165122,31,-24762064134942,175,6,1,9639741109733,0,2,143,46720514658,47,-24762064134942,191,7,1,6569525915546,0,3,175,21491506359309,159,54507267101,63,-28889074824099,207,6,1,7220586140673,0,2,143,14561650329018,79,-24762064134942,223,7,1,4150370946486] ++ ([0,3,207,21491506359309,159,16988592050521,95,-28889074824099,239,7,1,7212799388230,0,3,207,54507267101,175,16988592050521,111,-28889074824099,255,8,1,4142584194043,0,4,239,24561721553496,223,62294019544,191,19415533772024,127,-33016085513256,431,7,1,5497156915690,0,1,175,28998089358301,447,8,1,2426941721503,0,2] ++ [431,24561721553496,191,33140673552344,495,8,1,3070215194187,0,2,431,19415533772024,239,33140673552344,511,9,1,0,0,3,495,27631936747683,447,21842475493527,255,37283257746387])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511],27,511,-35119118064406,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4637479492786,0,26678921432846,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩] (HAppend.hAppend [⟨1,4629692740343,0,26671134680403,[(0, 7786752443)],[1,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩] [⟨2,4629692740343,0,26671134680403,[(0, 7786752443)],[2,3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩])) (HAppend.hAppend [⟨3,4621905987900,0,26655561175517,[(2, 15573504886),(1, 15573504886)],[3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4621905987900,0,26655561175517,[(1, 15573504886)],[5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4614119235457,0,26632200918188,[(5, 23360257329),(3, 23360257329)],[7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,5520517173019,0,34234405800185,[(7, -3625591750248)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1543904041270,0,14351340141440,[(7, 12280860776748)],[23,31,63,95,127,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,2450301978832,0,18883329829250,[(23, -4531989687810),(15, 15351075970935)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,5512730420576,0,39677055448774,[(15, 38933762215)],[47,63,111,127,175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,2442515226389,0,21255764283652,[(47, 18421291165122),(31, 46720514658)],[63,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,3093575451516,0,22742970665354,[(15, 12134708607515)],[79,95,111,127,207,223,239,255,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,23360257329,0,4321679500232,[(79, 18421291165122),(31, 14561650329018)],[95,127,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,3085788699073,0,25758678592440,[(79, 46720514658),(47, 14561650329018)],[111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,15573504886,0,4267172233131,[(111, 21491506359309),(95, 54507267101),(63, 16988592050521)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,9647527862176,0,72755434981574,[(15, -20635053445785)],[143,159,175,191,207,223,239,255,431,447,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,6577312667989,0,54334143816452,[(143, 18421291165122),(31, -24762064134942)],[159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,9639741109733,0,75402286405324,[(143, 46720514658),(47, -24762064134942)],[175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,6569525915546,0,54983149045871,[(175, 21491506359309),(159, 54507267101),(63, -28889074824099)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,7220586140673,0,58837058125240,[(143, 14561650329018),(79, -24762064134942)],[207,223,239,255,495,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4150370946486,0,37345551765931,[(207, 21491506359309),(159, 16988592050521),(95, -28889074824099)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,7212799388230,0,60772610300027,[(207, 54507267101),(175, 16988592050521),(111, -28889074824099)],[239,255,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,4142584194043,0,37283257746387,[(239, 24561721553496),(223, 62294019544),(191, 19415533772024),(127, -33016085513256)],[255,511]⟩] (List.replicate 175 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,5497156915690,0,46404197047023,[(175, 28998089358301)],[431,447,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,2426941721503,0,21842475493527,[(431, 24561721553496),(191, 33140673552344)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,3070215194187,0,27631936747683,[(431, 19415533772024),(239, 33140673552344)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(495, 27631936747683),(447, 21842475493527),(255, 37283257746387)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495]⟩
def initial : Sparse.Cells := [(26, 144, 1081226624570760),(25, 24, -360438749630112),(24, 30, -385834938874050),(23, 6, -194133789561732),(22, 90, -2846433630850110),(21, 18, -879330286642716),(20, 24, -778831863437730),(19, 6, -288290211732558),(18, 24, -1134447643889550),(17, 6, -368122325711538),(16, 9, -423318958921242),(15, 3, -177999128237343),(14, 24, -171016639522530),(13, 6, -151841896159758),(12, 9, -89067385977582),(11, 3, -79689842077443),(10, 9, -212444289399642),(9, 3, -115977166613343),(8, 6, -152011319369613),(7, 3, -68374610319000),(6, 3, -116093967899988),(5, 3, -105217192649244),(4, 1, -35095757807077),(3, 2, -70191515614154),(2, 1, -35111331311963),(1, 1, -35111331311963),(0, 1, -35119118064406)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,18,[]⟩,⟨5,18,[]⟩,⟨7,21,[]⟩,⟨15,10,[]⟩,⟨23,20,[]⟩]
def batchB005 : List Choice := [⟨31,12,[]⟩,⟨47,4,[]⟩,⟨63,2,[]⟩,⟨79,6,[]⟩,⟨95,4,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R10261

namespace NOTTKernel.R10261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10261

namespace NOTTKernel.R10261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10261

namespace NOTTKernel.R10261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10261

namespace NOTTKernel.R10261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10261

namespace NOTTKernel.R10261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10261

namespace NOTTKernel.R10261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R10261

namespace NOTTKernel.R10261
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,15,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10261
