import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,255],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10045597050982,[],[[50000000000000000,7,6,7],[2250241787891000000000,5,7,8],[2749758212109000000,27,9418],[50663389980000000,1,0],[50663389980000000,1,1],[50663389980000000,1,2],[50663389980000000,1,3],[50663389980000000,1,4],[50663389980000000,1,5],[50663389980000000,1,6],[50663389980000000,1,7],[50663389980000000,1,8]]⟩
def wire : List Int := (([9,6,-24521470095934,25,0,0,0,2795355263091,-16498549272654,0,1,1,0,2790288924093,-16498549272654,1,0,5066338998,2,1,1,2790288924093,0,1,0,5066338998,3,2,1,2785222585095,0,2,2,10132677996,1,10132677996,5,2,1,2785222585095,-16498549272654,1,1,10132677996,7,3,1,2780156246097] ++ [0,2,5,15199016994,3,15199016994,9,2,1,2785222585095,-16498549272654,1,1,10132677996,11,3,1,2780156246097,0,2,9,15199016994,3,15199016994,13,3,1,2780156246097,-16498549272654,2,9,15199016994,5,15199016994,15,4,1,2775089907099,0,3,13,20265355992,11,20265355992,7,20265355992,23,4]) ++ ([1,6268081694990,0,1,7,-13951701795572,31,5,1,6263015355992,0,2,23,25331694990,15,-17439627244465,39,4,1,2775089907099,0,1,7,20265355992,47,5,1,2770023568101,0,2,39,25331694990,15,25331694990,55,5,1,6263015355992,0,2,39,-17439627244465,23,25331694990,63,6,1,6257949016994] ++ ([0,3,55,30398033988,47,-20927552693358,31,30398033988,95,6,1,15199016994,0,1,31,37486898033988,127,7,1,10132677996,0,2,95,35464372986,63,43734714372986,151,5,1,6762531780210,0,1,23,-2472250426100,159,6,1,6757465441212,0,2,151,30398033988,31,-2966700511320,183,6,1,6757465441212] ++ [0,2,151,30398033988,55,-2966700511320,191,7,1,6752399102214,0,3,183,35464372986,159,35464372986,63,-3461150596540,223,7,1,509649102214,0,2,159,43734714372986,95,-3461150596540,255,8,1,504582763216,0,3,223,40530711984,191,49982530711984,127,-3955600681760,511,9,1,0,0,1,255,4541244868944])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511],25,511,-24521470095934,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2795355263091,-16498549272654,20719042739673,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩] [⟨1,2790288924093,-16498549272654,20713976400675,[(0, 5066338998)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,2790288924093,0,20713976400675,[(0, 5066338998)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩] (HAppend.hAppend [⟨3,2785222585095,0,20703843722679,[(2, 10132677996),(1, 10132677996)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2785222585095,-16498549272654,20703843722679,[(1, 10132677996)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2780156246097,0,20688644705685,[(5, 15199016994),(3, 15199016994)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2785222585095,-16498549272654,20703843722679,[(1, 10132677996)],[9,11,13,15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2780156246097,0,20688644705685,[(9, 15199016994),(3, 15199016994)],[11,15,31,47,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2780156246097,-16498549272654,20688644705685,[(9, 15199016994),(5, 15199016994)],[13,15,31,47,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2775089907099,0,20668379349693,[(13, 20265355992),(11, 20265355992),(7, 20265355992)],[15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,6268081694990,0,38133338289148,[(7, -13951701795572)],[23,31,55,63,95,127,151,159,183,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6263015355992,0,38108006594158,[(23, 25331694990),(15, -17439627244465)],[31,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,2775089907099,0,23418137561802,[(7, 20265355992)],[39,47,55,63,127,183,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2770023568101,0,23392805866812,[(39, 25331694990),(15, 25331694990)],[47,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,6263015355992,0,44350756594158,[(39, -17439627244465),(23, 25331694990)],[55,63,127,183,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6257949016994,0,44320358560170,[(55, 30398033988),(47, -20927552693358),(31, 30398033988)],[63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,15199016994,0,621108560170,[(31, 37486898033988)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨17,10132677996,0,585644187184,[(95, 35464372986),(63, 43734714372986)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,6762531780210,0,48346887987902,[(23, -2472250426100)],[151,159,183,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,6757465441212,0,48316489953914,[(151, 30398033988),(31, -2966700511320)],[159,191,223,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨20,6757465441212,0,54559239953914,[(151, 30398033988),(55, -2966700511320)],[183,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,6752399102214,0,54523775580928,[(183, 35464372986),(159, 35464372986),(63, -3461150596540)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,509649102214,0,4581775580928,[(159, 43734714372986),(95, -3461150596540)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,504582763216,0,4541244868944,[(223, 40530711984),(191, 49982530711984),(127, -3955600681760)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨24,0,0,0,[(255, 4541244868944)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩
def initial : Sparse.Cells := [(24, 115, 571519742815055),(23, 115, 49276582886495),(22, 25, -69789957521550),(21, 51, -2273463593343962),(20, 9, -381437710155651),(19, 14, -605823382464346),(18, 3, -122745072850854),(17, 39, -3323773770137),(16, 11, -38179919717068),(15, 28, -1190105964599523),(14, 6, -240983628338841),(13, 11, -268900225120604),(12, 3, -73412420117862),(11, 11, -450535798090936),(10, 3, -115328321572554),(9, 8, -195766453647632),(8, 2, -81979242669200),(7, 3, -73473216185838),(6, 1, -41004820351594),(5, 3, -73473216185838),(4, 1, -41004820351594),(3, 2, -49012542157880),(2, 1, -24516403756936),(1, 1, -41014953029590),(0, 1, -41020019368588)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,17,[]⟩,⟨7,2,[]⟩,⟨9,18,[]⟩,⟨11,6,[]⟩,⟨13,8,[]⟩,⟨15,5,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,5,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06152

namespace NOTTKernel.R06152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06152

namespace NOTTKernel.R06152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06152

namespace NOTTKernel.R06152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06152

namespace NOTTKernel.R06152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06152

namespace NOTTKernel.R06152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06152

namespace NOTTKernel.R06152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,255],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06152
