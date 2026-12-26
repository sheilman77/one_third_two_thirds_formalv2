import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003471453320,[],[[314852661410100000,0,3,4],[603295848425600000,0,4,5],[41975987612800000,0,5,6],[3991889571800000000,1,7],[4339316650000000,1,0],[4339316650000000,1,1],[4339316650000000,1,2],[4339316650000000,1,3],[4339316650000000,1,4],[4339316650000000,1,5],[4339316650000000,1,6]]⟩
def wire : List Int := (([8,7,-6956625213265,25,0,0,0,402226478835,0,0,1,1,0,401792547170,0,1,0,433931665,2,1,0,401792547170,0,1,0,433931665,3,2,1,401358615505,0,2,2,867863330,1,867863330,5,2,1,401358615505,0,1,1,867863330,7,3,1,400924683840] ++ [0,2,5,1301794995,3,1301794995,11,3,1,400924683840,0,1,3,1301794995,15,4,1,400490752175,0,2,11,1735726660,7,1735726660,21,3,1,400924683840,0,1,5,3149828409096,23,4,1,400490752175,0,2,21,1735726660,7,3150262340761,31,5,1,400056820510,0,2]) ++ ([23,2169658325,15,2169658325,37,3,1,400924683840,0,1,5,6034260279251,39,4,1,400490752175,0,2,37,1735726660,7,6034694210916,47,5,1,400056820510,0,2,39,2169658325,15,6035128142581,53,4,1,400490752175,0,2,37,3150262340761,21,1735726660,55,5,1,400056820510,0,3] ++ ([53,2169658325,39,3150696272426,23,2169658325,63,6,1,399622888845,0,3,55,2603589990,47,2603589990,31,2603589990,75,4,1,400490752175,0,1,11,421495602788,79,5,1,400056820510,0,2,75,2169658325,15,421929534453,95,6,1,399622888845,0,2,79,2603589990,31,422363466118,111,6] ++ [1,399622888845,0,2,79,6035562074246,47,2603589990,127,7,1,399188957180,0,3,111,3037521655,95,3037521655,63,3037521655,183,6,1,867863330,0,1,55,2395133743080,191,7,1,433931665,0,2,183,3037521655,63,2794322700260,255,8,1,0,0,2,191,3471453320,127,3193511657440])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,183,191,255],25,255,-6956625213265,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,402226478835,0,2806906718545,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,183,191,255]⟩] [⟨1,401792547170,0,2806472786880,[(0, 433931665)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,401792547170,0,2806472786880,[(0, 433931665)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩] (HAppend.hAppend [⟨3,401358615505,0,2805604923550,[(2, 867863330),(1, 867863330)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,401358615505,0,2805604923550,[(1, 867863330)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,400924683840,0,2804303128555,[(5, 1301794995),(3, 1301794995)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,400924683840,0,2804303128555,[(3, 1301794995)],[11,15,31,47,63,75,79,95,111,127,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,400490752175,0,2802567401895,[(11, 1735726660),(7, 1735726660)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,400924683840,0,2405548103040,[(5, 3149828409096)],[21,23,31,53,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,400490752175,0,2403812376380,[(21, 1735726660),(7, 3150262340761)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,400056820510,0,2800397743570,[(23, 2169658325),(15, 2169658325)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,400924683840,0,2804303128555,[(5, 6034260279251)],[37,39,47,53,55,63,111,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,400490752175,0,2802567401895,[(37, 1735726660),(7, 6034694210916)],[39,47,55,63,111,127,183,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,400056820510,0,2800397743570,[(39, 2169658325),(15, 6035128142581)],[47,63,111,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,400490752175,0,2403812376380,[(37, 3150262340761),(21, 1735726660)],[53,55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,400056820510,0,2401642718055,[(53, 2169658325),(39, 3150696272426),(23, 2169658325)],[55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,399622888845,0,2797794153580,[(55, 2603589990),(47, 2603589990),(31, 2603589990)],[63,127,191,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨17,400490752175,0,3201322427410,[(11, 421495602788)],[75,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,400056820510,0,3199152769085,[(75, 2169658325),(15, 421929534453)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,399622888845,0,3196549179095,[(79, 2603589990),(31, 422363466118)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,399622888845,0,3196549179095,[(79, 6035562074246),(47, 2603589990)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,399188957180,0,3193511657440,[(111, 3037521655),(95, 3037521655),(63, 3037521655)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨22,867863330,0,6508974975,[(55, 2395133743080)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,433931665,0,3471453320,[(183, 3037521655),(63, 2794322700260)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 3471453320),(127, 3193511657440)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,183,191]⟩
def initial : Sparse.Cells := [(24, 98, 50772899464920),(23, 38, 28382081658618),(22, 10, 16100233610190),(21, 60, -169351796866258),(20, 16, -11694547491808),(19, 16, -91849937898348),(18, 7, -45712494535134),(17, 2, -13065052040974),(16, 28, -65989562775402),(15, 10, -7851103820610),(14, 2, -1574560080772),(13, 9, -8254419786306),(12, 4, -3677309649436),(11, 1, -921063139019),(10, 9, -49956939688206),(9, 4, -15215037130056),(8, 1, -3805495009174),(7, 5, -34761429483075),(6, 2, -13908043246550),(5, 3, -20862064869825),(4, 1, -6955323418270),(3, 2, -13910646836540),(2, 1, -6956191281600),(1, 1, -6956191281600),(0, 1, -6956625213265)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [85]
def batchB000 : List Choice := [⟨3,97,(HAppend.hAppend hB000P00000_1 [])⟩]
def batchB001 : List Choice := [⟨5,42,[]⟩,⟨7,21,[]⟩]
def batchB003 : List Choice := [⟨11,46,[30,31]⟩,⟨15,16,[6]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,5,[1]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,10,[]⟩]
def batchB015 : List Choice := [⟨79,6,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB015))⟩
end NOTTKernel.R08168

namespace NOTTKernel.R08168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08168

namespace NOTTKernel.R08168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08168

namespace NOTTKernel.R08168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08168

namespace NOTTKernel.R08168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 18, 22963892107547866326361788944008278952680385660662101890898976491395549834289476828294884543288849889358134417549069846587743851959419244212917224182818847764356492868009568774851706655042405747787473141067362965207805002878473306187305460308115938087221699928845551628922697837605371004451087286254044240690358639491966561399695968336968873251865152601235029314711076219964014068170043124670031664602085229722949017934812033039820743200929205637049944942875647611214733582337653508883295480987422751136979042998665371561857492489938572284612015554416491230480419227293075782360045101606432644393094095751807000)] 9 29413019610636995561581983747)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(562949953421312, 3, 29112560804271067993392496782673875651166994595141914332277437862517842150692278158732008867057688)] 1 127)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 97 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 1 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08168

namespace NOTTKernel.R08168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R08168

namespace NOTTKernel.R08168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08168

namespace NOTTKernel.R08168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08168

namespace NOTTKernel.R08168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08168

namespace NOTTKernel.R08168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB015))
end NOTTKernel.R08168

namespace NOTTKernel.R08168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08168
