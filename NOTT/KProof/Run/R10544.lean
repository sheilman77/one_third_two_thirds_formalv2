import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033516823560,[],[[50000000000000000,7,4,5],[26935536013830000000,1,7],[2310636001562000000000,5,5,7],[41896029450000000,1,0],[41896029450000000,1,1],[41896029450000000,1,2],[41896029450000000,1,3],[41896029450000000,1,4],[41896029450000000,1,5],[41896029450000000,1,6]]⟩
def wire : List Int := (([8,7,-22661605621475,17,0,0,0,2722880821998,0,0,1,1,0,2718691219053,0,1,0,4189602945,2,1,0,2718691219053,0,1,0,4189602945,3,2,1,2714501616108,0,2,2,8379205890,1,8379205890,5,2,1,2714501616108,0,1,1,8379205890,7,3,1,6263698014725] ++ [0,2,5,-10647589195851,3,-10647589195851,15,4,1,6259508411780,0,1,7,16758411780,31,5,1,12568808835,0,1,15,31234698014725,39,4,1,6638236408656,0,1,7,-1498153575724,47,5,1,6634046805711,0,2,39,20948014725,15,-1872691969655,63,6,1,387107202766,0,2,47,37481637617670]) ++ ([31,-2247230363586,95,6,1,8379205890,0,1,31,25137617670,127,7,1,382917599821,0,2,95,-2621768757517,63,29327220615,167,5,1,6255318808835,0,1,39,1914587999105,175,6,1,6251129205890,0,2,167,25137617670,47,2297505598926,191,7,1,4189602945,0,2,175,43728577220615,63,2680423198747] ++ [255,8,1,0,0,2,191,33516823560,127,3063340798568]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,167,175,191,255],17,255,-22661605621475,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2722880821998,0,21083145698210,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,167,175,191,255]⟩] (HAppend.hAppend [⟨1,2718691219053,0,21078956095265,[(0, 4189602945)],[1,3,5,7,15,31,39,47,63,95,127,167,175,191,255]⟩] [⟨2,2718691219053,0,21078956095265,[(0, 4189602945)],[2,3,7,15,31,39,47,63,95,127,167,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2714501616108,0,21070576889375,[(2, 8379205890),(1, 8379205890)],[3,7,15,31,39,47,63,95,127,167,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2714501616108,0,21070576889375,[(1, 8379205890)],[5,7,15,31,39,47,63,95,127,167,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6263698014725,0,31718166085226,[(5, -10647589195851),(3, -10647589195851)],[7,15,31,39,47,63,95,127,167,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,6259508411780,0,31701407673446,[(7, 16758411780)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,12568808835,0,466709658721,[(15, 31234698014725)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,6638236408656,0,40216525654702,[(7, -1498153575724)],[39,47,63,127,167,175,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6634046805711,0,40195577639977,[(39, 20948014725),(15, -1872691969655)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,387107202766,0,2713940022307,[(47, 37481637617670),(31, -2247230363586)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,8379205890,0,441572041051,[(31, 25137617670)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,382917599821,0,3063340798568,[(95, -2621768757517),(63, 29327220615)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨13,6255318808835,0,43787231661845,[(39, 1914587999105)],[167,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6251129205890,0,43762094044175,[(167, 25137617670),(47, 2297505598926)],[175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,4189602945,0,33516823560,[(175, 43728577220615),(63, 2680423198747)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(191, 33516823560),(127, 3063340798568)],[255]⟩])))))).toArray,[3,5,7,15,31,39,47,63,95,127,167,175,191]⟩
def initial : Sparse.Cells := [(16, 30, 151290542208330),(15, 18, 125355154519662),(14, 9, -294559301716332),(13, 3, -98640574755330),(12, 12, -11428004718228),(11, 3, -6060095892948),(10, 9, 2233452461736),(9, 6, -209779173407568),(8, 3, -104384338752645),(7, 3, -6135508745958),(6, 3, -99839602790133),(5, 3, -99889878025473),(4, 1, -22649036812640),(3, 2, -45298073625280),(2, 1, -22657416018530),(1, 1, -22657416018530),(0, 1, -22661605621475)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,5,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10544

namespace NOTTKernel.R10544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10544

namespace NOTTKernel.R10544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10544

namespace NOTTKernel.R10544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10544

namespace NOTTKernel.R10544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10544

namespace NOTTKernel.R10544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10544

namespace NOTTKernel.R10544
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10544
