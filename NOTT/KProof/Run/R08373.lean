import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,11,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10082747058499,[],[[50000000000000000,7,6,7],[27271242563600000000,1,8],[2282069861251000000000,5,7,8],[91941176110000000,1,0],[91941176110000000,1,1],[91941176110000000,1,2],[91941176110000000,1,3],[91941176110000000,1,4],[91941176110000000,1,5],[91941176110000000,1,6],[91941176110000000,1,7]]⟩
def wire : List Int := (([9,7,-27018277539577,29,0,0,0,2800677197248,0,0,1,1,0,2791483079637,0,1,0,9194117611,2,1,0,2791483079637,0,1,0,9194117611,3,2,1,2782288962026,0,2,2,18388235222,1,18388235222,5,2,1,2782288962026,0,1,1,18388235222,7,3,1,2773094844415] ++ ([0,2,5,27582352833,3,27582352833,11,3,1,6297914705666,0,1,3,-10546877230920,15,4,1,6288720588055,0,2,11,36776470444,7,-14062502974560,21,3,1,2773094844415,0,1,5,27582352833,23,4,1,2763900726804,0,2,21,36776470444,7,36776470444,31,5,1,6279526470444,0,2] ++ [23,-17578128718200,15,45970588055,37,3,1,2773094844415,0,1,5,27582352833,39,4,1,2763900726804,0,2,37,36776470444,7,36776470444,47,5,1,6279526470444,0,2,39,-17578128718200,15,45970588055,53,4,1,2763900726804,0,2,37,36776470444,21,36776470444,55,5,1,2754706609193,0,3])) ++ ([53,45970588055,39,45970588055,23,45970588055,63,6,1,6270332352833,0,3,55,-21093754461840,47,55164705666,31,55164705666,95,6,1,27582352833,0,1,31,37511664705666,127,7,1,18388235222,0,2,95,64358823277,63,43763608823277,139,4,1,6724580865553,0,1,11,-1706664639548,143,5,1,6715386747942] ++ ([0,2,139,45970588055,15,-2133330799435,159,6,1,6706192630331,0,2,143,55164705666,31,-2559996959322,175,6,1,6706192630331,0,2,143,55164705666,47,-2559996959322,191,7,1,6696998512720,0,3,175,64358823277,159,64358823277,63,-2986663119209,223,7,1,454248512720,0,2,159,43763608823277,95,-2986663119209] ++ [255,8,1,445054395109,0,3,223,73552940888,191,50015552940888,127,-3413329279096,431,7,1,6261138235222,0,1,175,3115380765763,447,8,1,6251944117611,0,2,431,73552940888,191,3560435160872,511,9,1,0,0,2,447,56267497058499,255,4005489555981])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,431,447,511],29,511,-27018277539577,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2800677197248,0,20681996263738,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend [⟨1,2791483079637,0,20672802146127,[(0, 9194117611)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,431,447,511]⟩] [⟨2,2791483079637,0,20672802146127,[(0, 9194117611)],[2,3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend [⟨3,2782288962026,0,20654413910905,[(2, 18388235222),(1, 18388235222)],[3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2782288962026,0,20654413910905,[(1, 18388235222)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2773094844415,0,20626831558072,[(5, 27582352833),(3, 27582352833)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6297914705666,0,38250930864327,[(3, -10546877230920)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6288720588055,0,38214154393883,[(11, 36776470444),(7, -14062502974560)],[15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2773094844415,0,20626831558072,[(5, 27582352833)],[21,23,31,53,55,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2763900726804,0,20590055087628,[(21, 36776470444),(7, 36776470444)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6279526470444,0,38168183805828,[(23, -17578128718200),(15, 45970588055)],[31,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,2773094844415,0,23344761696821,[(5, 27582352833)],[37,39,47,53,55,63,127,175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,2763900726804,0,23307985226377,[(37, 36776470444),(7, 36776470444)],[39,47,55,63,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6279526470444,0,44410933805828,[(39, -17578128718200),(15, 45970588055)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,2763900726804,0,23307985226377,[(37, 36776470444),(21, 36776470444)],[53,55,63,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2754706609193,0,23262014638322,[(53, 45970588055),(39, 45970588055),(23, 45970588055)],[55,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,6270332352833,0,44355769100162,[(55, -21093754461840),(47, 55164705666),(31, 55164705666)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,27582352833,0,656519100162,[(31, 37511664705666)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,18388235222,0,592160276885,[(95, 64358823277),(63, 43763608823277)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨19,6724580865553,0,47943786613867,[(11, -1706664639548)],[139,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,6715386747942,0,47897816025812,[(139, 45970588055),(15, -2133330799435)],[143,159,175,191,223,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6706192630331,0,47842651320146,[(143, 55164705666),(31, -2559996959322)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6706192630331,0,54085401320146,[(143, 55164705666),(47, -2559996959322)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,6696998512720,0,54021042496869,[(175, 64358823277),(159, 64358823277),(63, -2986663119209)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,454248512720,0,4079042496869,[(159, 43763608823277),(95, -2986663119209)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,445054395109,0,4005489555981,[(223, 73552940888),(191, 50015552940888),(127, -3413329279096)],[255,511]⟩] (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨26,6261138235222,0,56341049999387,[(175, 3115380765763)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,6251944117611,0,56267497058499,[(431, 73552940888),(191, 3560435160872)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 56267497058499),(255, 4005489555981)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,431,447]⟩
def initial : Sparse.Cells := [(28, 198, 1760353569563574),(27, 76, -3104384845084748),(26, 16, -635815800403616),(25, 122, 99738912372716),(24, 25, -50585583911525),(23, 60, -2683372001387660),(22, 16, -685661892655824),(21, 16, -685661892655824),(20, 7, -287141626255342),(19, 2, -78488474114424),(18, 37, -42782318977027),(17, 9, -38261464355252),(16, 28, -1230481131083024),(15, 10, -268803657754120),(14, 2, -53852672726934),(13, 9, -375866446706246),(12, 4, -107705345453868),(11, 1, -26963112833911),(10, 9, -375866446706246),(9, 4, -107705345453868),(8, 1, -26963112833911),(7, 5, -198078439319853),(6, 2, -75075144835328),(5, 3, -80889338501733),(4, 1, -26990695186744),(3, 2, -53981390373488),(2, 1, -27009083421966),(1, 1, -27009083421966),(0, 1, -27018277539577)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,13,[]⟩,⟨7,9,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,8,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨37,4,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,2,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,5,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08373

namespace NOTTKernel.R08373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08373

namespace NOTTKernel.R08373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08373

namespace NOTTKernel.R08373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08373

namespace NOTTKernel.R08373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08373

namespace NOTTKernel.R08373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08373

namespace NOTTKernel.R08373
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,11,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08373
