import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,0,3,3,15,4],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017933623275,[],[[863403656731300000,0,1,2],[4752001931540000,7,1,2],[266625259500000000,1,4],[4777621393360000000,1,6],[3914624666120000,7,5,6],[25619461820000000,1,0],[25619461820000000,1,1],[25619461820000000,1,2],[25619461820000000,1,3],[25619461820000000,1,5]]⟩
def wire : List Int := (([7,3,-6715542670036,22,0,0,0,635345404203,0,0,1,1,1,632783458021,0,1,0,2561946182,3,2,1,36910310677,0,1,1,1191746294688,4,1,1,1205281647252,0,1,0,8064100324264,5,2,1,1202719701070,0,2,4,5123892364,1,7494164081215,7,3,1,606846553726] ++ [0,2,5,1787619442032,3,-1709808729147,11,3,1,34348364495,0,1,3,7685838546,15,4,1,604284607544,0,2,11,-2279744972196,7,10247784728,19,3,1,10247784727,0,1,3,79987577850,23,4,1,580184027776,0,2,19,-2279744972196,7,106650103800,27,4,1,7685838545,0,2]) ++ ([19,10247784728,11,106650103800,31,5,1,577622081594,0,3,27,-2849681215245,23,12809730910,15,133312629750,47,5,1,112962198674,0,1,15,2456612044350,63,6,1,86299672724,0,2,47,159975155700,31,2947934453220,68,2,1,1118981974528,0,1,4,172599345448,69,3,1,1116420028346,0,2] ++ ([68,7685838546,5,258899018172,71,4,1,520546881002,0,2,69,2383492589376,7,345198690896,79,5,1,517984934820,0,2,71,12809730910,15,431498363620,87,5,1,493884355052,0,2,71,133312629750,23,431498363620,95,6,1,491322408870,0,3,87,15371677092,79,159975155700,31,517798036344,111,6] ++ [1,26662525950,0,2,79,2947934453220,47,517798036344,127,7,1,0,0,3,111,186637681650,95,3439256862090,63,604097709068])))
def view : Image := ⟨[0,1,3,4,5,7,11,15,19,23,27,31,47,63,68,69,71,79,87,95,111,127],22,127,-6715542670036,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,635345404203,0,1986894550491,[],[0,1,3,4,5,7,11,15,19,23,27,31,47,63,68,69,71,79,87,95,111,127]⟩] [⟨1,632783458021,0,1984332604309,[(0, 2561946182)],[1,3,5,7,11,15,19,23,27,31,47,63,69,71,79,87,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨2,36910310677,0,792586309621,[(1, 1191746294688)],[3,7,11,15,19,23,27,31,47,63,71,79,87,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1205281647252,0,4964038881468,[(0, 8064100324264)],[4,5,7,15,23,31,47,63,68,69,71,79,87,95,111,127]⟩] [⟨4,1202719701070,0,4958914989104,[(4, 5123892364),(1, 7494164081215)],[5,7,15,23,31,47,63,69,71,79,87,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,606846553726,0,3171295547072,[(5, 1787619442032),(3, -1709808729147)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,34348364495,0,809001050843,[(3, 7685838546)],[11,15,27,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,604284607544,0,3161047762344,[(11, -2279744972196),(7, 10247784728)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,10247784727,0,712598731771,[(3, 79987577850)],[19,23,27,31,63,87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,580184027776,0,3564841893198,[(19, -2279744972196),(7, 106650103800)],[23,31,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,7685838545,0,702350947043,[(19, 10247784728),(11, 106650103800)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,577622081594,0,3552032162288,[(27, -2849681215245),(23, 12809730910),(15, 133312629750)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,112962198674,0,704435717994,[(15, 2456612044350)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,86299672724,0,604097709068,[(47, 159975155700),(31, 2947934453220)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 4 (default : Site)) [⟨14,1118981974528,0,5538560293702,[(4, 172599345448)],[68,69,71,79,87,95,111,127]⟩]) (HAppend.hAppend [⟨15,1116420028346,0,5530874455156,[(68, 7685838546),(5, 258899018172)],[69,71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,520546881002,0,3147381865780,[(69, 2383492589376),(7, 345198690896)],[71,79,87,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,517984934820,0,3134572134870,[(71, 12809730910),(15, 431498363620)],[79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,493884355052,0,3454628539182,[(71, 133312629750),(23, 431498363620)],[87,95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,491322408870,0,3439256862090,[(87, 15371677092),(79, 159975155700),(31, 517798036344)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,26662525950,0,186637681650,[(79, 2947934453220),(47, 517798036344)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(111, 186637681650),(95, 3439256862090),(63, 604097709068)],[127]⟩]))))))).toArray,[1,3,4,5,7,11,15,19,23,27,31,47,63,68,69,71,79,87,95,111]⟩
def initial : Sparse.Cells := [(21, 58, 126801200668157),(20, 14, 35459497786099),(19, 30, -19410261201572),(18, 10, 4450528599611),(17, 10, 3366002510051),(16, 6, 10846640249039),(15, 3, 4181505778519),(14, 1, 1521156999676),(13, 14, -3496037249122),(12, 4, 542958598472),(11, 10, -34158241002594),(10, 2, -10837897553408),(9, 4, -8921980882408),(8, 1, -5441246851316),(7, 4, -9283489578928),(6, 1, -5513548590620),(5, 3, -1520939370296),(4, 2, 2134864903953),(3, 1, 1348557654228),(2, 1, -5521234429166),(1, 1, -6712980723854),(0, 1, -6715542670036)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,74,[]⟩]
def hB001P00000_1 : List Nat := [1,2,31,41,44,47,61,62,75,78,81,84,87,88]
def hB001P00000_2 : List Nat := [117,118,119,132,135,138,141,144,145,148,151,156,157]
def batchB001 : List Choice := [⟨3,166,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,26,[18,19]⟩,⟨15,0,[]⟩,⟨19,54,[1,2,3,16,19,25,28,31,32,35,38,43,44,45,48]⟩,⟨23,0,[]⟩]
def batchB009 : List Choice := [⟨27,10,[1,2]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨68,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB009))⟩
end NOTTKernel.R10820

namespace NOTTKernel.R10820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10820

namespace NOTTKernel.R10820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10820

namespace NOTTKernel.R10820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10820

namespace NOTTKernel.R10820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10820

namespace NOTTKernel.R10820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 16, 89095442791752924124433308632306233248551416064638893475495270592964865038547847161684536880033420475157626482259844591161647274547168176558913160688785772625166063115608114724688729698725624115506813142847896609450485826388611815408966957513307057191210764704768568628672052998535590147558074355246861128450727435299755625671029216095239106306881520944020656576709131131816001409452307293809891945049103097835304887674775171960990421182870539132117478476848538781816907732150934237371629281275836523828478867331607874397255148566979716259861)] 8 4686580628363360549746691)]
theorem rootB001 : Sparse.beginGate view 3 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 16, 89095442791752924124433308632306233248551416064638893475495270592964865038547847161684536880033420475157626482259844591161647274547168176558913160688785772625166063115608114724688729698725624115506813142847896609450485826388611815408966957513307057191210764704768568628672052998535590147558074355246861128450727435299755625671029216095239106306881520944020656576709131131816001409452307293809891945049103097835304887674775171960990421182870539132117478476848538781816907732150934237371629281275836523828478867331607874397255148566979716259861)] 7 2288369447443047143431)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 166 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 70 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10820

namespace NOTTKernel.R10820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10820

namespace NOTTKernel.R10820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10820

namespace NOTTKernel.R10820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10820

namespace NOTTKernel.R10820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB009))
end NOTTKernel.R10820

namespace NOTTKernel.R10820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,0,3,3,15,4],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10820
