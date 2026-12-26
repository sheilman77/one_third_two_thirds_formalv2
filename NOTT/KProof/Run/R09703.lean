import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,5,15,37],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006313116832,[],[[850260955013500000,0,4,5],[38341449426100000,4,3,4],[2842095599110000,7,4,5],[550400170380000000,1,6],[7763046578630000000,1,7],[7891396040000000,1,0],[7891396040000000,1,1],[7891396040000000,1,2],[7891396040000000,1,3],[7891396040000000,1,4],[7891396040000000,1,5]]⟩
def wire : List Int := (([8,7,-10342883956072,26,0,0,0,836079512523,0,0,1,1,0,835290372919,0,1,0,789139604,2,1,0,835290372919,0,1,0,789139604,3,2,1,862413808498,0,2,2,-54246871158,1,-54246871158,5,2,1,905141519431,0,1,1,-139702293024,7,3,1,960177530193] ++ ([0,2,5,-165108032286,3,-293291165085,11,3,1,450297599451,0,1,3,1236348627141,15,4,1,548061321146,0,2,11,-391054886780,7,1648464836188,23,4,1,960040463641,0,1,7,548266208,31,5,1,547924254594,0,2,23,2060581045235,15,685332760,37,3,1,1188561939738,0,1] ++ [5,7652348289214,39,4,1,1243597950500,0,2,37,-220144043048,7,7368927868907,47,5,1,831481741453,0,2,39,2060581045235,15,7085507448600,55,5,1,1243460883948,0,2,39,685332760,23,-1417102101535,63,6,1,831344674901,0,3,55,2472697254282,47,822399312,31,-1700522521842,79,5,1,493021304108])) ++ ([0,1,15,275200085190,95,6,1,492884237556,0,2,79,822399312,31,330240102228,111,6,1,776441724415,0,2,79,6802087028293,47,330240102228,127,7,1,776304657863,0,3,111,959465864,95,-1983942942149,63,385280119266,165,4,1,412257281875,0,1,37,3105218631452,167,5,1,467293292637] ++ ([0,2,165,-275180053810,39,3881523289315,175,6,1,55177083590,0,2,167,2472697254282,47,4657827947178,183,6,1,467156226085,0,2,167,822399312,55,4657827947178,191,7,1,55040017038,0,3,183,2884813463329,175,959465864,63,5434132605041,239,7,1,137066552,0,2,175,385280119266,111,5434132605041] ++ [255,8,1,0,0,3,239,1096532416,191,440320136304,127,6210437262904])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,37,39,47,55,63,79,95,111,127,165,167,175,183,191,239,255],26,255,-10342883956072,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,836079512523,0,4966451561070,[],[0,1,2,3,5,7,11,15,23,31,37,39,47,55,63,79,95,111,127,165,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,835290372919,0,4965662421466,[(0, 789139604)],[1,3,5,7,11,15,23,31,37,39,47,55,63,79,95,111,127,165,167,175,183,191,239,255]⟩] [⟨2,835290372919,0,4965662421466,[(0, 789139604)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,862413808498,0,5019909292624,[(2, -54246871158),(1, -54246871158)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,905141519431,0,5657972356165,[(1, -139702293024)],[5,7,15,23,31,37,39,47,55,63,79,95,111,127,165,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,960177530193,0,5823080388451,[(5, -165108032286),(3, -293291165085)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,450297599451,0,3783560665483,[(3, 1236348627141)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,548061321146,0,4174615552263,[(11, -391054886780),(7, 1648464836188)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,960040463641,0,6234511264738,[(7, 548266208)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨9,547924254594,0,4173930219503,[(23, 2060581045235),(15, 685332760)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,1188561939738,0,5689112483606,[(5, 7652348289214)],[37,39,47,55,63,111,127,165,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,1243597950500,0,6740597195279,[(37, -220144043048),(7, 7368927868907)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,831481741453,0,5044204598860,[(39, 2060581045235),(15, 7085507448600)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1243460883948,0,7982961546811,[(39, 685332760),(23, -1417102101535)],[55,63,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,831344674901,0,5874452741345,[(55, 2472697254282),(47, 822399312),(31, -1700522521842)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨15,493021304108,0,4227316720067,[(15, 275200085190)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,492884237556,0,4226494320755,[(79, 822399312),(31, 330240102228)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,776441724415,0,5435229137457,[(79, 6802087028293),(47, 330240102228)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,776304657863,0,6210437262904,[(111, 959465864),(95, -1983942942149),(63, 385280119266)],[127,255]⟩] (HAppend.hAppend (List.replicate 37 (default : Site)) [⟨19,412257281875,0,2583893852154,[(37, 3105218631452)],[165,167,175,183,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,467293292637,0,2859073905964,[(165, -275180053810),(39, 3881523289315)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,55177083590,0,386376651682,[(167, 2472697254282),(47, 4657827947178)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,467156226085,0,3325133599633,[(167, 822399312),(55, 4657827947178)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,55040017038,0,440320136304,[(183, 2884813463329),(175, 959465864),(63, 5434132605041)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨24,137066552,0,1096532416,[(175, 385280119266),(111, 5434132605041)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 1096532416),(191, 440320136304),(127, 6210437262904)],[255]⟩]))))))).toArray,[3,5,7,11,15,23,31,37,39,47,55,63,79,95,111,127,165,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(25, 129, 210549923273235),(24, 28, 99525161175368),(23, 50, 59300377286339),(22, 12, -14075460688321),(21, 14, 41359649693800),(20, 5, 2557702810819),(19, 1, 275769811174),(18, 51, -287054625319424),(17, 14, -23306266658730),(16, 13, -114183067475069),(15, 5, -44806871807216),(14, 24, -133034188322168),(13, 7, -49242071125946),(12, 9, -15481990913031),(11, 4, -12968980103805),(10, 1, -2829448820278),(9, 8, -72022228482237),(8, 3, -32024526048576),(7, 5, -46182872233166),(6, 2, -18319986120970),(5, 3, -32026170847200),(4, 1, -10481797109492),(3, 2, -20792683375252),(2, 1, -10342094816468),(1, 1, -10342094816468),(0, 1, -10342883956072)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,99,[]⟩]
def batchB001 : List Choice := [⟨5,66,[]⟩]
def batchB002 : List Choice := [⟨7,34,[]⟩,⟨11,34,[]⟩,⟨15,13,[]⟩]
def batchB005 : List Choice := [⟨23,12,[]⟩,⟨31,8,[1]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨165,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R09703

namespace NOTTKernel.R09703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09703

namespace NOTTKernel.R09703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09703

namespace NOTTKernel.R09703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09703

namespace NOTTKernel.R09703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 20, 1980441900885770517922884974294446283522378272413782500127020522658981064820669211934593790134797353866699371654037193630966756395443936375882478463822677287331892037449493580940247817257304557007770312411980698176194706581773422584754993664795612560048551142264020984987205810601539340955042037816206691262435501427531293423662727348406860488645134869237015220818637994014470857348498294595756343742445997745323653135201495554248166587340442072833703686176213455040965775971182998665364274347963782073735774288452002763318596154554876275976136124800372032278481974056353336118719374429612366745579919645550272607493586479091181616934757602261154265940061067414829922110007354838507660279833)] 8 14361824396348470430021635)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 6, 21369114020546334701032209859063952423457213540902518423578475464618640205302201465966149844974582656796216873472216837510694804951493595349949023581043478718118104161081238125020619194233654312730842832921)] 2 194639),(Sparse.frame 127 [(4503599627370496, 20, 1980441900885770517922884974294446283522378272413782500127020522658981064820669211934593790134797353866699371654037193630966756395443936375882478463822677287331892037449493580940247817257304557007770312411980698176194706581773422584754993664795612560048551142264020984987205810601539340955042037816206691262435501427531293423662727348406860488645134869237015220818637994014470857348498294595756343742445997745323653135201495554248166587340442072833703686176213455040965775971182998665364274347963782073735774288452002763318596154554876275976136124800372032278481974056353336118719374429612366745579919645550272607493586479091181616934757602261154265940061067414829922110007354838507660279833)] 1 95)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 99 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 3 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09703

namespace NOTTKernel.R09703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09703

namespace NOTTKernel.R09703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09703

namespace NOTTKernel.R09703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09703

namespace NOTTKernel.R09703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09703

namespace NOTTKernel.R09703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R09703

namespace NOTTKernel.R09703
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,5,15,37],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09703
