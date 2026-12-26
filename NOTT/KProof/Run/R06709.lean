import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,1,5,39],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009445007704,[],[[178908488154600000,0,4,5],[19175309854900000,4,2,3],[26237313850100000,7,3,4],[280063879309300000,4,4,5],[25961411286160000000,1,6],[13492868150000000,1,0],[13492868150000000,1,1],[13492868150000000,1,2],[13492868150000000,1,3],[13492868150000000,1,4],[13492868150000000,1,5]]⟩
def wire : List Int := (([7,3,-20302265356161,24,0,0,0,2604236849502,0,0,1,1,1,3472862128144,0,1,0,-868625278642,2,1,1,2602887562687,0,1,0,1349286815,3,2,1,3485472466904,0,2,2,-1765169808434,1,-25220677520,5,2,1,3469686621344,0,1,1,6351013600,7,3,1,3482296960104] ++ [0,2,5,-37831016280,3,9526520400,11,3,1,386056832310,0,1,3,9298246903782,15,4,1,382881325510,0,2,11,12702027200,7,12397662538376,17,2,1,3090718929109,0,1,1,764286398070,19,3,1,3103329267869,0,2,17,-37831016280,3,1146429597105,21,3,1,3087543422309,0,2]) ++ ([17,9526520400,5,1146429597105,23,4,1,3100153761069,0,3,21,-50441355040,19,12702027200,7,1528572796140,27,4,1,3913633275,0,2,19,12397662538376,11,1528572796140,31,5,1,738126475,0,3,27,15877534000,23,15497078172970,15,1910715995175,37,3,1,6065089623485,0,1,5,-5997124124877,39,4] ++ ([1,6077699962245,0,2,37,-50441355040,7,-8592527127018,47,5,1,2978284327651,0,2,39,15497078172970,15,-11187930129159,53,4,1,5682946424450,0,2,37,1528572796140,21,-10381612008564,55,5,1,5695556763210,0,3,53,-63051693800,39,1910715995175,23,-12977015010705,63,6,1,2596141128616,0,3,55,18596493807564] ++ [47,2292859194210,31,-15572418012846,103,5,1,3481558833629,0,1,39,12980705643080,111,6,1,382143199035,0,2,103,18596493807564,47,15576846771696,119,6,1,3099415634594,0,2,103,2292859194210,55,15576846771696,127,7,1,0,0,3,119,21695909442158,111,2675002393245,63,18172987900312])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,103,111,119,127],24,127,-20302265356161,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2604236849502,0,11679446599769,[],[0,1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,103,111,119,127]⟩] [⟨1,3472862128144,0,13418046443868,[(0, -868625278642)],[1,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,2602887562687,0,11678097312954,[(0, 1349286815)],[2,3,7,11,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend [⟨3,3485472466904,0,13443267121388,[(2, -1765169808434),(1, -25220677520)],[3,7,11,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3469686621344,0,16871117404737,[(1, 6351013600)],[5,7,15,21,23,31,37,39,47,53,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3482296960104,0,16908948421017,[(5, -37831016280),(3, 9526520400)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,386056832310,0,4145020217606,[(3, 9298246903782)],[11,15,27,31,47,63,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,382881325510,0,4511285882641,[(11, 12702027200),(7, 12397662538376)],[15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3090718929109,0,14976278943562,[(1, 764286398070)],[17,19,21,23,27,31,53,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3103329267869,0,15014109959842,[(17, -37831016280),(3, 1146429597105)],[19,23,27,31,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,3087543422309,0,18047206705396,[(17, 9526520400),(5, 1146429597105)],[21,23,31,53,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,3100153761069,0,18097648060436,[(21, -50441355040),(19, 12702027200),(7, 1528572796140)],[23,31,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3913633275,0,2616447421466,[(19, 12397662538376),(11, 1528572796140)],[27,31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,738126475,0,2600569887466,[(27, 15877534000),(23, 15497078172970),(15, 1910715995175)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,6065089623485,0,33698485982871,[(5, -5997124124877)],[37,39,47,53,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,6077699962245,0,33748927337911,[(37, -50441355040),(7, -8592527127018)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2978284327651,0,18251849164941,[(39, 15497078172970),(15, -11187930129159)],[47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,5682946424450,0,36706430014076,[(37, 1528572796140),(21, -10381612008564)],[53,55,63,119,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,5695556763210,0,36769481707876,[(53, -63051693800),(39, 1910715995175),(23, -12977015010705)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,2596141128616,0,18172987900312,[(55, 18596493807564),(47, 2292859194210),(31, -15572418012846)],[63,127]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨20,3481558833629,0,21271496200809,[(39, 12980705643080)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,382143199035,0,2675002393245,[(103, 18596493807564),(47, 15576846771696)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,3099415634594,0,21695909442158,[(103, 2292859194210),(55, 15576846771696)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(119, 21695909442158),(111, 2675002393245),(63, 18172987900312)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,17,19,21,23,27,31,37,39,47,53,55,63,103,111,119]⟩
def initial : Sparse.Cells := [(23, 74, 178775254377243),(22, 19, -285048889523342),(21, 13, -14214148243792),(20, 4, -65512378696640),(19, 42, -732224510181914),(18, 15, -462360649178982),(17, 3, -86811502707499),(16, 9, -163279365722672),(15, 4, -117435201268960),(14, 1, -27161663746080),(13, 18, -125864110910382),(12, 5, -45829343424037),(11, 8, -161751534016183),(10, 2, -40415187740431),(9, 3, -61413773248906),(8, 1, -20406604236733),(7, 5, -51892826499797),(6, 2, -24665703382539),(5, 3, -64445514786786),(4, 1, -21164539621203),(3, 2, -43262197190103),(2, 1, -20300916069346),(1, 1, -21170890634803),(0, 1, -20302265356161)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,52,[]⟩]
def batchB001 : List Choice := [⟨2,62,[]⟩]
def batchB002 : List Choice := [⟨3,40,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨11,20,[]⟩,⟨15,4,[]⟩,⟨17,8,[]⟩]
def batchB008 : List Choice := [⟨19,6,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨27,4,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R06709

namespace NOTTKernel.R06709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06709

namespace NOTTKernel.R06709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06709

namespace NOTTKernel.R06709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06709

namespace NOTTKernel.R06709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06709

namespace NOTTKernel.R06709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06709

namespace NOTTKernel.R06709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06709

namespace NOTTKernel.R06709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06709

namespace NOTTKernel.R06709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB008))
end NOTTKernel.R06709

namespace NOTTKernel.R06709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,1,5,39],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06709
