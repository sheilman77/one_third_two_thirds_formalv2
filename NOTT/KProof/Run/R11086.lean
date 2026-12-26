import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11086
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,7,15,15,31,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1221197472484427555000397,[],[[27785228488291678156898300000,3,5,6,5],[4684297421436023448039670000,7,6,7],[385630364365100000,24,7,1214711769170000,9492800247880647],[8107129142882604779350000000,1,0],[8107129142882604779350000000,1,1],[8107129142882604779350000000,1,2],[8107129142882604779350000000,1,3],[8107129142882604779350000000,1,4],[8107129142882604779350000000,1,5],[8107129142882604779350000000,1,6],[8107129142882604779350000000,1,7]]⟩
def wire : List Int := (([8,0,-26547972570525,17,0,0,1,3909696584089,0,0,1,1,1,3903022466534,0,1,0,6674117555,3,2,1,3896348348979,0,1,1,13348235110,7,3,1,4848158502054,0,1,3,-2855430459225,15,4,1,5054211906781,0,1,7,-824213618908,31,5,1,5047537789226,0,1] ++ [15,33370587775,47,5,1,2547417554246,0,1,15,12533971762675,63,6,1,2540743436691,0,2,47,40044705330,31,15040766115210,95,6,1,2513468470090,0,1,31,15204415914816,127,7,1,6674117555,0,2,95,17547560467745,63,17738485233952,135,4,1,4841484384499,0,1,7,26696470220,143,5]) ++ ([1,5047537789226,0,2,135,-1030267023635,15,33370587775,159,6,1,5040863671671,0,2,143,40044705330,31,40044705330,175,6,1,2540743436691,0,2,143,15040766115210,47,40044705330,191,7,1,2534069319136,0,3,175,46718822885,159,17547560467745,63,46718822885,223,7,1,2506794352535,0,2,159,17738485233952] ++ [95,46718822885,255,8,1,0,0,3,223,20054354820280,191,20272554553088,127,53392940440]))
def view : Image := ⟨[0,1,3,7,15,31,47,63,95,127,135,143,159,175,191,223,255],17,255,-26547972570525,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3909696584089,0,26706272916929,[],[0,1,3,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] [⟨1,3903022466534,0,26699598799374,[(0, 6674117555)],[1,3,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨2,3896348348979,0,26686250564264,[(1, 13348235110)],[3,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨3,4848158502054,0,29541681023489,[(3, -2855430459225)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨4,5054211906781,0,30365894642397,[(7, -824213618908)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨5,5047537789226,0,32805369323001,[(15, 33370587775)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨6,2547417554246,0,17831922879722,[(15, 12533971762675)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,2540743436691,0,17791878174392,[(47, 40044705330),(31, 15040766115210)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,2513468470090,0,17600953408185,[(31, 15204415914816)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,6674117555,0,53392940440,[(95, 17547560467745),(63, 17738485233952)],[127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4841484384499,0,34329772467548,[(7, 26696470220)],[135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5047537789226,0,35360039491183,[(135, -1030267023635),(15, 33370587775)],[143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5040863671671,0,37792840054232,[(143, 40044705330),(31, 40044705330)],[159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,2540743436691,0,20319273375973,[(143, 15040766115210),(47, 40044705330)],[175,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,2534069319136,0,20272554553088,[(175, 46718822885),(159, 17547560467745),(63, 46718822885)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,2506794352535,0,20054354820280,[(159, 17738485233952),(95, 46718822885)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(223, 20054354820280),(191, 20272554553088),(127, 53392940440)],[255]⟩])))))).toArray,[0,1,3,7,15,31,47,63,95,127,135,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(16, 15, 76903579478220),(15, 4, -52322897799607),(14, 8, -118619244970568),(13, 3, -48113220536286),(12, 3, -90615264530946),(11, 2, -60561174938718),(10, 1, -29356684206865),(9, 3, 5287687721251),(8, 1, -14969807793402),(7, 2, -32767035420996),(6, 1, -17673622533318),(5, 1, -30174223708218),(4, 1, -30207594295993),(3, 1, -29383380677085),(2, 1, -26527950217860),(1, 1, -26541298452970),(0, 1, -26547972570525)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R11086

namespace NOTTKernel.R11086
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11086

namespace NOTTKernel.R11086
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11086

namespace NOTTKernel.R11086
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11086

namespace NOTTKernel.R11086
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11086

namespace NOTTKernel.R11086
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R11086

namespace NOTTKernel.R11086
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,7,15,15,31,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11086
