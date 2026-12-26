import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021590355967,[],[[75562072721250000,2,1,2],[23549296766840000,7,5,6],[1708417205403000000000,5,6,7],[1889449596103000,12,4,6],[126798103369200000000,25,7,20,173],[26987944960000000,1,0],[26987944960000000,1,1],[26987944960000000,1,2],[26987944960000000,1,3],[26987944960000000,1,4],[26987944960000000,1,5],[26987944960000000,1,6],[26987944960000000,1,7]]⟩
def wire : List Int := (([8,1,-17695257005553,18,0,0,0,2557552423351,0,0,1,1,1,2554853628855,0,1,0,2698794496,2,1,1,1043612174430,0,1,0,1513940248921,3,2,1,1040913379934,0,2,2,5397588992,1,3027880497842,5,2,1,4063396288784,0,1,1,-3017085319858,7,3,1,2549456039863] ++ [0,2,5,4541820746763,3,-4525627979787,15,4,1,4840492221910,0,1,7,-9164144728188,21,3,1,2171247898185,0,1,5,5676445171797,23,4,1,657307649264,0,2,21,6055760995684,7,7568593562396,31,5,1,2948343831311,0,2,23,-11455180910235,15,9460741952995,47,5,1,1897545979591,0,1]) ++ ([15,14714731211595,63,6,1,5397588992,0,2,47,11352890343594,31,17657677453914,79,5,1,5665338289395,0,1,15,-4124230337425,95,6,1,3773189898796,0,2,79,11352890343594,31,-4949076404910,111,6,1,2722392047076,0,2,79,17657677453914,47,-4949076404910,127,7,1,830243656477,0,3,111,13245038734193] ++ [95,20600623696233,63,-5773922472395,239,7,1,1892148390599,0,1,111,5811705595339,255,8,1,0,0,2,239,15137187124792,127,6641949251816]))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,239,255],18,255,-17695257005553,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2557552423351,0,11632826743622,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,239,255]⟩] [⟨1,2554853628855,0,13141369403551,[(0, 2698794496)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,1043612174430,0,10118886494701,[(0, 1513940248921)],[2,3,7,15,23,31,47,63,79,95,111,127,239,255]⟩] [⟨3,1040913379934,0,10113488905709,[(2, 5397588992),(1, 3027880497842)],[3,7,15,23,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4063396288784,0,18802729490581,[(1, -3017085319858)],[5,7,15,21,23,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2549456039863,0,14639116885496,[(5, 4541820746763),(3, -4525627979787)],[7,15,23,31,47,63,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4840492221910,0,26935648334610,[(7, -9164144728188)],[15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,2171247898185,0,13126284318784,[(5, 5676445171797)],[21,23,31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,657307649264,0,7070523323100,[(21, 6055760995684),(7, 7568593562396)],[23,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,2948343831311,0,18525704233335,[(23, -11455180910235),(15, 9460741952995)],[31,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1897545979591,0,12220917123015,[(15, 14714731211595)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5397588992,0,868026779421,[(47, 11352890343594),(31, 17657677453914)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5665338289395,0,37544665439923,[(15, -4124230337425)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3773189898796,0,27242572948049,[(79, 11352890343594),(31, -4949076404910)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,2722392047076,0,19886987986009,[(79, 17657677453914),(47, -4949076404910)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,830243656477,0,6641949251816,[(111, 13245038734193),(95, 20600623696233),(63, -5773922472395)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨16,1892148390599,0,15137187124792,[(111, 5811705595339)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,0,0,0,[(239, 15137187124792),(127, 6641949251816)],[255]⟩])))))).toArray,[1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(17, 32, 66808406438962),(16, 6, -62336680276734),(15, 26, -134368716580272),(14, 6, -97206913848768),(13, 10, -239831604516935),(12, 3, -95924800821420),(11, 10, -25067442858107),(10, 3, -39407916174360),(9, 7, -143321939891927),(8, 4, -42331332300827),(7, 1, -15033198359118),(6, 3, -83552109809145),(5, 3, -56059675624581),(4, 1, -20709643530915),(3, 2, -30840596880855),(2, 1, -16181316756632),(1, 1, -17692558211057),(0, 1, -17695257005553)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,6,[]⟩,⟨2,15,[]⟩,⟨3,6,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07613

namespace NOTTKernel.R07613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07613

namespace NOTTKernel.R07613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07613

namespace NOTTKernel.R07613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07613

namespace NOTTKernel.R07613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07613

namespace NOTTKernel.R07613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07613

namespace NOTTKernel.R07613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07613
