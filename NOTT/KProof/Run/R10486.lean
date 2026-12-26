import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10486
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007731313056,[],[[30946062121160000,7,6,7],[32336175262420000,7,7,8],[18358881308210000000,32,8,200,1849,9245,3],[8590347840000000,1,0],[8590347840000000,1,1],[8590347840000000,1,2],[8590347840000000,1,3],[8590347840000000,1,4],[8590347840000000,1,5],[8590347840000000,1,6],[8590347840000000,1,7],[8590347840000000,1,8]]⟩
def wire : List Int := (([9,7,-31886494961491,19,0,0,0,3679507574696,0,0,1,1,0,3678648539912,0,1,0,859034784,2,1,0,3678648539912,0,1,0,859034784,3,2,1,3677789505128,0,2,2,1718069568,1,1718069568,5,2,1,3677789505128,0,1,1,1718069568,7,3,1,3676930470344] ++ [0,2,5,2577104352,3,2577104352,15,4,1,3676071435560,0,1,7,3436139136,23,4,1,3676071435560,0,1,7,3436139136,31,5,1,4478928036924,0,2,23,-4014283006820,15,-4014283006820,47,5,1,3675212400776,0,1,15,4295173920,63,6,1,5247233376162,0,2,47,-9432125852316]) ++ ([31,-4609832035428,127,7,1,1382603755241,0,1,63,27052407346447,191,7,1,4303647391105,0,1,63,6605101895399,255,8,1,439017770184,0,2,191,30917036967368,127,7548687880456,287,6,1,4039910266740,0,1,31,2634106621104,319,7,1,4808215605978,0,2,287,-5378137374666,63,3073124391288,383,8] ++ [1,943585985057,0,2,319,30917036967368,127,3512142161472,447,8,1,3864629620921,0,2,319,7548687880456,191,3512142161472,511,9,1,0,0,3,447,34781666588289,383,8492273865513,255,3951159931656]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,287,319,383,447,511],19,511,-31886494961491,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3679507574696,0,29133014828003,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,287,319,383,447,511]⟩] [⟨1,3678648539912,0,29132155793219,[(0, 859034784)],[1,3,5,7,15,23,31,47,63,127,191,255,287,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,3678648539912,0,29132155793219,[(0, 859034784)],[2,3,7,15,23,31,47,63,127,191,255,287,319,383,447,511]⟩] [⟨3,3677789505128,0,29130437723651,[(2, 1718069568),(1, 1718069568)],[3,7,15,23,31,47,63,127,191,255,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3677789505128,0,29130437723651,[(1, 1718069568)],[5,7,15,23,31,47,63,127,191,255,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3676930470344,0,29127860619299,[(5, 2577104352),(3, 2577104352)],[7,15,23,31,47,63,127,191,255,287,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3676071435560,0,29124424480163,[(7, 3436139136)],[15,31,47,63,127,191,255,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3676071435560,0,29928140116311,[(7, 3436139136)],[23,31,63,127,191,255,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4478928036924,0,33942423123131,[(23, -4014283006820),(15, -4014283006820)],[31,63,127,191,255,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,3675212400776,0,29120129306243,[(15, 4295173920)],[47,63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,5247233376162,0,38552255158559,[(47, -9432125852316),(31, -4609832035428)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,1382603755241,0,11499847812112,[(63, 27052407346447)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4303647391105,0,34868196899024,[(63, 6605101895399)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,439017770184,0,3951159931656,[(191, 30917036967368),(127, 7548687880456)],[255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4039910266740,0,34031173458215,[(31, 2634106621104)],[287,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,4808215605978,0,39409310832881,[(287, -5378137374666),(63, 3073124391288)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,943585985057,0,8492273865513,[(319, 30917036967368),(127, 3512142161472)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,3864629620921,0,34781666588289,[(319, 7548687880456),(191, 3512142161472)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 34781666588289),(383, 8492273865513),(255, 3951159931656)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,191,255,287,319,383,447]⟩
def initial : Sparse.Cells := [(18, 66, 92032246954134),(17, 24, -733732323626997),(16, 24, -199181338263885),(15, 15, -571088514534141),(14, 6, -199548485996202),(13, 18, -84749540816040),(12, 9, -307483406752944),(11, 9, -123457657693512),(10, 9, -366929323811535),(9, 3, -95620828319193),(8, 6, -215353125722826),(7, 3, -95633713840953),(6, 3, -95633713840953),(5, 3, -95644022258361),(4, 1, -31883917857139),(3, 2, -63767835714278),(2, 1, -31885635926707),(1, 1, -31885635926707),(0, 1, -31886494961491)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,3,[2]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10486

namespace NOTTKernel.R10486
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10486

namespace NOTTKernel.R10486
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10486

namespace NOTTKernel.R10486
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10486

namespace NOTTKernel.R10486
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10486

namespace NOTTKernel.R10486
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10486

namespace NOTTKernel.R10486
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10486
