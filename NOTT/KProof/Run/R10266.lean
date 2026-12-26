import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,15,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062684605494,[],[[1510342368046000000000,5,7,8],[2754992867332000,28,4,7,3],[2245007132668000,28,5,7,3],[17448288159770000000,32,8,200,1849,9245,3],[69649561660000000,1,0],[69649561660000000,1,1],[69649561660000000,1,2],[69649561660000000,1,3],[69649561660000000,1,4],[69649561660000000,1,5],[69649561660000000,1,6],[69649561660000000,1,7],[69649561660000000,1,8]]⟩
def wire : List Int := (([9,7,-23383686761487,24,0,0,0,3552342237448,0,0,1,1,0,3545377281282,0,1,0,6964956166,2,1,0,3545377281282,0,1,0,6964956166,3,2,1,3538412325116,0,2,2,13929912332,1,13929912332,5,2,1,3538412325116,0,1,1,13929912332,7,3,1,3531447368950] ++ [0,2,5,20894868498,3,20894868498,15,4,1,5034824780830,0,1,7,-6013509647520,23,4,1,769489545452,0,1,7,11047831293992,31,5,1,2272866957332,0,2,23,-7516887059400,15,13809789117490,47,5,1,2782852691996,0,1,15,11259860444170,63,6,1,20894868498,0,2,47,16571746940988]) ++ ([31,13511832533004,79,5,1,5027859824664,0,1,15,34824780830,95,6,1,2265902001166,0,2,79,16571746940988,31,41789736996,111,6,1,2775887735830,0,2,79,13511832533004,47,41789736996,127,7,1,13929912332,0,3,111,19333704764486,95,15763804621838,63,48754693162,143,5,1,7007175088572,0,1] ++ ([15,-9861751538710,159,6,1,4245217265074,0,2,143,16571746940988,31,-11834101846452,175,6,1,4755202999738,0,2,143,13511832533004,47,-11834101846452,191,7,1,1993245176240,0,3,175,19333704764486,159,15763804621838,63,-13806452154194,207,6,1,7000210132406,0,2,143,41789736996,79,-11834101846452,223,7,1,4238252308908] ++ [0,3,207,19333704764486,159,48754693162,95,-13806452154194,239,7,1,4748238043572,0,3,207,15763804621838,175,48754693162,111,-13806452154194,255,8,1,1986280220074,0,4,239,22095662587984,223,18015776710672,191,55719649328,127,-15778802461936,511,9,1,0,0,1,255,17876521980666])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,511],24,511,-23383686761487,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3552342237448,0,19231040716484,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] [⟨1,3545377281282,0,19224075760318,[(0, 6964956166)],[1,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩]) (HAppend.hAppend [⟨2,3545377281282,0,19224075760318,[(0, 6964956166)],[2,3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] (HAppend.hAppend [⟨3,3538412325116,0,19210145847986,[(2, 13929912332),(1, 13929912332)],[3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3538412325116,0,19210145847986,[(1, 13929912332)],[5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3531447368950,0,19189250979488,[(5, 20894868498),(3, 20894868498)],[7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,5034824780830,0,29468095862386,[(7, -6013509647520)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,769489545452,0,8141419685496,[(7, 11047831293992)],[23,31,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,2272866957332,0,15658306744896,[(23, -7516887059400),(15, 13809789117490)],[31,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,2782852691996,0,18718221152880,[(15, 11259860444170)],[47,63,111,127,175,191,239,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,20894868498,0,2146474211892,[(47, 16571746940988),(31, 13511832533004)],[63,127,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,5027859824664,0,34433271081556,[(15, 34824780830)],[79,95,111,127,207,223,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,2265902001166,0,17861524140568,[(79, 16571746940988),(31, 41789736996)],[95,127,223,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,2775887735830,0,21431424283216,[(79, 13511832533004),(47, 41789736996)],[111,127,239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,13929912332,0,2097719518730,[(111, 19333704764486),(95, 15763804621838),(63, 48754693162)],[127,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,7007175088572,0,50267793192820,[(15, -9861751538710)],[143,159,175,191,207,223,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4245217265074,0,33696046251832,[(143, 16571746940988),(31, -11834101846452)],[159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,4755202999738,0,37265946394480,[(143, 13511832533004),(47, -11834101846452)],[175,191,239,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1993245176240,0,17932241629994,[(175, 19333704764486),(159, 15763804621838),(63, -13806452154194)],[191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,7000210132406,0,55226003455824,[(143, 41789736996),(79, -11834101846452)],[207,223,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,4238252308908,0,35892298691338,[(207, 19333704764486),(159, 48754693162),(95, -13806452154194)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,4748238043572,0,39972184568650,[(207, 15763804621838),(175, 48754693162),(111, -13806452154194)],[239,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,1986280220074,0,17876521980666,[(239, 22095662587984),(223, 18015776710672),(191, 55719649328),(127, -15778802461936)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨23,0,0,0,[(255, 17876521980666)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩
def initial : Sparse.Cells := [(23, 90, 601529330985282),(22, 90, -1007357647274658),(21, 18, -497445952472334),(20, 24, -637883238579480),(19, 6, -240990156634074),(18, 24, -307867190077284),(17, 6, -166904921256030),(16, 9, -245010555921171),(15, 3, -117651474632163),(14, 24, -16907846282808),(13, 6, -101587517547066),(12, 9, -144065477461863),(11, 3, -87961745673543),(10, 9, -29570113695795),(9, 3, -54286638683523),(8, 6, -106069711033260),(7, 3, -36882197191497),(6, 3, -88066220016033),(5, 3, -70025691073473),(4, 1, -23362791892989),(3, 2, -46725583785978),(2, 1, -23376721805321),(1, 1, -23376721805321),(0, 1, -23383686761487)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨15,0,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,3,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10266

namespace NOTTKernel.R10266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10266

namespace NOTTKernel.R10266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10266

namespace NOTTKernel.R10266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10266

namespace NOTTKernel.R10266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10266

namespace NOTTKernel.R10266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10266

namespace NOTTKernel.R10266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,15,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10266
