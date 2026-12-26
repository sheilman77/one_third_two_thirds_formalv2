import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,127,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037913918544,[],[[49033340785090000,7,7,8],[50966659214910000000,32,8,100,997,9970,5],[42126576160000000,1,0],[42126576160000000,1,1],[42126576160000000,1,2],[42126576160000000,1,3],[42126576160000000,1,4],[42126576160000000,1,5],[42126576160000000,1,6],[42126576160000000,1,7],[42126576160000000,1,8]]⟩
def wire : List Int := (([9,7,-47378617043881,25,0,0,0,5134579840034,0,0,1,1,0,5130367182418,0,1,0,4212657616,2,1,0,5130367182418,0,1,0,4212657616,3,2,1,5126154524802,0,2,2,8425315232,1,8425315232,5,2,1,5126154524802,0,1,1,8425315232,7,3,1,6340665552400] ++ [0,2,5,-3643533082794,3,-3643533082794,11,3,1,5121941867186,0,1,3,12637972848,15,4,1,6336452894784,0,2,11,-4858044110392,7,16850630464,21,3,1,5121941867186,0,1,5,12637972848,23,4,1,6336452894784,0,2,21,-4858044110392,7,16850630464,31,5,1,6332240237168,0,2]) ++ ([23,21063288080,15,21063288080,47,5,1,6332240237168,0,1,15,21063288080,63,6,1,6328027579552,0,2,47,25275945696,31,25275945696,95,6,1,6328027579552,0,1,31,25275945696,127,7,1,6323814921936,0,2,95,29488603312,63,29488603312,255,8,1,197544500598,0,1,127,49010163370704] ++ ([263,4,1,6143121051802,0,1,7,790178002392,271,5,1,6138908394186,0,2,263,21063288080,15,987722502990,279,5,1,6138908394186,0,2,263,21063288080,23,987722502990,287,6,1,6134695736570,0,3,279,25275945696,271,25275945696,31,1185267003588,303,6,1,6134695736570,0,2,271,25275945696] ++ [47,1185267003588,319,7,1,6130483078954,0,3,303,29488603312,287,29488603312,63,1382811504186,351,7,1,6130483078954,0,2,287,29488603312,95,1382811504186,383,8,1,6126270421338,0,3,351,33701260928,319,33701260928,127,1580356004784,511,9,1,0,0,2,383,55136433792042,255,1777900505382])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255,263,271,279,287,303,319,351,383,511],25,511,-47378617043881,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5134579840034,0,46031123548478,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩] [⟨1,5130367182418,0,46026910890862,[(0, 4212657616)],[1,3,5,7,11,15,21,23,31,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩]) (HAppend.hAppend [⟨2,5130367182418,0,46026910890862,[(0, 4212657616)],[2,3,7,11,15,23,31,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩] (HAppend.hAppend [⟨3,5126154524802,0,46018485575630,[(2, 8425315232),(1, 8425315232)],[3,7,11,15,23,31,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5126154524802,0,46018485575630,[(1, 8425315232)],[5,7,15,21,23,31,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6340665552400,0,50880742343638,[(5, -3643533082794),(3, -3643533082794)],[7,15,23,31,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,5121941867186,0,46005847602782,[(3, 12637972848)],[11,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6336452894784,0,50863891713174,[(11, -4858044110392),(7, 16850630464)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5121941867186,0,46005847602782,[(5, 12637972848)],[21,23,31,63,95,127,255,279,287,319,351,383,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6336452894784,0,50863891713174,[(21, -4858044110392),(7, 16850630464)],[23,31,63,95,127,255,279,287,319,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,6332240237168,0,50842828425094,[(23, 21063288080),(15, 21063288080)],[31,63,95,127,255,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6332240237168,0,50842828425094,[(15, 21063288080)],[47,63,127,255,303,319,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,6328027579552,0,50817552479398,[(47, 25275945696),(31, 25275945696)],[63,127,255,319,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6328027579552,0,50817552479398,[(31, 25275945696)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,6323814921936,0,50788063876086,[(95, 29488603312),(63, 29488603312)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,197544500598,0,1777900505382,[(127, 49010163370704)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,6143121051802,0,55245962890058,[(7, 790178002392)],[263,271,279,287,303,319,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,6138908394186,0,55224899601978,[(263, 21063288080),(15, 987722502990)],[271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,6138908394186,0,55224899601978,[(263, 21063288080),(23, 987722502990)],[279,287,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,6134695736570,0,55199623656282,[(279, 25275945696),(271, 25275945696),(31, 1185267003588)],[287,319,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,6134695736570,0,55199623656282,[(271, 25275945696),(47, 1185267003588)],[303,319,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6130483078954,0,55170135052970,[(303, 29488603312),(287, 29488603312),(63, 1382811504186)],[319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,6130483078954,0,55170135052970,[(287, 29488603312),(95, 1382811504186)],[351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,6126270421338,0,55136433792042,[(351, 33701260928),(319, 33701260928),(127, 1580356004784)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨24,0,0,0,[(383, 55136433792042),(255, 1777900505382)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,255,263,271,279,287,303,319,351,383]⟩
def initial : Sparse.Cells := [(24, 130, 530604945875614),(23, 107, -5356281974756821),(22, 33, -1655264302019349),(21, 51, -2559359802499419),(20, 13, -654223851025693),(19, 24, -1206244260374586),(18, 7, -351833292356771),(17, 8, -403056955062358),(16, 3, -150658002454305),(15, 23, -53603206739845),(14, 23, -1180836964266037),(13, 9, -462173071661925),(12, 14, -719342130480288),(11, 5, -257295438546843),(10, 9, -462400555173189),(9, 4, -205189369778666),(8, 1, -47353341098185),(7, 5, -257400754987243),(6, 2, -94706682196370),(5, 3, -153028536461481),(4, 1, -47365979071033),(3, 2, -94731958142066),(2, 1, -47374404386265),(1, 1, -47374404386265),(0, 1, -47378617043881)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,2,[1]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09578

namespace NOTTKernel.R09578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09578

namespace NOTTKernel.R09578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09578

namespace NOTTKernel.R09578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09578

namespace NOTTKernel.R09578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09578

namespace NOTTKernel.R09578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09578

namespace NOTTKernel.R09578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,127,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09578
