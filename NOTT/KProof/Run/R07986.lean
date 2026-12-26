import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035251285616,[],[[23124010196490000,7,5,6],[37743807363510000,7,6,7],[195660912200000000000,25,7,20,173],[44064107020000000,1,0],[44064107020000000,1,1],[44064107020000000,1,2],[44064107020000000,1,3],[44064107020000000,1,4],[44064107020000000,1,5],[44064107020000000,1,6],[44064107020000000,1,7]]⟩
def wire : List Int := (([8,1,-30455691997570,18,0,0,0,3948469529614,0,0,1,1,1,3944063118912,0,1,0,4406410702,2,1,1,3944063118912,0,1,0,4406410702,3,2,1,4877779040231,0,2,2,-1867431842638,1,-1867431842638,5,2,1,3939656708210,0,1,1,8812821404,7,3,1,4873372629529] ++ [0,2,5,-2801147763957,3,13219232106,15,4,1,4868966218827,0,1,7,17625642808,31,5,1,5439307081559,0,1,15,-2851704313660,63,6,1,2547752377775,0,1,31,17349328222704,95,6,1,3034798622135,0,1,31,14427050756544,127,7,1,143243918351,0,2,95,20240882926488,63,16831559215968]) ++ ([131,3,1,4734535121880,0,1,3,429731755053,135,4,1,4730128711178,0,2,131,17625642808,7,572975673404,143,5,1,4725722300476,0,2,135,22032053510,15,716219591755,159,6,1,5296063163208,0,2,143,-3422045176392,31,859463510106,191,7,1,2404508459424,0,2,159,20240882926488,63,1002707428457] ++ [223,7,1,2891554703784,0,2,159,16831559215968,95,1002707428457,255,8,1,0,0,3,223,23132437630272,191,19236067675392,127,1145951346808]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,131,135,143,159,191,223,255],18,255,-30455691997570,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3948469529614,0,29704831582777,[],[0,1,2,3,5,7,15,31,63,95,127,131,135,143,159,191,223,255]⟩] [⟨1,3944063118912,0,29700425172075,[(0, 4406410702)],[1,3,5,7,15,31,63,95,127,131,135,143,159,191,223,255]⟩]) (HAppend.hAppend [⟨2,3944063118912,0,30638547504096,[(0, 4406410702)],[2,3,7,15,31,63,95,127,131,135,143,159,191,223,255]⟩] [⟨3,4877779040231,0,32505979346734,[(2, -1867431842638),(1, -1867431842638)],[3,7,15,31,63,95,127,131,135,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3939656708210,0,29691612350671,[(1, 8812821404)],[5,7,15,31,63,95,127,135,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4873372629529,0,32492760114628,[(5, -2801147763957),(3, 13219232106)],[7,15,31,63,95,127,135,143,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4868966218827,0,32475134471820,[(7, 17625642808)],[15,31,63,95,127,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5439307081559,0,35326838785480,[(15, -2851704313660)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,2547752377775,0,17977510562776,[(31, 17349328222704)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,3034798622135,0,21386834273296,[(31, 14427050756544)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,143243918351,0,1145951346808,[(95, 20240882926488),(63, 16831559215968)],[127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,4734535121880,0,36094563121806,[(3, 429731755053)],[131,135,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,4730128711178,0,36076937478998,[(131, 17625642808),(7, 572975673404)],[135,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4725722300476,0,36054905425488,[(135, 22032053510),(15, 716219591755)],[143,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,5296063163208,0,39476950601880,[(143, -3422045176392),(31, 859463510106)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,2404508459424,0,19236067675392,[(159, 20240882926488),(63, 1002707428457)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,2891554703784,0,23132437630272,[(159, 16831559215968),(95, 1002707428457)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(223, 23132437630272),(191, 19236067675392),(127, 1145951346808)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,63,95,127,131,135,143,159,191,223]⟩
def initial : Sparse.Cells := [(17, 34, 117143769577898),(16, 14, -261496581744002),(15, 14, -215227188529802),(14, 11, -386576154737876),(13, 8, -255421330920281),(12, 5, -159878409967299),(11, 2, -63777971348906),(10, 6, -6167242508442),(9, 3, -63075700667145),(8, 3, -54308868268665),(7, 3, -106356852936777),(6, 3, -97801739995797),(5, 3, -97854616924221),(4, 1, -30442472765464),(3, 2, -64637434859012),(2, 1, -30451285586868),(1, 1, -30451285586868),(0, 1, -30455691997570)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07986

namespace NOTTKernel.R07986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07986

namespace NOTTKernel.R07986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07986

namespace NOTTKernel.R07986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07986

namespace NOTTKernel.R07986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07986

namespace NOTTKernel.R07986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07986

namespace NOTTKernel.R07986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07986
