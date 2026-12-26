import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,5,85],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036393673735,[],[[213724177248000000,4,4,5],[408136944070600000,4,5,6],[22390009074090000000,1,7],[1546937088621000000000,5,6,7],[45492092170000000,1,0],[45492092170000000,1,1],[45492092170000000,1,2],[45492092170000000,1,3],[45492092170000000,1,4],[45492092170000000,1,5],[45492092170000000,1,6]]⟩
def wire : List Int := (([8,7,-18709316932399,26,0,0,0,2270845371925,0,0,1,1,0,2266296162708,0,1,0,4549209217,2,1,0,2266296162708,0,1,0,4549209217,3,2,1,2261746953491,0,2,2,9098418434,1,9098418434,5,2,1,4261398938433,0,1,1,-3990205551450,7,3,1,4256849729216] ++ ([0,2,5,13647627651,3,-5985308327175,11,3,1,2709912640594,0,1,3,-1344497061309,15,4,1,4705015416319,0,2,11,-7980411102900,7,-1792662748412,21,3,1,1964016755700,0,1,5,6892146548199,23,4,1,1959467546483,0,2,21,18196836868,7,9189528730932,31,5,1,2407633233586,0,2] ++ [23,-2240828435515,15,11486910913665,43,4,1,308520866832,0,1,11,9605567095048,47,5,1,2303623642557,0,2,43,-9975513878625,15,12006958868810,63,6,1,6241459824,0,2,47,13784293096398,31,14408350642572,69,3,1,4947221297397,0,1,5,-2057467076892,71,4,1,4942672088180,0,2,69,18196836868])) ++ ([7,-2743289435856,79,5,1,5390837775283,0,2,71,-2240828435515,15,-3429111794820,85,4,1,2649839114664,0,2,69,9189528730932,21,-2743289435856,87,5,1,2645289905447,0,3,85,22746046085,71,11486910913665,23,-3429111794820,95,6,1,3093455592550,0,3,87,-2688994122618,79,13784293096398,31,-4114934153784,111,6] ++ ([1,2989446001521,0,2,79,14408350642572,47,-4114934153784,127,7,1,692063818788,0,3,111,16081675279131,95,16809742416334,63,-4800756512748,213,5,1,1957775295876,0,1,85,3460319093940,215,6,1,1953226086659,0,2,213,27295255302,87,4152382912728,223,7,1,2401391773762,0,2,215,-3137159809721,95,4844446731516] ++ [255,8,1,0,0,2,223,19211134190096,127,5536510550304])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,213,215,223,255],26,255,-18709316932399,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2270845371925,0,12819250916719,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,213,215,223,255]⟩] (HAppend.hAppend [⟨1,2266296162708,0,12814701707502,[(0, 4549209217)],[1,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,213,215,223,255]⟩] [⟨2,2266296162708,0,12814701707502,[(0, 4549209217)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,215,223,255]⟩])) (HAppend.hAppend [⟨3,2261746953491,0,12805603289068,[(2, 9098418434),(1, 9098418434)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4261398938433,0,19813619629680,[(1, -3990205551450)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,213,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4256849729216,0,22092804975545,[(5, 13647627651),(3, -5985308327175)],[7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,2709912640594,0,14150100350377,[(3, -1344497061309)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4705015416319,0,26527006002764,[(11, -7980411102900),(7, -1792662748412)],[15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1964016755700,0,12921473081481,[(5, 6892146548199)],[21,23,31,63,85,87,95,127,213,215,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1959467546483,0,12903276244613,[(21, 18196836868),(7, 9189528730932)],[23,31,63,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2407633233586,0,15144104680128,[(23, -2240828435515),(15, 11486910913665)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,308520866832,0,4544533255329,[(11, 9605567095048)],[43,47,63,111,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,2303623642557,0,14520047133954,[(43, -9975513878625),(15, 12006958868810)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6241459824,0,735754037556,[(47, 13784293096398),(31, 14408350642572)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,4947221297397,0,28751117460549,[(5, -2057467076892)],[69,71,79,85,87,95,111,127,213,215,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,4942672088180,0,31144169757685,[(69, 18196836868),(7, -2743289435856)],[71,79,87,95,111,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5390837775283,0,36026536472007,[(71, -2240828435515),(15, -3429111794820)],[79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,2649839114664,0,19561588729617,[(69, 9189528730932),(21, -2743289435856)],[85,87,95,127,213,215,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,2645289905447,0,19657258844020,[(85, 22746046085),(71, 11486910913665),(23, -3429111794820)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3093455592550,0,22346252966638,[(87, -2688994122618),(79, 13784293096398),(31, -4114934153784)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,2989446001521,0,21618185829435,[(79, 14408350642572),(47, -4114934153784)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,692063818788,0,5536510550304,[(111, 16081675279131),(95, 16809742416334),(63, -4800756512748)],[127,255]⟩] (HAppend.hAppend (List.replicate 85 (default : Site)) [⟨22,1957775295876,0,16101269635677,[(85, 3460319093940)],[213,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,1953226086659,0,16073974380375,[(213, 27295255302),(87, 4152382912728)],[215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,2401391773762,0,19211134190096,[(215, -3137159809721),(95, 4844446731516)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 19211134190096),(127, 5536510550304)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,213,215,223]⟩
def initial : Sparse.Cells := [(25, 100, 352216038007713),(24, 40, -571504400464427),(23, 12, -152709026513095),(22, 2, -27188389595001),(21, 60, -176915562149940),(20, 16, -277955928885723),(19, 28, -516793964717128),(18, 10, -167099056555978),(17, 2, -34109027782881),(16, 9, -264578689543188),(15, 4, -105007392733051),(14, 1, -24752440351524),(13, 16, -33333156466569),(12, 7, -114247856049195),(11, 2, -20869198542018),(10, 9, -145250507875308),(9, 4, -60259324607596),(8, 1, -15802826726433),(7, 5, -133462424093977),(6, 2, -40080332732114),(5, 3, -72043280910827),(4, 1, -22694973274632),(3, 2, -37391338609496),(2, 1, -18704767723182),(1, 1, -18704767723182),(0, 1, -18709316932399)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08566

namespace NOTTKernel.R08566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08566

namespace NOTTKernel.R08566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08566

namespace NOTTKernel.R08566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08566

namespace NOTTKernel.R08566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08566

namespace NOTTKernel.R08566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08566

namespace NOTTKernel.R08566
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,5,85],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08566
