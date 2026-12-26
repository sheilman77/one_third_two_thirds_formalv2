import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,9,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033570751593,[],[[42634883573760000,7,4,5],[14772196291980000000,1,6],[31863653181280000000,1,7],[1081319383197000000000,5,5,7],[41963439490000000,1,0],[41963439490000000,1,1],[41963439490000000,1,2],[41963439490000000,1,3],[41963439490000000,1,4],[41963439490000000,1,5]]⟩
def wire : List Int := (([8,2,-40875919731100,32,0,0,0,4688763011019,0,0,1,1,0,4684566667070,0,1,0,4196343949,2,1,1,4684566667070,0,1,0,4196343949,3,2,1,6821379737544,0,2,2,-4273626140948,1,-4273626140948,5,2,1,4680370323121,0,1,1,8392687898,7,3,1,6817183393595] ++ ([0,2,5,-6410439211422,3,12589031847,9,2,1,4680370323121,0,1,1,8392687898,11,3,1,6817183393595,0,2,9,-6410439211422,3,12589031847,13,3,1,4676173979172,0,2,9,12589031847,5,12589031847,15,4,1,6812987049646,0,3,13,-8547252281896,11,16785375796,7,16785375796,23,4] ++ [1,1489808661045,0,1,7,21309498930200,31,5,1,1485612317096,0,2,23,20981719745,15,26636873662750,35,3,1,8918032984577,0,1,3,-6289959741099,39,4,1,8913836640628,0,2,35,16785375796,7,-8386612988132,43,4,1,8913836640628,0,2,35,16785375796,11,-8386612988132,47,5,1,8909640296679])) ++ (([0,3,43,20981719745,39,20981719745,15,-10483266235165,55,5,1,3586461908078,0,2,39,26636873662750,23,-10483266235165,63,6,1,3582265564129,0,3,55,25178063694,47,31964248395300,31,-12579919482198,73,3,1,3203150693923,0,1,9,4431658887594,75,4,1,5339963764397,0,2,73,-8547252281896,11,5908878516792] ++ [77,4,1,3198954349974,0,2,73,16785375796,13,5908878516792,79,5,1,5335767420448,0,3,77,-10684065352370,75,20981719745,15,7386098145990,95,6,1,8392687898,0,2,79,31964248395300,31,8863317775188,107,5,1,7436617011430,0,2,75,-10483266235165,43,7386098145990,111,6,1,7432420667481,0,3]) ++ ([107,25178063694,79,-12579919482198,47,8863317775188,127,7,1,2105045934931,0,3,111,37291623127850,95,-14676572729231,63,10340537404386,171,5,1,6808790705697,0,1,43,10525229674655,175,6,1,6804594361748,0,2,171,25178063694,47,12630275609586,191,7,1,1477219629198,0,2,175,37291623127850,63,14735321544517,235,6] ++ [1,5331571076499,0,2,171,8863317775188,107,12630275609586,239,7,1,5327374732550,0,3,235,29374407643,175,10340537404386,111,14735321544517,255,8,1,0,0,3,239,42618997860400,191,11817757033584,127,16840367479448])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,171,175,191,235,239,255],32,255,-40875919731100,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4688763011019,0,25959742995775,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,171,175,191,235,239,255]⟩] (HAppend.hAppend [⟨1,4684566667070,0,25955546651826,[(0, 4196343949)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,171,175,191,235,239,255]⟩] [⟨2,4684566667070,0,28096556066249,[(0, 4196343949)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6821379737544,0,32370182207197,[(2, -4273626140948),(1, -4273626140948)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4680370323121,0,25947153963928,[(1, 8392687898)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6817183393595,0,32357593175350,[(5, -6410439211422),(3, 12589031847)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,4680370323121,0,27892422056537,[(1, 8392687898)],[9,11,13,15,31,43,47,63,73,75,77,79,95,107,111,127,171,175,191,235,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6817183393595,0,37680771563951,[(9, -6410439211422),(3, 12589031847)],[11,15,31,43,47,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,4676173979172,0,29116733906259,[(9, 12589031847),(5, 12589031847)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6812987049646,0,37663986188155,[(13, -8547252281896),(11, 16785375796),(7, 16785375796)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1489808661045,0,11048094245150,[(7, 21309498930200)],[23,31,55,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1485612317096,0,11027112525405,[(23, 20981719745),(15, 26636873662750)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,8918032984577,0,53231915680341,[(3, -6289959741099)],[35,39,43,47,55,63,107,111,127,171,175,191,235,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,8913836640628,0,53215130304545,[(35, 16785375796),(7, -8386612988132)],[39,47,55,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,8913836640628,0,58538308693146,[(35, 16785375796),(11, -8386612988132)],[43,47,63,107,111,127,171,175,191,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,8909640296679,0,58517326973401,[(43, 20981719745),(39, 20981719745),(15, -10483266235165)],[47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3586461908078,0,26578256641795,[(39, 26636873662750),(23, -10483266235165)],[55,63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3582265564129,0,26553078578101,[(55, 25178063694),(47, 31964248395300),(31, -12579919482198)],[63,127,191,255]⟩] (List.replicate 9 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,3203150693923,0,23460763168943,[(9, 4431658887594)],[73,75,77,79,95,107,111,127,235,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,5339963764397,0,34149024865262,[(73, -8547252281896),(11, 5908878516792)],[75,79,95,107,111,127,235,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3198954349974,0,23443977793147,[(73, 16785375796),(13, 5908878516792)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,5335767420448,0,34128043145517,[(77, -10684065352370),(75, 20981719745),(15, 7386098145990)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,8392687898,0,2163794750217,[(79, 31964248395300),(31, 8863317775188)],[95,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨23,7436617011430,0,54157168670992,[(75, -10483266235165),(43, 7386098145990)],[107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,7432420667481,0,54131990607298,[(107, 25178063694),(79, -12579919482198),(47, 8863317775188)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2105045934931,0,16840367479448,[(111, 37291623127850),(95, -14676572729231),(63, 10340537404386)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨26,6808790705697,0,49134558225128,[(43, 10525229674655)],[171,175,191,235,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,6804594361748,0,49109380161434,[(171, 25178063694),(47, 12630275609586)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1477219629198,0,11817757033584,[(175, 37291623127850),(63, 14735321544517)],[191,255]⟩]) (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨29,5331571076499,0,42648372268043,[(171, 8863317775188),(107, 12630275609586)],[235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,5327374732550,0,42618997860400,[(235, 29374407643),(175, 10340537404386),(111, 14735321544517)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(239, 42618997860400),(191, 11817757033584),(127, 16840367479448)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,171,175,191,235,239]⟩
def initial : Sparse.Cells := [(31, 244, 771415164307547),(30, 79, -2677574747890089),(29, 14, -490251291230337),(28, 60, -593990337727494),(27, 23, -973941703432900),(26, 5, -212910029281104),(25, 105, -1801224588403550),(24, 42, -2070508860104446),(23, 9, -435330331311447),(22, 26, -275010029288807),(21, 15, -617743533643845),(20, 3, -106298612737091),(19, 4, -164791579446358),(18, 1, -36431671811659),(17, 37, -1022962863382273),(16, 8, -237412402158703),(15, 18, -988502525442814),(14, 5, -265536177654379),(13, 5, -265536177654379),(12, 2, -102870618538396),(11, 11, -234226717101530),(10, 3, -73610794112579),(9, 8, -373773857450186),(8, 2, -81701483334812),(7, 3, -137539290903179),(6, 1, -40863330699253),(5, 3, -137539290903179),(4, 1, -40863330699253),(3, 2, -90290699056198),(2, 1, -40871723387151),(1, 1, -40871723387151),(0, 1, -40875919731100)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,15,[]⟩,⟨3,14,[]⟩,⟨5,14,[]⟩,⟨7,11,[]⟩,⟨9,12,[]⟩,⟨11,8,[]⟩,⟨13,8,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,18,[15]⟩,⟨31,6,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨73,5,[]⟩,⟨75,3,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨235,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04269

namespace NOTTKernel.R04269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04269

namespace NOTTKernel.R04269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04269

namespace NOTTKernel.R04269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04269

namespace NOTTKernel.R04269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04269

namespace NOTTKernel.R04269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04269

namespace NOTTKernel.R04269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04269

namespace NOTTKernel.R04269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,9,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04269
