import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,11,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017984095010,[],[[42388621234750000,7,2,3],[76113787652500000,4,4,5],[2147402878700000000000,5,3,5],[142629856065000000000,25,6,20,157],[25691564300000000,1,0],[25691564300000000,1,1],[25691564300000000,1,2],[25691564300000000,1,3],[25691564300000000,1,4],[25691564300000000,1,5],[25691564300000000,1,6]]⟩
def wire : List Int := (([7,4,-20781098724861,16,0,0,0,2870581216307,0,0,1,1,1,6068984119367,0,1,0,-3198402903060,2,1,1,2868012059877,0,1,0,2569156430,3,2,1,6066414962937,0,2,2,-6396805806120,1,5138312860,5,2,1,773983658673,0,1,1,10590000921388,7,3,1,826825339655] ++ [0,2,5,-158525042946,3,15718768869846,9,2,1,6010471329012,0,1,1,117025580710,11,3,1,6063313009994,0,2,9,-158525042946,3,9305858829,13,3,1,715470868318,0,2,9,15885001382082,5,175538371065,15,4,1,823723386712,0,3,13,-433010073576,11,20958358493128,7,12407811772,23,4]) ++ ([1,7707469289,0,1,7,3276471481464,31,5,1,4605516346,0,2,23,15509764715,15,4095589351830,43,4,1,8913873771378,0,1,11,-11402243045536,47,5,1,3674284148096,0,2,43,26197948116410,15,-14252803806920,63,6,1,2855166277730,0,2,47,4914707222196,31,-17103364568304,127,7,1,0] ++ [0,1,63,19986163944110]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,127],16,127,-20781098724861,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2870581216307,0,13407853597367,[],[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,127]⟩] (HAppend.hAppend [⟨1,6068984119367,0,16606256500427,[(0, -3198402903060)],[1,3,5,7,9,11,13,15,23,31,43,47,63,127]⟩] [⟨2,2868012059877,0,15496743685711,[(0, 2569156430)],[2,3,7,11,15,23,31,43,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6066414962937,0,21893549491831,[(2, -6396805806120),(1, 5138312860)],[3,7,11,15,23,31,43,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,773983658673,0,6016255579039,[(1, 10590000921388)],[5,7,13,15,23,31,47,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,826825339655,0,6174780621985,[(5, -158525042946),(3, 15718768869846)],[7,15,23,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,6010471329012,0,22430380036142,[(1, 117025580710)],[9,11,13,15,31,43,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6063313009994,0,27936747220764,[(9, -158525042946),(3, 9305858829)],[11,15,31,43,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,715470868318,0,6545378654060,[(9, 15885001382082),(5, 175538371065)],[13,15,31,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,823723386712,0,6978388727636,[(13, -433010073576),(11, 20958358493128),(7, 12407811772)],[15,31,47,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,7707469289,0,2898309140521,[(7, 3276471481464)],[23,31,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4605516346,0,2882799375806,[(23, 15509764715),(15, 4095589351830)],[31,63,127]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,8913873771378,0,51098819282716,[(11, -11402243045536)],[43,47,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,3674284148096,0,24900871166306,[(43, 26197948116410),(15, -14252803806920)],[47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,2855166277730,0,19986163944110,[(47, 4914707222196),(31, -17103364568304)],[63,127]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,0,0,0,[(63, 19986163944110)],[127]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,43,47,63]⟩
def initial : Sparse.Cells := [(15, 22, 35098578523043),(14, 22, -404597028247377),(13, 11, -212344836299408),(12, 3, -109358817198719),(11, 11, -58176961140781),(10, 3, -23430772255007),(9, 8, -67557432994559),(8, 2, -21191437000597),(7, 3, -75152088062111),(6, 1, -23862476047211),(5, 3, -33260186699399),(4, 1, -13389500706533),(3, 2, -51149698689612),(2, 1, -20778529568431),(1, 1, -23979501627921),(0, 1, -20781098724861)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,19,[]⟩,⟨2,13,[]⟩,⟨3,12,[]⟩]
def batchB003 : List Choice := [⟨5,50,[]⟩,⟨7,18,[]⟩,⟨9,2,[]⟩,⟨11,3,[]⟩,⟨13,8,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩]
def batchB011 : List Choice := [⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB011))⟩
end NOTTKernel.R01241

namespace NOTTKernel.R01241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01241

namespace NOTTKernel.R01241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01241

namespace NOTTKernel.R01241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01241

namespace NOTTKernel.R01241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01241

namespace NOTTKernel.R01241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01241

namespace NOTTKernel.R01241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01241

namespace NOTTKernel.R01241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB011))
end NOTTKernel.R01241

namespace NOTTKernel.R01241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,11,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01241
