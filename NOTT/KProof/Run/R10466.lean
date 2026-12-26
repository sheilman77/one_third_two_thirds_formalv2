import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,31,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10073904793705,[],[[50000000000000000,7,6,7],[553732857143000000000,5,7,8],[22231335714285000000,32,8,200,1849,9245,3],[82116437450000000,1,0],[82116437450000000,1,1],[82116437450000000,1,2],[82116437450000000,1,3],[82116437450000000,1,4],[82116437450000000,1,5],[82116437450000000,1,6],[82116437450000000,1,7],[82116437450000000,1,8]]⟩
def wire : List Int := (([9,7,-39910024233751,18,0,0,0,4520171936562,0,0,1,1,0,4511960292817,0,1,0,8211643745,2,1,0,4511960292817,0,1,0,8211643745,3,2,1,4503748649072,0,2,2,16423287490,1,16423287490,5,2,1,4503748649072,0,1,1,16423287490,7,3,1,4495537005327] ++ [0,2,5,24634931235,3,24634931235,15,4,1,4487325361582,0,1,7,32846574980,23,4,1,4487325361582,0,1,7,32846574980,31,5,1,6275596574980,0,2,23,-8941356066990,15,-8941356066990,47,5,1,4479113717837,0,1,15,41058218725,63,6,1,6267384931235,0,2,47,-10729627280388]) ++ ([31,49269862470,127,7,1,16423287490,0,1,63,43756731506215,159,6,1,10159919216949,0,1,31,-23305935851814,191,7,1,10151707573204,0,2,159,57481506215,63,-27190258493783,255,8,1,3900745929459,0,2,191,50007693149960,127,-31074581135752,415,7,1,6259173287490,0,1,159,27305221506213,447,8] ++ [1,6250961643745,0,2,415,65693149960,191,31205967435672,511,9,1,0,0,2,447,56258654793705,255,35106713365131]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,415,447,511],18,511,-39910024233751,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4520171936562,0,37182411111381,[],[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,415,447,511]⟩] [⟨1,4511960292817,0,37174199467636,[(0, 8211643745)],[1,3,5,7,15,23,31,47,63,127,159,191,255,415,447,511]⟩]) (HAppend.hAppend [⟨2,4511960292817,0,37174199467636,[(0, 8211643745)],[2,3,7,15,23,31,47,63,127,159,191,255,415,447,511]⟩] [⟨3,4503748649072,0,37157776180146,[(2, 16423287490),(1, 16423287490)],[3,7,15,23,31,47,63,127,159,191,255,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4503748649072,0,37157776180146,[(1, 16423287490)],[5,7,15,23,31,47,63,127,159,191,255,415,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4495537005327,0,37133141248911,[(5, 24634931235),(3, 24634931235)],[7,15,23,31,47,63,127,159,191,255,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4487325361582,0,37100294673931,[(7, 32846574980)],[15,31,47,63,127,159,191,255,415,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4487325361582,0,38896777531074,[(7, 32846574980)],[23,31,63,127,159,191,255,415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6275596574980,0,47838133598064,[(23, -8941356066990),(15, -8941356066990)],[31,63,127,159,191,255,415,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,4479113717837,0,37059236455206,[(15, 41058218725)],[47,63,127,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6267384931235,0,47788863735594,[(47, -10729627280388),(31, 49269862470)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,16423287490,0,4032132229379,[(63, 43756731506215)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,10159919216949,0,83629569449878,[(31, -23305935851814)],[159,191,255,415,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,10151707573204,0,85114406515091,[(159, 57481506215),(63, -27190258493783)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,3900745929459,0,35106713365131,[(191, 50007693149960),(127, -31074581135752)],[255,511]⟩]) (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨15,6259173287490,0,56324347943665,[(159, 27305221506213)],[415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,6250961643745,0,56258654793705,[(415, 65693149960),(191, 31205967435672)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(447, 56258654793705),(255, 35106713365131)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,127,159,191,255,415,447]⟩
def initial : Sparse.Cells := [(17, 45, 402865968064776),(16, 21, -920824229094717),(15, 6, -268619869253352),(14, 24, -700302674271456),(13, 15, -1120688030276205),(12, 6, -432451198290630),(11, 9, -50058811022883),(10, 9, -443869394578818),(9, 3, -119360548732728),(8, 6, -292615583179746),(7, 3, -119483723388903),(6, 3, -119483723388903),(5, 3, -119582263113843),(4, 1, -39885389302516),(3, 2, -79770778605032),(2, 1, -39901812590006),(1, 1, -39901812590006),(0, 1, -39910024233751)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10466

namespace NOTTKernel.R10466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10466

namespace NOTTKernel.R10466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10466

namespace NOTTKernel.R10466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10466

namespace NOTTKernel.R10466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10466

namespace NOTTKernel.R10466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10466

namespace NOTTKernel.R10466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,31,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10466
