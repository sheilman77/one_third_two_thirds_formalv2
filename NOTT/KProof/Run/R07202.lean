import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,87],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020890088336,[],[[175697255630300000,4,3,4],[165379809257050000,2,5,6],[246771562927800000000,25,7,20,173],[26112610420000000,1,0],[26112610420000000,1,1],[26112610420000000,1,2],[26112610420000000,1,3],[26112610420000000,1,4],[26112610420000000,1,5],[26112610420000000,1,6],[26112610420000000,1,7]]⟩
def wire : List Int := (([8,1,-39932215882580,20,0,0,0,4956321346890,0,0,1,1,1,4953710085848,0,1,0,2611261042,2,1,1,4953710085848,0,1,0,2611261042,3,2,1,5079006426905,0,2,2,-250592682114,1,-250592682114,5,2,1,5079006426905,0,1,1,-250592682114,7,3,1,5204302767962] ++ [0,2,5,-375889023171,3,-375889023171,11,3,1,3191515007462,0,1,3,5662474258329,15,4,1,3316811348519,0,2,11,-501185364228,7,7549965677772,21,3,1,6705460120068,0,1,5,-4879361079489,23,4,1,6830756461125,0,2,21,-501185364228,7,-6505814772652,31,5,1,4943265041682,0,2]) ++ ([23,9437457097215,15,-8132268465815,47,5,1,6603902336,0,1,15,16551037230915,63,6,1,1633057595499,0,2,47,-9758722158978,31,19861244677098,85,4,1,10010445044167,0,1,21,-13219939696396,87,5,1,10135741385224,0,2,85,-626481705285,23,-16524924620495,95,6,1,8248249965781,0,2,87,11324948516658] ++ [31,-19829909544594,127,7,1,4938042519598,0,2,95,23171452123281,63,-23134894468693,215,6,1,5197698865626,0,1,87,29628255117588,223,7,1,3310207446183,0,2,215,13212439936101,95,34566297637186,255,8,1,0,0,2,223,26481659569464,127,39504340156784]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,215,223,255],20,255,-39932215882580,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4956321346890,0,28075068233057,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,215,223,255]⟩] [⟨1,4953710085848,0,28072456972015,[(0, 2611261042)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,4953710085848,0,28072456972015,[(0, 2611261042)],[2,3,7,11,15,23,31,47,63,87,95,127,215,223,255]⟩] [⟨3,5079006426905,0,28323049654129,[(2, -250592682114),(1, -250592682114)],[3,7,11,15,23,31,47,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5079006426905,0,30335837414629,[(1, -250592682114)],[5,7,15,21,23,31,47,63,85,87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5204302767962,0,30711726437800,[(5, -375889023171),(3, -375889023171)],[7,15,23,31,47,63,87,95,127,215,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3191515007462,0,22660575395800,[(3, 5662474258329)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,3316811348519,0,23161760760028,[(11, -501185364228),(7, 7549965677772)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,6705460120068,0,45166962098176,[(5, -4879361079489)],[21,23,31,63,85,87,95,127,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,6830756461125,0,45668147462404,[(21, -501185364228),(7, -6505814772652)],[23,31,63,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4943265041682,0,36230690365189,[(23, 9437457097215),(15, -8132268465815)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6603902336,0,6610723529113,[(15, 16551037230915)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1633057595499,0,16369445688091,[(47, -9758722158978),(31, 19861244677098)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨13,10010445044167,0,68695872917868,[(21, -13219939696396)],[85,87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,10135741385224,0,69322354623153,[(85, -626481705285),(23, -16524924620495)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,8248249965781,0,61047957206650,[(87, 11324948516658),(31, -19829909544594)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,4938042519598,0,39504340156784,[(95, 23171452123281),(63, -23134894468693)],[127,255]⟩] (List.replicate 87 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5197698865626,0,39694099505565,[(87, 29628255117588)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,3310207446183,0,26481659569464,[(215, 13212439936101),(95, 34566297637186)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 26481659569464),(127, 39504340156784)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,215,223]⟩
def initial : Sparse.Cells := [(19, 47, 96485422419669),(18, 19, -405931191506463),(17, 5, -163610849724656),(16, 28, -1106856442283636),(15, 14, -792310708382916),(14, 5, -311752125312596),(13, 1, -58279498079537),(12, 14, -315057541064952),(11, 5, -86300992611680),(10, 9, -358714139752264),(9, 4, -186746447045794),(8, 1, -45059558383141),(7, 5, -169056178766255),(6, 2, -69035446090646),(5, 3, -121668258980469),(4, 1, -40180197303652),(3, 2, -80360394607304),(2, 1, -39929604621538),(1, 1, -39929604621538),(0, 1, -39932215882580)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,37,[]⟩,⟨2,30,[]⟩,⟨3,23,[]⟩]
def batchB003 : List Choice := [⟨5,19,[]⟩,⟨7,13,[]⟩,⟨11,14,[]⟩,⟨15,8,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R07202

namespace NOTTKernel.R07202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07202

namespace NOTTKernel.R07202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07202

namespace NOTTKernel.R07202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07202

namespace NOTTKernel.R07202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07202

namespace NOTTKernel.R07202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07202

namespace NOTTKernel.R07202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R07202

namespace NOTTKernel.R07202
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,87],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07202
