import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,0,5],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003367979287,[],[[171537260238200000,0,1,2],[185157101243100000,0,2,3],[371524596079200000,0,3,4],[241410784234800000,0,4,5],[2356699149490000000,1,5],[6859399698000000,4,4,5],[5613298810000000,1,0],[5613298810000000,1,1],[5613298810000000,1,2],[5613298810000000,1,3],[5613298810000000,1,4]]⟩
def wire : List Int := (([6,3,-4955745818380,28,0,0,0,243470207333,0,0,1,1,1,242908877452,0,1,0,561329881,2,1,1,242908877452,0,1,0,561329881,3,2,1,242347547571,0,2,2,1122659762,1,1122659762,5,2,1,247341190552,0,1,1,1706507976182,7,3,1,246779860671] ++ ([0,2,5,1683989643,3,-13296939300,9,2,1,242347547571,0,1,1,1852693672193,11,3,1,241786217690,0,2,9,1683989643,3,1853255002074,13,3,1,246779860671,0,2,9,1702075663082,5,1683989643,15,4,1,246218530790,0,3,13,2245319524,11,-17729252400,7,2245319524,16,1] ++ [1,169321237492,0,1,0,3789394930633,17,2,1,168759907611,0,2,16,1122659762,1,3863543900474,18,2,1,168759907611,0,2,16,1122659762,2,3863543900474,19,3,1,168198577730,0,3,18,1683989643,17,1683989643,3,3937692870315,21,3,1,173192220711,0,2,17,1702075663082,5,3937692870315])) ++ (([23,4,1,172630890830,0,3,21,2245319524,19,-17729252400,7,4011841840156,25,3,1,168198577730,0,2,17,1853255002074,9,222446909523,27,4,1,167637247849,0,3,25,2245319524,19,1853816331955,11,296595879364,29,4,1,172630890830,0,3,25,1697643349982,21,2245319524,13,296595879364,31,5] ++ [1,172069560949,0,4,29,2806649405,27,-22161565500,23,2806649405,15,370744849205,37,3,1,75271629603,0,1,5,2930316525195,39,4,1,74710299722,0,2,37,2245319524,7,3102386086144,45,4,1,74710299722,0,2,37,2245319524,13,3102386086144,47,5,1,74148969841,0,3,45,2806649405]) ++ ([39,2806649405,15,3274455647093,53,4,1,1122659762,0,2,37,4011841840156,21,688278243796,55,5,1,561329881,0,3,53,2806649405,39,4085990809997,23,860347804745,61,5,1,561329881,0,3,53,2806649405,45,370744849205,29,860347804745,63,6,1,0,0,4,61,3367979286,55,3367979286] ++ [47,444893819046,31,1032417365694])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,37,39,45,47,53,55,61,63],28,63,-4955745818380,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,243470207333,0,1393794584766,[],[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,37,39,45,47,53,55,61,63]⟩] (HAppend.hAppend [⟨1,242908877452,0,1393233254885,[(0, 561329881)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,37,39,45,47,53,55,61,63]⟩] [⟨2,242908877452,0,1393233254885,[(0, 561329881)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63]⟩])) (HAppend.hAppend [⟨3,242347547571,0,1392110595123,[(2, 1122659762),(1, 1122659762)],[3,7,11,15,19,23,27,31,39,47,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,247341190552,0,1161995653038,[(1, 1706507976182)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,246779860671,0,1405407534423,[(5, 1683989643),(3, -13296939300)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,242347547571,0,1234948029241,[(1, 1852693672193)],[9,11,13,15,25,27,29,31,45,47,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,241786217690,0,1306851679558,[(9, 1683989643),(3, 1853255002074)],[11,15,27,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,246779860671,0,1160311663395,[(9, 1702075663082),(5, 1683989643)],[13,15,29,31,45,47,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,246218530790,0,1403162214899,[(13, 2245319524),(11, -17729252400),(7, 2245319524)],[15,31,47,63]⟩] (HAppend.hAppend [⟨10,169321237492,0,848793181036,[(0, 3789394930633)],[16,17,18,19,21,23,25,27,29,31,53,55,61,63]⟩] [⟨11,168759907611,0,847670521274,[(16, 1122659762),(1, 3863543900474)],[17,19,21,23,25,27,29,31,53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨12,168759907611,0,847670521274,[(16, 1122659762),(2, 3863543900474)],[18,19,23,27,31,55,63]⟩] (HAppend.hAppend [⟨13,168198577730,0,845986531631,[(18, 1683989643),(17, 1683989643),(3, 3937692870315)],[19,23,27,31,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨14,173192220711,0,694452872487,[(17, 1702075663082),(5, 3937692870315)],[21,23,29,31,53,55,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,172630890830,0,863715784031,[(21, 2245319524),(19, -17729252400),(7, 4011841840156)],[23,31,55,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,168198577730,0,1012501119718,[(17, 1853255002074),(9, 222446909523)],[25,27,29,31,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,167637247849,0,1010255800194,[(25, 2245319524),(19, 1853816331955),(11, 296595879364)],[27,31,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,172630890830,0,863715784031,[(25, 1697643349982),(21, 2245319524),(13, 296595879364)],[29,31,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,172069560949,0,1032417365694,[(29, 2806649405),(27, -22161565500),(23, 2806649405),(15, 370744849205)],[31,63]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨20,75271629603,0,376358148015,[(5, 2930316525195)],[37,39,45,47,53,55,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,74710299722,0,447700468451,[(37, 2245319524),(7, 3102386086144)],[39,47,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨22,74710299722,0,374112828491,[(37, 2245319524),(13, 3102386086144)],[45,47,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨23,74148969841,0,444893819046,[(45, 2806649405),(39, 2806649405),(15, 3274455647093)],[47,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨24,1122659762,0,6174628691,[(37, 4011841840156),(21, 688278243796)],[53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨25,561329881,0,3367979286,[(53, 2806649405),(39, 4085990809997),(23, 860347804745)],[55,63]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨26,561329881,0,3367979286,[(53, 2806649405),(45, 370744849205),(29, 860347804745)],[61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,0,0,0,[(61, 3367979286),(55, 3367979286),(47, 444893819046),(31, 1032417365694)],[63]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,37,39,45,47,53,55,61]⟩
def initial : Sparse.Cells := [(27, 90, 52439453511678),(26, 15, 18293455105416),(25, 20, 24134047662960),(24, 4, 7594615452574),(23, 15, -3907624290758),(22, 3, 1241249828792),(21, 4, -4190666467914),(20, 1, -318359987122),(19, 40, -34168406154400),(18, 8, 1451346240855),(17, 12, -5253141200532),(16, 3, -1430402718645),(15, 12, -5949264816248),(14, 3, 1836298868152),(13, 6, -6539739590292),(12, 2, -2256868816010),(11, 2, -2256868816010),(10, 1, -1166350887747),(9, 8, -27173499374215),(8, 2, -4647407675898),(7, 3, -9302420479989),(6, 1, -3102490816306),(5, 3, -13181710058748),(4, 1, -3248676512317),(3, 2, -9908123657474),(2, 1, -4955184488499),(1, 1, -4955184488499),(0, 1, -4955745818380)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,69,[62]⟩]
def hB001P00000_1 : List Nat := [1,36,40,41,44,58,62,63,65,70,75,85,86,92,93]
def batchB001 : List Choice := [⟨2,98,(HAppend.hAppend hB001P00000_1 [])⟩]
def batchB002 : List Choice := [⟨3,37,[28,29,34,35]⟩,⟨5,17,[12]⟩,⟨7,11,[5,6,10]⟩,⟨9,16,[]⟩]
def batchB006 : List Choice := [⟨11,12,[1,8]⟩,⟨13,3,[2]⟩,⟨15,5,[1]⟩,⟨16,4,[]⟩,⟨17,2,[]⟩,⟨18,2,[]⟩,⟨19,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨37,2,[]⟩,⟨39,2,[1]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R00161

namespace NOTTKernel.R00161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00161

namespace NOTTKernel.R00161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00161

namespace NOTTKernel.R00161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00161

namespace NOTTKernel.R00161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00161

namespace NOTTKernel.R00161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 14, 293598878238112848043090341190057903666591602025766140615438787012704620535326275217070382615279477931689018227713996160882323727022080546727841226005751970423298658288205534177594334031604898252051063066633203913544958039397897642118182916670137674934819009227315475661357695876826158683491374027849179718304321422527632331610590459088799613383841127344473237079112152900301131186645914033758278813030248755728582826592546831226816451924634239217691)] 8 5894915971953242803279874)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 4, 839162261560721450031198820890950230332749716694968782768637387912344014328013524818344268726816117500644280469283272084796857421851)] 1 47),(Sparse.frame 126 [(562949953421312, 4, 7026952879256053566400015281585628527300089858865123969724636683780327730279420404644377295808061579558623103220798564035272081435)] 1 47)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  Sparse.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 98 :=
  Sparse.segment view sB001P00000_1 96 [] [] 2 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00161

namespace NOTTKernel.R00161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R00161

namespace NOTTKernel.R00161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00161

namespace NOTTKernel.R00161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00161

namespace NOTTKernel.R00161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB006))
end NOTTKernel.R00161

namespace NOTTKernel.R00161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,0,5],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00161
