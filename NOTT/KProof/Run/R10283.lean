import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10283
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035951373297,[],[[4651162790698000,28,5,7,3],[26744186046510000000,32,8,200,1849,9245,3],[39945970330000000,1,0],[39945970330000000,1,1],[39945970330000000,1,2],[39945970330000000,1,3],[39945970330000000,1,4],[39945970330000000,1,5],[39945970330000000,1,6],[39945970330000000,1,7],[39945970330000000,1,8]]⟩
def wire : List Int := (([9,7,-43331674000016,21,0,0,0,5384788582599,0,0,1,1,0,5380793985566,0,1,0,3994597033,2,1,0,5380793985566,0,1,0,3994597033,3,2,1,5376799388533,0,2,2,7989194066,1,7989194066,5,2,1,5376799388533,0,1,1,7989194066,7,3,1,5372804791500] ++ [0,2,5,11983791099,3,11983791099,15,4,1,5368810194467,0,1,7,15978388132,23,4,1,5368810194467,0,1,7,15978388132,31,5,1,5364815597434,0,2,23,19972985165,15,19972985165,47,5,1,713652806736,0,1,15,23275786938655,63,6,1,709658209703,0,2,47,23967582198]) ++ ([31,27930944326386,79,5,1,5364815597434,0,1,15,19972985165,95,6,1,5360821000401,0,2,79,23967582198,31,23967582198,111,6,1,709658209703,0,2,79,27930944326386,47,23967582198,127,7,1,705663612670,0,3,111,27962179231,95,32586101714117,63,27962179231,151,5,1,10015978388132,0,1] ++ ([23,-23235840968325,159,6,1,10011983791099,0,2,151,23967582198,31,-27883009161990,191,7,1,5356826403368,0,2,159,32586101714117,63,-32530177355655,223,7,1,10007989194066,0,2,159,27962179231,95,-32530177355655,255,8,1,5352831806335,0,3,223,37241259101848,191,31956776264,127,-37177345549320,511,9,1,0] ++ [0,1,255,48175486257015])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,511],21,511,-43331674000016,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5384788582599,0,34365803378109,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,511]⟩] [⟨1,5380793985566,0,34361808781076,[(0, 3994597033)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,5380793985566,0,34361808781076,[(0, 3994597033)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,511]⟩] [⟨3,5376799388533,0,34353819587010,[(2, 7989194066),(1, 7989194066)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5376799388533,0,34353819587010,[(1, 7989194066)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5372804791500,0,34341835795911,[(5, 11983791099),(3, 11983791099)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5368810194467,0,34325857407779,[(7, 15978388132)],[15,31,47,63,79,95,111,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,5368810194467,0,38977020198477,[(7, 15978388132)],[23,31,63,95,127,151,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5364815597434,0,38957047213312,[(23, 19972985165),(15, 19972985165)],[31,63,95,127,159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,713652806736,0,11050070469124,[(15, 23275786938655)],[47,63,111,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,709658209703,0,11026102886926,[(47, 23967582198),(31, 27930944326386)],[63,127,191,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5364815597434,0,38957047213312,[(15, 19972985165)],[79,95,111,127,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,5360821000401,0,43584242421812,[(79, 23967582198),(31, 23967582198)],[95,127,223,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,709658209703,0,11026102886926,[(79, 27930944326386),(47, 23967582198)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,705663612670,0,10998140707695,[(111, 27962179231),(95, 32586101714117),(63, 27962179231)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨15,10015978388132,0,80817512329594,[(23, -23235840968325)],[151,159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,10011983791099,0,80793544747396,[(151, 23967582198),(31, -27883009161990)],[159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,5356826403368,0,48207443033279,[(159, 32586101714117),(63, -32530177355655)],[191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,10007989194066,0,85416745358863,[(159, 27962179231),(95, -32530177355655)],[223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,5352831806335,0,48175486257015,[(223, 37241259101848),(191, 31956776264),(127, -37177345549320)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨20,0,0,0,[(255, 48175486257015)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255]⟩
def initial : Sparse.Cells := [(20, 60, 229489623150750),(19, 60, -2661039552270150),(18, 18, -1308189413235228),(17, 18, -777956855095656),(16, 9, -626439389486505),(15, 3, -199582706994033),(14, 24, -353554876561602),(13, 6, -105998352680904),(12, 9, -389230087160907),(11, 3, -129815265133563),(10, 9, -152020784835309),(9, 3, -60047823273093),(8, 6, -259630530267126),(7, 3, -129875184089058),(6, 3, -129875184089058),(5, 3, -129923119253454),(4, 1, -43319690208917),(3, 2, -86639380417834),(2, 1, -43327679402983),(1, 1, -43327679402983),(0, 1, -43331674000016)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,13,[]⟩,⟨5,15,[]⟩,⟨7,14,[]⟩,⟨15,12,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,16,[]⟩,⟨63,4,[]⟩,⟨79,4,[]⟩]
def batchB009 : List Choice := [⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R10283

namespace NOTTKernel.R10283
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10283

namespace NOTTKernel.R10283
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10283

namespace NOTTKernel.R10283
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10283

namespace NOTTKernel.R10283
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10283

namespace NOTTKernel.R10283
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10283

namespace NOTTKernel.R10283
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R10283

namespace NOTTKernel.R10283
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10283
