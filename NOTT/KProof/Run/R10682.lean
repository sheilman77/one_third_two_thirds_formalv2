import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,7,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037762843880,[],[[37536421268020000,7,5,6],[31623205601310000,7,6,7],[308403731306700000,6,7],[47203554850000000,1,0],[47203554850000000,1,1],[47203554850000000,1,2],[47203554850000000,1,3],[47203554850000000,1,4],[47203554850000000,1,5],[47203554850000000,1,6],[47203554850000000,1,7]]⟩
def wire : List Int := (([8,7,-26942185681921,22,0,0,0,3121800156945,0,0,1,1,0,3117079801460,0,1,0,4720355485,2,1,0,3117079801460,0,1,0,4720355485,3,2,1,4185169691311,0,2,2,-2136179779702,1,-2136179779702,5,2,1,3112359445975,0,1,1,9440710970,7,3,1,5113417086443] ++ [0,2,5,-6003172921404,3,-2784742185396,15,4,1,5108696730958,0,1,7,18881421940,31,5,1,5103976375473,0,1,15,23601777425,63,6,1,412646142570,0,1,31,28147981397418,71,4,1,4914023522409,0,1,7,797574256136,79,5,1,4909303166924,0,2,71,23601777425,15,996967820170]) ++ ([95,6,1,4904582811439,0,2,79,28322132910,31,1196361384204,127,7,1,213252578536,0,2,95,32839311630321,63,1395754948238,131,3,1,3971917112775,0,1,3,639757735608,135,4,1,4900164507907,0,2,131,-3712989580528,7,853010314144,143,5,1,4895444152422,0,2,135,23601777425,15,1066262892680] ++ ([159,6,1,4890723796937,0,2,143,28322132910,31,1279515471216,191,7,1,199393564034,0,2,159,32839311630321,63,1492768049752,199,5,1,4700770943873,0,2,135,996967820170,71,1066262892680,207,6,1,4696050588388,0,3,199,28322132910,143,1196361384204,79,1279515471216,223,7,1,4691330232903,0,3] ++ [207,33042488395,159,1395754948238,95,1492768049752,255,8,1,0,0,3,223,37530641863224,191,1595148512272,127,1706020628288])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,71,79,95,127,131,135,143,159,191,199,207,223,255],22,255,-26942185681921,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3121800156945,0,25289369303858,[],[0,1,2,3,5,7,15,31,63,71,79,95,127,131,135,143,159,191,199,207,223,255]⟩] [⟨1,3117079801460,0,25284648948373,[(0, 4720355485)],[1,3,5,7,15,31,63,71,79,95,127,131,135,143,159,191,199,207,223,255]⟩]) (HAppend.hAppend [⟨2,3117079801460,0,26357459193709,[(0, 4720355485)],[2,3,7,15,31,63,71,79,95,127,131,135,143,159,191,199,207,223,255]⟩] (HAppend.hAppend [⟨3,4185169691311,0,28493638973411,[(2, -2136179779702),(1, -2136179779702)],[3,7,15,31,63,71,79,95,127,131,135,143,159,191,199,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3112359445975,0,25275208237403,[(1, 9440710970)],[5,7,15,31,63,71,79,95,127,135,143,159,191,199,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5113417086443,0,31278381158807,[(5, -6003172921404),(3, -2784742185396)],[7,15,31,63,71,79,95,127,135,143,159,191,199,207,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5108696730958,0,31259499736867,[(7, 18881421940)],[15,31,63,79,95,127,143,159,191,207,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5103976375473,0,31235897959442,[(15, 23601777425)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,412646142570,0,3087916562024,[(31, 28147981397418)],[63,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4914023522409,0,34597256168944,[(7, 797574256136)],[71,79,95,127,199,207,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4909303166924,0,34573654391519,[(71, 23601777425),(15, 996967820170)],[79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,4904582811439,0,34545332258609,[(79, 28322132910),(31, 1196361384204)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,213252578536,0,1706020628288,[(95, 32839311630321),(63, 1395754948238)],[127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,3971917112775,0,30773394472400,[(3, 639757735608)],[131,135,143,159,191,199,207,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4900164507907,0,34486384052928,[(131, -3712989580528),(7, 853010314144)],[135,143,159,191,199,207,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4895444152422,0,34462782275503,[(135, 23601777425),(15, 1066262892680)],[143,159,191,207,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4890723796937,0,34434460142593,[(143, 28322132910),(31, 1279515471216)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,199393564034,0,1595148512272,[(159, 32839311630321),(63, 1492768049752)],[191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,4700770943873,0,37592006484529,[(135, 996967820170),(71, 1066262892680)],[199,207,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4696050588388,0,37563684351619,[(199, 28322132910),(143, 1196361384204),(79, 1279515471216)],[207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,4691330232903,0,37530641863224,[(207, 33042488395),(159, 1395754948238),(95, 1492768049752)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 37530641863224),(191, 1595148512272),(127, 1706020628288)],[255]⟩]))))))).toArray,[3,5,7,15,31,63,71,79,95,127,131,135,143,159,191,199,207,223]⟩
def initial : Sparse.Cells := [(21, 68, 374165235265220),(20, 42, -1261565696244540),(19, 22, -666421849469492),(18, 8, -244454316652262),(17, 14, 9521529339708),(16, 11, -344112624413490),(15, 8, -251657225368575),(14, 5, -158382695079622),(13, 2, -56867774741060),(12, 12, 7118117203380),(11, 9, -280546373984634),(10, 6, -187784868412863),(9, 3, -94255249351530),(8, 3, -12076578329589),(7, 3, -96520522521843),(6, 3, -96591327854118),(5, 3, -96647972119938),(4, 1, -26928024615466),(3, 2, -58147290212276),(2, 1, -26937465326436),(1, 1, -26937465326436),(0, 1, -26942185681921)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10682

namespace NOTTKernel.R10682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10682

namespace NOTTKernel.R10682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10682

namespace NOTTKernel.R10682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10682

namespace NOTTKernel.R10682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10682

namespace NOTTKernel.R10682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10682

namespace NOTTKernel.R10682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,7,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10682
