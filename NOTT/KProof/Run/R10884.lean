import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,3,11,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1225929283607855106562565,[],[[23194739936994750496709500000,3,2,3,2],[4913821849000869831049110000,7,5,6],[404525746248300000,24,6,1214711769170000,8602688867880647],[16025020625333764836640000000,1,0],[16025020625333764836640000000,1,1],[16025020625333764836640000000,1,2],[16025020625333764836640000000,1,3],[16025020625333764836640000000,1,4],[16025020625333764836640000000,1,5],[16025020625333764836640000000,1,6]]⟩
def wire : List Int := (([7,0,-24425039866499,30,0,0,1,5143053333726,0,0,1,1,1,5307442998713,0,1,0,-164389664987,3,2,1,5294250551721,0,1,1,26384893984,5,2,1,3207183364708,0,1,1,4200519268010,7,3,1,3193990917716,0,2,5,39577340976,3,6300778902015,11,3,1,7190543179764] ++ ([0,1,3,-5688877884129,15,4,1,5090283545759,0,2,11,8401038536020,7,-7585170512172,19,3,1,5281058104729,0,1,3,39577340976,23,4,1,3180798470724,0,2,19,8401038536020,7,52769787968,27,4,1,7177350732772,0,2,19,-7585170512172,11,52769787968,31,5,1,5077091098767,0,3] ++ [27,10501298170025,23,-9481463140215,15,65962234960,43,4,1,2126644527989,0,1,11,20255594607100,47,5,1,26384893984,0,2,43,10501298170025,15,25319493258875,59,5,1,2113452080997,0,2,43,65962234960,27,25319493258875,63,6,1,13192446992,0,3,59,12601557804030,47,79154681952,31,30383391910650,64,1])) ++ (([1,5129860886734,0,1,0,13192446992,65,2,1,5294250551721,0,2,64,-328779329974,1,26384893984,67,3,1,5281058104729,0,2,65,39577340976,3,39577340976,69,3,1,3193990917716,0,2,65,6300778902015,5,39577340976,71,4,1,3180798470724,0,3,69,52769787968,67,8401038536020,7,52769787968] ++ [75,4,1,7177350732772,0,2,67,-7585170512172,11,52769787968,79,5,1,5077091098767,0,3,75,10501298170025,71,-9481463140215,15,65962234960,83,4,1,5267865657737,0,2,67,52769787968,19,52769787968,87,5,1,3167606023732,0,3,83,10501298170025,71,65962234960,23,65962234960,91,5,1,7164158285780]) ++ ([0,3,83,-9481463140215,75,65962234960,27,65962234960,95,6,1,5063898651775,0,4,91,12601557804030,87,-11377755768258,79,79154681952,31,79154681952,107,5,1,2113452080997,0,2,75,25319493258875,43,65962234960,111,6,1,13192446992,0,3,107,12601557804030,79,30383391910650,47,79154681952,123,6,1,2100259634005] ++ [0,3,107,79154681952,91,30383391910650,59,79154681952,127,7,1,0,0,4,123,14701817438035,111,92347128944,95,35447290562425,63,92347128944])))
def view : Image := ⟨[0,1,3,5,7,11,15,19,23,27,31,43,47,59,63,64,65,67,69,71,75,79,83,87,91,95,107,111,123,127],30,127,-24425039866499,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5143053333726,0,21981531501598,[],[0,1,3,5,7,11,15,19,23,27,31,43,47,59,63,64,65,67,69,71,75,79,83,87,91,95,107,111,123,127]⟩] (HAppend.hAppend [⟨1,5307442998713,0,22145921166585,[(0, -164389664987)],[1,3,5,7,11,15,19,23,27,31,43,47,59,63,65,67,69,71,75,79,83,87,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨2,5294250551721,0,24206603459614,[(1, 26384893984)],[3,7,11,15,19,23,27,31,43,47,59,63,67,71,75,79,83,87,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨3,3207183364708,0,17945401898575,[(1, 4200519268010)],[5,7,15,23,31,47,63,69,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3193990917716,0,17905824557599,[(5, 39577340976),(3, 6300778902015)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨5,7190543179764,0,30928394588021,[(3, -5688877884129)],[11,15,27,31,43,47,59,63,75,79,91,95,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5090283545759,0,25490995069771,[(11, 8401038536020),(7, -7585170512172)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5281058104729,0,29395314435399,[(3, 39577340976)],[19,23,27,31,59,63,83,87,91,95,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,3180798470724,0,20994275899379,[(19, 8401038536020),(7, 52769787968)],[23,31,63,87,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨9,7177350732772,0,38013398191849,[(19, -7585170512172),(11, 52769787968)],[27,31,59,63,91,95,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,5077091098767,0,30475739039594,[(27, 10501298170025),(23, -9481463140215),(15, 65962234960)],[31,63,95,127]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,2126644527989,0,10672799980921,[(11, 20255594607100)],[43,47,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,26384893984,0,171501810896,[(43, 10501298170025),(15, 25319493258875)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨13,2113452080997,0,12693904932974,[(43, 65962234960),(27, 25319493258875)],[59,63,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,13192446992,0,92347128944,[(59, 12601557804030),(47, 79154681952),(31, 30383391910650)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5129860886734,0,27019045259388,[(0, 13192446992)],[64,65,67,69,71,75,79,83,87,91,95,107,111,123,127]⟩] (HAppend.hAppend [⟨16,5294250551721,0,27347824589362,[(64, -328779329974),(1, 26384893984)],[65,67,69,71,75,79,83,87,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5281058104729,0,29395314435399,[(65, 39577340976),(3, 39577340976)],[67,71,75,79,83,87,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,3193990917716,0,21047045687347,[(65, 6300778902015),(5, 39577340976)],[69,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3180798470724,0,20994275899379,[(69, 52769787968),(67, 8401038536020),(7, 52769787968)],[71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,7177350732772,0,38013398191849,[(67, -7585170512172),(11, 52769787968)],[75,79,91,95,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,5077091098767,0,30475739039594,[(75, 10501298170025),(71, -9481463140215),(15, 65962234960)],[79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,5267865657737,0,34570832964192,[(67, 52769787968),(19, 52769787968)],[83,87,91,95,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,3167606023732,0,24069534794167,[(83, 10501298170025),(71, 65962234960),(23, 65962234960)],[87,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,7164158285780,0,45085209348685,[(83, -9481463140215),(75, 65962234960),(27, 65962234960)],[91,95,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨25,5063898651775,0,35447290562425,[(91, 12601557804030),(87, -11377755768258),(79, 79154681952),(31, 79154681952)],[95,127]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,2113452080997,0,12693904932974,[(75, 25319493258875),(43, 65962234960)],[107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,13192446992,0,92347128944,[(107, 12601557804030),(79, 30383391910650),(47, 79154681952)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨28,2100259634005,0,14701817438035,[(107, 79154681952),(91, 30383391910650),(59, 79154681952)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,0,0,0,[(123, 14701817438035),(111, 92347128944),(95, 35447290562425),(63, 92347128944)],[127]⟩]))))))).toArray,[0,1,3,5,7,11,15,19,23,27,31,43,47,59,63,64,65,67,69,71,75,79,83,87,91,95,107,111,123]⟩
def initial : Sparse.Cells := [(29, 105, 856771430986269),(28, 18, -77087944169281),(27, 24, 104622709562563),(26, 5, -35355040915807),(25, 48, -1201074408973377),(24, 10, -324600890111408),(23, 15, -253902147341205),(22, 4, -98060372146211),(21, 15, -379928162293515),(20, 4, -126702648271736),(19, 8, -143944064617097),(18, 3, -57051446505453),(17, 3, -73747984001557),(16, 2, -49303671386983),(15, 1, -24411847419507),(14, 15, 60606875656518),(13, 3, -21599169704182),(12, 4, 830626364177),(11, 1, -9996327914531),(10, 8, -199813008428575),(9, 2, -62307790542361),(8, 3, -54628487842557),(7, 1, -24523467296526),(6, 3, -75632823667942),(5, 1, -30251922521631),(4, 2, -38611598657987),(3, 1, -20388910263476),(2, 1, -24563044637502),(1, 1, -24589429531486),(0, 1, -24425039866499)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10884

namespace NOTTKernel.R10884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10884

namespace NOTTKernel.R10884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10884

namespace NOTTKernel.R10884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10884

namespace NOTTKernel.R10884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10884

namespace NOTTKernel.R10884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10884

namespace NOTTKernel.R10884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,3,11,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10884
