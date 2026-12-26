import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,63,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010705598828,[],[[429465613853600000,0,4,5],[65845245013600000,2,4,5],[109710974029800000,2,6,7],[877314580323000000000,5,7,8],[13169049002720000000,32,8,100,953,9530,5],[11895109810000000,1,0],[11895109810000000,1,1],[11895109810000000,1,2],[11895109810000000,1,3],[11895109810000000,1,4],[11895109810000000,1,5],[11895109810000000,1,6],[11895109810000000,1,7],[11895109810000000,1,8]]⟩
def wire : List Int := (([9,7,-11717649251841,18,0,0,0,1327610499101,0,0,1,1,0,1326420988120,0,1,0,1189510981,2,1,0,1326420988120,0,1,0,1189510981,3,2,1,1325231477139,0,2,2,2379021962,1,2379021962,5,2,1,1325231477139,0,1,1,2379021962,7,3,1,1324041966158] ++ [0,2,5,3568532943,3,3568532943,11,3,1,1324041966158,0,1,3,3568532943,15,4,1,1322852455177,0,2,11,4758043924,7,4758043924,21,3,1,7137065886,0,1,5,3954283233759,23,4,1,5947554905,0,2,21,4758043924,7,5272377645012,31,5,1,4758043924,0,2]) ++ ([23,5947554905,15,6590472056265,47,5,1,2638567844468,0,1,15,-2283920807919,63,6,1,2197788013538,0,2,47,2644678985580,31,-13158179817684,111,6,1,443158852891,0,1,47,13172453949462,127,7,1,2379021961,0,2,111,3085458816510,63,15367862941039,191,7,1,2636188822507,0,1,63,-3068805662783] ++ [255,8,1,440779830930,0,2,191,17563271932616,127,-3507206471752,511,9,1,0,0,1,255,3967018478370]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255,511],18,511,-11717649251841,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1327610499101,0,6638052495504,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255,511]⟩] [⟨1,1326420988120,0,6636862984523,[(0, 1189510981)],[1,3,5,7,11,15,21,23,31,47,63,111,127,191,255,511]⟩]) (HAppend.hAppend [⟨2,1326420988120,0,7953767884795,[(0, 1189510981)],[2,3,7,11,15,23,31,47,63,111,127,191,255,511]⟩] [⟨3,1325231477139,0,7951388862833,[(2, 2379021962),(1, 2379021962)],[3,7,11,15,23,31,47,63,111,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1325231477139,0,6634483962561,[(1, 2379021962)],[5,7,15,21,23,31,47,63,111,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1324041966158,0,7947820329890,[(5, 3568532943),(3, 3568532943)],[7,15,23,31,47,63,111,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1324041966158,0,9264725230162,[(3, 3568532943)],[11,15,31,47,63,111,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1322852455177,0,9259967186238,[(11, 4758043924),(7, 4758043924)],[15,31,47,63,111,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,7137065886,0,2680200728802,[(5, 3954283233759)],[21,23,31,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5947554905,0,2675442684878,[(21, 4758043924),(7, 5272377645012)],[23,31,63,127,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4758043924,0,2669495129973,[(23, 5947554905),(15, 6590472056265)],[31,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,2638567844468,0,16717724772590,[(15, -2283920807919)],[47,63,111,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,2197788013538,0,15827674947657,[(47, 2644678985580),(31, -13158179817684)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,443158852891,0,3545270823128,[(47, 13172453949462)],[111,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,2379021961,0,459812006618,[(111, 3085458816510),(63, 15367862941039)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,2636188822507,0,21530290410986,[(63, -3068805662783)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,440779830930,0,3967018478370,[(191, 17563271932616),(127, -3507206471752)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨17,0,0,0,[(255, 3967018478370)],[511]⟩])))))).toArray,[3,5,7,11,15,21,23,31,47,63,111,127,191,255]⟩
def initial : Sparse.Cells := [(17, 33, 38147161946720),(16, 33, -92764447839490),(15, 14, -270733940733222),(14, 19, -1279391199604),(13, 5, -4086105002440),(12, 14, -227770661454260),(11, 5, -69948374749750),(10, 9, -52622063273254),(9, 4, -27069443064044),(8, 1, -7759797485139),(7, 5, -58528770710155),(6, 2, -23421024371910),(5, 3, -35131536557865),(4, 1, -11714080718898),(3, 2, -23428161437796),(2, 1, -11716459740860),(1, 1, -11716459740860),(0, 1, -11717649251841)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,22,[]⟩,⟨5,38,[]⟩,⟨7,12,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩]
def batchB005 : List Choice := [⟨21,26,[]⟩,⟨23,11,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09625

namespace NOTTKernel.R09625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09625

namespace NOTTKernel.R09625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09625

namespace NOTTKernel.R09625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09625

namespace NOTTKernel.R09625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09625

namespace NOTTKernel.R09625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09625

namespace NOTTKernel.R09625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09625

namespace NOTTKernel.R09625
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,63,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09625
