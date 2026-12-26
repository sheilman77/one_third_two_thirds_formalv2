import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,9,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014174035080,[],[[46683371192290000,7,4,5],[6650975159270000000,1,6],[30166665313220000000,1,7],[1653442342292000000000,5,5,7],[17717543850000000,1,0],[17717543850000000,1,1],[17717543850000000,1,2],[17717543850000000,1,3],[17717543850000000,1,4],[17717543850000000,1,5]]⟩
def wire : List Int := (([8,2,-32292621822934,28,0,0,0,3692394573558,0,0,1,1,0,3690622819173,0,1,0,1771754385,2,1,1,3690622819173,0,1,0,1771754385,3,2,1,6502608598065,0,2,2,-5623971557784,1,-5623971557784,5,2,1,3688851064788,0,1,1,3543508770,7,3,1,6500836843680] ++ ([0,2,5,-8435957336676,3,5315263155,9,2,1,3688851064788,0,1,1,3543508770,11,3,1,6500836843680,0,2,9,-8435957336676,3,5315263155,13,3,1,3687079310403,0,2,9,5315263155,5,5315263155,15,4,1,6499065089295,0,3,13,-11247943115568,11,7087017540,7,7087017540,23,4] ++ [1,670412779082,0,1,7,23321696258392,31,5,1,668641024697,0,2,23,8858771925,15,29152120322990,35,3,1,7862289278325,0,1,3,-4079042040780,39,4,1,7860517523940,0,2,35,7087017540,7,-5438722721040,43,4,1,7860517523940,0,2,35,7087017540,11,-5438722721040,47,5,1,7858745769555])) ++ ([0,3,43,8858771925,39,8858771925,15,-6798403401300,55,5,1,2030093459342,0,2,39,29152120322990,23,-6798403401300,63,6,1,2028321704957,0,3,55,10630526310,47,34982544387588,31,-8158084081560,73,3,1,3023753548861,0,1,9,1995292547781,75,4,1,5835739327753,0,2,73,-11247943115568,11,2660390063708] ++ ([77,4,1,3021981794476,0,2,73,7087017540,13,2660390063708,79,5,1,5833967573368,0,3,77,-14059928894460,75,8858771925,15,3325487579635,95,6,1,3543508770,0,2,79,34982544387588,31,3990585095562,107,5,1,7195420008013,0,2,75,-6798403401300,43,3325487579635,111,6,1,7193648253628,0,3] ++ [107,10630526310,79,-8158084081560,47,3990585095562,127,7,1,1363224189030,0,3,111,40812968452186,95,-9517764761820,63,4655682611489,191,7,1,665097515927,0,1,63,9542569323210,255,8,1,0,0,2,191,5320780127416,127,10905793512240])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,191,255],28,255,-32292621822934,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3692394573558,0,20278526802778,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,191,255]⟩] (HAppend.hAppend [⟨1,3690622819173,0,20276755048393,[(0, 1771754385)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,191,255]⟩] [⟨2,3690622819173,0,23090512581670,[(0, 1771754385)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,191,255]⟩])) (HAppend.hAppend [⟨3,6502608598065,0,28714484139454,[(2, -5623971557784),(1, -5623971557784)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3688851064788,0,20273211539623,[(1, 3543508770)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6500836843680,0,28709168876299,[(5, -8435957336676),(3, 5315263155)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3688851064788,0,23288106316559,[(1, 3543508770)],[9,11,13,15,31,43,47,63,73,75,77,79,95,107,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6500836843680,0,34537821186512,[(9, -8435957336676),(3, 5315263155)],[11,15,31,43,47,63,75,79,95,107,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3687079310403,0,23282791053404,[(9, 5315263155),(5, 5315263155)],[13,15,31,47,63,77,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6499065089295,0,34530734168972,[(13, -11247943115568),(11, 7087017540),(7, 7087017540)],[15,31,47,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,670412779082,0,5387472617907,[(7, 23321696258392)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,668641024697,0,5378613845982,[(23, 8858771925),(15, 29152120322990)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,7862289278325,0,44033187317466,[(3, -4079042040780)],[35,39,43,47,55,63,107,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,7860517523940,0,44026100299926,[(35, 7087017540),(7, -5438722721040)],[39,47,55,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,7860517523940,0,49854752610139,[(35, 7087017540),(11, -5438722721040)],[43,47,63,107,111,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,7858745769555,0,49845893838214,[(43, 8858771925),(39, 8858771925),(15, -6798403401300)],[47,63,111,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,2030093459342,0,14873979976936,[(39, 29152120322990),(23, -6798403401300)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,2028321704957,0,14863349450626,[(55, 10630526310),(47, 34982544387588),(31, -8158084081560)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨18,3023753548861,0,22317731261088,[(9, 1995292547781)],[73,75,77,79,95,107,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,5835739327753,0,36379431909933,[(73, -11247943115568),(11, 2660390063708)],[75,79,95,107,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,3021981794476,0,22310644243548,[(73, 7087017540),(13, 2660390063708)],[77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,5833967573368,0,36370573138008,[(77, -14059928894460),(75, 8858771925),(15, 3325487579635)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,3543508770,0,1388028750420,[(79, 34982544387588),(31, 3990585095562)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨23,7195420008013,0,51729392490736,[(75, -6798403401300),(43, 3325487579635)],[107,111,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,7193648253628,0,51718761964426,[(107, 10630526310),(79, -8158084081560),(47, 3990585095562)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1363224189030,0,10905793512240,[(111, 40812968452186),(95, -9517764761820),(63, 4655682611489)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,665097515927,0,5320780127416,[(63, 9542569323210)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(191, 5320780127416),(127, 10905793512240)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,191]⟩
def initial : Sparse.Cells := [(27, 142, 303618512049438),(26, 37, -186436895811764),(25, 105, -851921775638390),(24, 42, -1811280371686828),(23, 9, -377499237351355),(22, 26, -140072490990613),(21, 15, -575271543942909),(20, 3, -89528129460290),(19, 4, -150101063559253),(18, 1, -30292014011998),(17, 37, -539511960770534),(16, 8, -138043794521662),(15, 18, -808064535626070),(14, 5, -216831998085077),(13, 5, -216831998085077),(12, 2, -83987727334226),(11, 11, -133435548912706),(10, 3, -46577187847635),(9, 8, -320101899964766),(8, 2, -64563982593248),(7, 3, -116542276622811),(6, 1, -32287306559779),(5, 3, -116542276622811),(4, 1, -32287306559779),(3, 2, -75829643252666),(2, 1, -32290850068549),(1, 1, -32290850068549),(0, 1, -32292621822934)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,17,[]⟩,⟨3,16,[]⟩,⟨5,19,[]⟩,⟨7,16,[]⟩,⟨9,12,[]⟩,⟨11,5,[]⟩]
def batchB006 : List Choice := [⟨13,8,[]⟩,⟨15,6,[]⟩,⟨23,15,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨73,5,[]⟩,⟨75,3,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R04272

namespace NOTTKernel.R04272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04272

namespace NOTTKernel.R04272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04272

namespace NOTTKernel.R04272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04272

namespace NOTTKernel.R04272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04272

namespace NOTTKernel.R04272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04272

namespace NOTTKernel.R04272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R04272

namespace NOTTKernel.R04272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,9,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04272
