import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10171
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,31,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019198023288,[],[[36919957243400000,7,3,4],[56174029817900000,3,5,6,5],[1445686405497000000000,5,4,6],[22466194231710000,7,6,7],[205395814881300000,6,7],[23997529110000000,1,0],[23997529110000000,1,1],[23997529110000000,1,2],[23997529110000000,1,3],[23997529110000000,1,4],[23997529110000000,1,5],[23997529110000000,1,6],[23997529110000000,1,7]]⟩
def wire : List Int := (([8,7,-17322023125912,25,0,0,0,2073156172098,0,0,1,1,0,2070756419187,0,1,0,2399752911,2,1,0,2070756419187,0,1,0,2399752911,3,2,1,2068356666276,0,2,2,4799505822,1,4799505822,5,2,1,2068356666276,0,1,1,4799505822,7,3,1,5230946069347] ++ ([0,2,5,-9487768209213,3,-9487768209213,15,4,1,618905054812,0,1,7,18448164058140,23,4,1,6029169229782,0,1,7,-3192892641740,31,5,1,1417128215247,0,2,23,23060205072675,15,-3991115802175,39,4,1,4614564170527,0,1,7,2465527595280,47,5,1,2523155992,0,2,39,23060205072675] ++ [15,3081909494100,55,5,1,5412787330962,0,2,39,-3991115802175,23,3081909494100,63,6,1,800746316427,0,3,55,27672246087210,47,-4789338962610,31,3698291392920,95,6,1,617138485212,0,1,31,4799938380210,127,7,1,756586392,0,2,95,4314673291740,63,5599928110245,135,4,1,5230189482955,0,1])) ++ ([7,3026345568,143,5,1,618148468420,0,2,135,23060205072675,15,3782931960,151,5,1,6028412643390,0,2,135,-3991115802175,23,3782931960,159,6,1,1416371628855,0,3,151,27672246087210,143,-4789338962610,31,4539518352,167,5,1,4613807584135,0,2,135,3081909494100,39,3782931960,175,6,1,1766569600] ++ ([0,3,167,27672246087210,143,3698291392920,47,4539518352,183,6,1,5412030744570,0,3,167,-4789338962610,151,3698291392920,55,4539518352,191,7,1,799989730035,0,4,183,32284287101745,175,-5587562123045,159,4314673291740,63,5296104744,223,7,1,616381898820,0,2,159,5599928110245,95,5296104744,255,8,1,0] ++ [0,3,223,4931055190560,191,6399917840280,127,6052691136])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255],25,255,-17322023125912,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2073156172098,0,12866146440531,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] [⟨1,2070756419187,0,12863746687620,[(0, 2399752911)],[1,3,5,7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩]) (HAppend.hAppend [⟨2,2070756419187,0,12863746687620,[(0, 2399752911)],[2,3,7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨3,2068356666276,0,12858947181798,[(2, 4799505822),(1, 4799505822)],[3,7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2068356666276,0,12858947181798,[(1, 4799505822)],[5,7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5230946069347,0,22346715391011,[(5, -9487768209213),(3, -9487768209213)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,618905054812,0,3898551332871,[(7, 18448164058140)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6029169229782,0,32180869435761,[(7, -3192892641740)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,1417128215247,0,9120664363086,[(23, 23060205072675),(15, -3991115802175)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,4614564170527,0,23876846911446,[(7, 2465527595280)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,2523155992,0,816641838771,[(39, 23060205072675),(15, 3081909494100)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5412787330962,0,33278226888591,[(39, -3991115802175),(23, 3081909494100)],[55,63,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,800746316427,0,5605980801381,[(55, 27672246087210),(47, -4789338962610),(31, 3698291392920)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,617138485212,0,4320725982876,[(31, 4799938380210)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,756586392,0,6052691136,[(95, 4314673291740),(63, 5599928110245)],[127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5230189482955,0,27570852182830,[(7, 3026345568)],[135,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,618148468420,0,4510647110155,[(135, 23060205072675),(15, 3782931960)],[143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,6028412643390,0,38203229388015,[(135, -3991115802175),(23, 3782931960)],[151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,1416371628855,0,10530983300805,[(151, 27672246087210),(143, -4789338962610),(31, 4539518352)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,4613807584135,0,28484601804445,[(135, 3081909494100),(39, 3782931960)],[167,175,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,1766569600,0,812355717235,[(167, 27672246087210),(143, 3698291392920),(47, 4539518352)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5412030744570,0,38684204942025,[(167, -4789338962610),(151, 3698291392920),(55, 4539518352)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,799989730035,0,6399917840280,[(183, 32284287101745),(175, -5587562123045),(159, 4314673291740),(63, 5296104744)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,616381898820,0,4931055190560,[(159, 5599928110245),(95, 5296104744)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 4931055190560),(191, 6399917840280),(127, 6052691136)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(24, 120, 350724665300100),(23, 24, -67347315234294),(22, 72, -175127919132672),(21, 18, -498744278145126),(20, 18, -11820502397826),(19, 6, -144152813357628),(18, 18, -139134957730776),(17, 6, -182347149957513),(16, 6, -36270017233323),(15, 3, -80398697192472),(14, 24, 13915226006202),(13, 6, -29042840116392),(12, 18, -83728679612256),(11, 6, -165725266521957),(10, 6, -19648133797767),(9, 3, -73011193443336),(8, 6, -57842470397652),(7, 3, -89986454154396),(6, 3, -25063284054756),(5, 3, -80407776229176),(4, 1, -17314823867179),(3, 2, -34629647734358),(2, 1, -17319623373001),(1, 1, -17319623373001),(0, 1, -17322023125912)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,24,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨135,0,[]⟩,⟨143,4,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10171

namespace NOTTKernel.R10171
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10171

namespace NOTTKernel.R10171
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10171

namespace NOTTKernel.R10171
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10171

namespace NOTTKernel.R10171
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10171

namespace NOTTKernel.R10171
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10171

namespace NOTTKernel.R10171
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,31,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10171
