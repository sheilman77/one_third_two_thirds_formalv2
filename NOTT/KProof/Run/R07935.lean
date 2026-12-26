import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07935
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,159],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10067245693255,[],[[50000000000000000,7,6,7],[2181280795033000000000,5,7,8],[140935960248350000000,26,8,20,177],[74717436950000000,1,0],[74717436950000000,1,1],[74717436950000000,1,2],[74717436950000000,1,3],[74717436950000000,1,4],[74717436950000000,1,5],[74717436950000000,1,6],[74717436950000000,1,7],[74717436950000000,1,8]]⟩
def wire : List Int := (([9,1,-23707597583127,20,0,0,0,2885964898222,0,0,1,1,1,2878493154527,0,1,0,7471743695,2,1,1,2878493154527,0,1,0,7471743695,3,2,1,2871021410832,0,2,2,14943487390,1,14943487390,5,2,1,2871021410832,0,1,1,14943487390,7,3,1,2863549667137] ++ [0,2,5,22415231085,3,22415231085,15,4,1,2856077923442,0,1,7,29886974780,31,5,1,6272636974780,0,1,15,-17082795256690,47,5,1,2848606179747,0,1,15,37358718475,63,6,1,6265165231085,0,2,47,-20499354308028,31,44830462170,95,6,1,22415231085,0,1,31,37501330462170]) ++ ([127,7,1,14943487390,0,2,95,52302205865,63,43751552205865,159,6,1,6902603641019,0,1,31,-3779799997434,191,7,1,6895131897324,0,2,159,52302205865,63,-4409766663673,223,7,1,652381897324,0,2,159,43751552205865,95,-4409766663673,255,8,1,644910153629,0,3,223,59773949560,191,50001773949560] ++ [127,-5039733329912,415,7,1,6257693487390,0,1,159,4514371075403,447,8,1,6250221743695,0,2,415,59773949560,191,5159281229032,479,8,1,7471743695,0,2,415,50001773949560,223,5159281229032,511,9,1,0,0,3,479,67245693255,447,56251995693255,255,5804191382661]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,415,447,479,511],20,511,-23707597583127,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2885964898222,0,21310012901044,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] [⟨1,2878493154527,0,21302541157349,[(0, 7471743695)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,2878493154527,0,21302541157349,[(0, 7471743695)],[2,3,7,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] [⟨3,2871021410832,0,21287597669959,[(2, 14943487390),(1, 14943487390)],[3,7,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2871021410832,0,21287597669959,[(1, 14943487390)],[5,7,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2863549667137,0,21265182438874,[(5, 22415231085),(3, 22415231085)],[7,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2856077923442,0,21235295464094,[(7, 29886974780)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,6272636974780,0,38318090720784,[(15, -17082795256690)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2848606179747,0,24016655950586,[(15, 37358718475)],[47,63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,6265165231085,0,44516010258614,[(47, -20499354308028),(31, 44830462170)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,22415231085,0,816760258614,[(31, 37501330462170)],[95,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,14943487390,0,764458052749,[(95, 52302205865),(63, 43751552205865)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,6902603641019,0,48978079128152,[(31, -3779799997434)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,6895131897324,0,55805965332221,[(159, 52302205865),(63, -4409766663673)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,652381897324,0,5226526922287,[(159, 43751552205865),(95, -4409766663673)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,644910153629,0,5804191382661,[(223, 59773949560),(191, 50001773949560),(127, -5039733329912)],[255,511]⟩] (List.replicate 159 (default : Site))) (HAppend.hAppend [⟨16,6257693487390,0,50069019642815,[(159, 4514371075403)],[415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,6250221743695,0,56251995693255,[(415, 59773949560),(191, 5159281229032)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,7471743695,0,67245693255,[(415, 50001773949560),(223, 5159281229032)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(479, 67245693255),(447, 56251995693255),(255, 5804191382661)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(19, 45, 327981249219186),(18, 9, 35913591851760),(17, 12, -487415741659353),(16, 3, -119943312974694),(15, 24, -35446353715440),(14, 6, -25104104396418),(13, 9, -414085281594627),(12, 3, -133486426200903),(11, 9, -1273976998587),(10, 3, -9643034822091),(9, 6, -254297162029281),(8, 3, -70786564283106),(7, 3, -122147026208601),(6, 3, -70898640438531),(5, 3, -70988301362871),(4, 1, -23685182352042),(3, 2, -47370364704084),(2, 1, -23700125839432),(1, 1, -23700125839432),(0, 1, -23707597583127)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,5,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07935

namespace NOTTKernel.R07935
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07935

namespace NOTTKernel.R07935
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07935

namespace NOTTKernel.R07935
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07935

namespace NOTTKernel.R07935
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07935

namespace NOTTKernel.R07935
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07935

namespace NOTTKernel.R07935
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,159],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07935
