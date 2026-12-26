import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09916
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,15,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006609104502,[],[[545780805589100000,0,1,2],[149813516391000000,4,1,2],[694011114681000000000,5,2,3],[11750228327580000,7,5,6],[6948372527440000000,1,7],[481011718077000000000,5,6,7],[8261380630000000,1,0],[8261380630000000,1,1],[8261380630000000,1,2],[8261380630000000,1,3],[8261380630000000,1,4],[8261380630000000,1,5],[8261380630000000,1,6]]⟩
def wire : List Int := (([8,7,-7381860322088,19,0,0,0,809684459115,0,0,1,1,0,1611933675666,0,1,0,-802249216551,2,1,0,-798341082790,0,1,0,1608025541905,3,2,1,3908133761,0,2,2,-1604498433102,1,3216051083810,5,2,1,1612156232219,0,1,1,5457362942785,7,3,1,4130690314] ++ [0,2,5,4824076625715,3,-667669659,13,3,1,2305341208837,0,1,5,-2079554929854,15,4,1,1470379310092,0,2,13,3339847594980,7,-5864994479112,19,3,1,3081995698,0,1,3,2478414189,23,4,1,3304552251,0,2,19,-890226212,7,3304552252,31,5,1,1469553172029,0,2]) ++ ([23,-7331243098890,15,4130690315,47,5,1,2478414189,0,1,15,7339504479515,63,6,1,1652276126,0,2,47,4956828378,31,8807405375418,79,5,1,1682552568633,0,1,15,-1060866292705,95,6,1,1681726430570,0,2,79,4956828378,31,-1273039551246,111,6,1,214651672730,0,2,79,8807405375418] ++ [47,-1273039551246,127,7,1,213825534667,0,3,111,5782966441,95,10275306271321,63,-1485212809787,239,7,1,826138063,0,1,111,1496778742669,255,8,1,0,0,2,239,6609104504,127,1710604277336]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,239,255],19,255,-7381860322088,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,809684459115,0,1706669040857,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,239,255]⟩] [⟨1,1611933675666,0,4919193015864,[(0, -802249216551)],[1,3,5,7,13,15,19,23,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,-798341082790,0,98643498952,[(0, 1608025541905)],[2,3,7,15,19,23,31,47,63,79,95,111,127,239,255]⟩] [⟨3,3908133761,0,1703141932054,[(2, -1604498433102),(1, 3216051083810)],[3,7,15,19,23,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1612156232219,0,6528934922044,[(1, 5457362942785)],[5,7,13,15,23,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4130690314,0,1704858296329,[(5, 4824076625715),(3, -667669659)],[7,15,23,31,47,63,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,2305341208837,0,10909700370422,[(5, -2079554929854)],[13,15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1470379310092,0,7569852775442,[(13, 3339847594980),(7, -5864994479112)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,3081995698,0,1700663517865,[(3, 2478414189)],[19,23,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,3304552251,0,1701553744077,[(19, -890226212),(7, 3304552252)],[23,31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1469553172029,0,9032796842967,[(23, -7331243098890),(15, 4130690315)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,2478414189,0,230348295927,[(15, 7339504479515)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1652276126,0,225391467549,[(47, 4956828378),(31, 8807405375418)],[63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,1682552568633,0,10310793222591,[(15, -1060866292705)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1681726430570,0,11985910548657,[(79, 4956828378),(31, -1273039551246)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,214651672730,0,1503387847173,[(79, 8807405375418),(47, -1273039551246)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,213825534667,0,1710604277336,[(111, 5782966441),(95, 10275306271321),(63, -1485212809787)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨17,826138063,0,6609104504,[(111, 1496778742669)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(239, 6609104504),(127, 1710604277336)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,47,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(18, 42, 35031201360536),(17, 8, 8602577294010),(16, 34, -31784794198930),(15, 8, -3371652647342),(14, 13, -133528053855957),(13, 4, -33555299516455),(12, 13, -9202566427101),(11, 4, 46183572425),(10, 9, -88535225691800),(9, 5, -22583698612975),(8, 2, -12341434839736),(7, 4, -29311834345635),(6, 1, -4806301525708),(5, 3, -10250396977571),(4, 1, -2726746595854),(3, 2, -12346391668114),(2, 1, -5773834780183),(1, 1, -8184109538639),(0, 1, -7381860322088)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1]
def batchB000 : List Choice := [⟨3,100,(HAppend.hAppend hB000P00000_1 [])⟩]
def batchB001 : List Choice := [⟨5,3,[]⟩,⟨7,8,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,22,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R09916

namespace NOTTKernel.R09916
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09916

namespace NOTTKernel.R09916
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09916

namespace NOTTKernel.R09916
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09916

namespace NOTTKernel.R09916
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 14, 1858738851159240640036046153909947743254498920035504880850046271283386052882708228686923689034166089468472691497651367472319963522879521422256736049733286350567261778855579355151334050995989242510808691518080075719445586104694439246338040611313432742887351386567620893699608753873722763753554389963960329086315645843217560268260027971329807752265810004093350443210227677732281568987835577048186035177113241907314222976688034021280880915143269740300335496163834399396386095122)] 8 9523759934648553285105667)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(562949953421312, 6, 8556469595141361754254151666234145209883722894700008914061545208199900776953293817998979279023122847287174761803685608788286018130529402680040634286767060797447478968261495216096679599602692114)] 1 63),(Sparse.frame 127 [(2251799813685248, 14, 1858738851159240640036046153909947743254498920035504880850046271283386052882708228686923689034166089468472691497651367472319963522879521422256736049733286350567261778855579355151334050995989242510808691518080075719445586104694439246338040611313432742887351386567620893699608753873722763753554389963960329086315645843217560268260027971329807752265810004093350443210227677732281568987835577048186035177113241907314222976688034021280880915143269740300335496163834399396386095122)] 1 63)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 100 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 4 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09916

namespace NOTTKernel.R09916
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09916

namespace NOTTKernel.R09916
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09916

namespace NOTTKernel.R09916
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R09916

namespace NOTTKernel.R09916
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,15,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09916
