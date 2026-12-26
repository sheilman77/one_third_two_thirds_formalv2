import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,5,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005169582433,[],[[752028854824200000,0,3,4],[93237150586100000,0,5,6],[38683498647450000,2,1,2],[38683498647450000000,25,6,20,157],[7385117760000000,1,0],[7385117760000000,1,1],[7385117760000000,1,2],[7385117760000000,1,3],[7385117760000000,1,4],[7385117760000000,1,5],[7385117760000000,1,6]]⟩
def wire : List Int := (([7,1,-8407451172024,18,0,0,0,778839555381,0,0,1,1,1,778101043605,0,1,0,738511776,2,1,1,4431070656,0,1,0,774408484725,3,2,1,3692558880,0,2,2,1477023552,1,1548816969450,5,2,1,1551032504778,0,1,1,-1545862922346,7,3,1,776624020053] ++ [0,2,5,2323225454175,3,-2318794383519,15,4,1,775885508277,0,1,7,2954047104,23,4,1,775885508277,0,1,7,7523242595346,31,5,1,775146996501,0,2,23,3692558880,15,3692558880,37,3,1,1550293993002,0,1,5,2215535328,39,4,1,775885508277,0,2,37,3097633938900]) ++ ([7,2954047104,47,5,1,775146996501,0,2,39,3692558880,15,3692558880,55,5,1,775146996501,0,2,39,7523981107122,23,3692558880,63,6,1,774408484725,0,3,55,4431070656,47,4431070656,31,4431070656,87,5,1,1477023552,0,1,23,4804413929486,95,6,1,738511776,0,2] ++ [87,4431070656,31,5578822414211,119,6,1,738511776,0,2,87,4431070656,55,4646450908350,127,7,1,0,0,3,119,5169582432,95,5169582432,63,5420859393075]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,37,39,47,55,63,87,95,119,127],18,127,-8407451172024,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,778839555381,0,3889028194473,[],[0,1,2,3,5,7,15,23,31,37,39,47,55,63,87,95,119,127]⟩] [⟨1,778101043605,0,4661959655646,[(0, 738511776)],[1,3,5,7,15,23,31,37,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,4431070656,0,3114619709748,[(0, 774408484725)],[2,3,7,15,23,31,39,47,55,63,87,95,119,127]⟩] [⟨3,3692558880,0,3113142686196,[(2, 1477023552),(1, 1548816969450)],[3,7,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1551032504778,0,7755162523890,[(1, -1545862922346)],[5,7,15,23,31,37,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,776624020053,0,5431937069715,[(5, 2323225454175),(3, -2318794383519)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,775885508277,0,5428983022611,[(7, 2954047104)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,775885508277,0,4655313049662,[(7, 7523242595346)],[23,31,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,775146996501,0,5425290463731,[(23, 3692558880),(15, 3692558880)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨9,1550293993002,0,8526616961511,[(5, 2215535328)],[37,39,47,55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,775885508277,0,5428983022611,[(37, 3097633938900),(7, 2954047104)],[39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,775146996501,0,5425290463731,[(39, 3692558880),(15, 3692558880)],[47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,775146996501,0,4651620490782,[(39, 7523981107122),(23, 3692558880)],[55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,774408484725,0,5420859393075,[(55, 4431070656),(47, 4431070656),(31, 4431070656)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨14,1477023552,0,9600653088,[(23, 4804413929486)],[87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,738511776,0,5169582432,[(87, 4431070656),(31, 5578822414211)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,738511776,0,5169582432,[(87, 4431070656),(55, 4646450908350)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,0,0,0,[(119, 5169582432),(95, 5169582432),(63, 5420859393075)],[127]⟩])))))).toArray,[1,2,3,5,7,15,23,31,37,39,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(17, 39, 57575913253350),(16, 10, 35085084319020),(15, 9, 12800741802354),(14, 3, 10226569324494),(13, 20, -98825322795732),(12, 7, -7679934575892),(11, 7, -60321954413586),(10, 4, -33600264217056),(9, 1, -9950360047266),(8, 6, -30912055219374),(7, 3, -4186672463964),(6, 3, -26747538108690),(5, 3, -26756400250002),(4, 1, -9952575582594),(3, 2, -14489461354545),(2, 1, -7633042687299),(1, 1, -8406712660248),(0, 1, -8407451172024)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,31,[]⟩,⟨2,50,[]⟩]
def batchB002 : List Choice := [⟨3,16,[]⟩,⟨5,16,[]⟩,⟨7,8,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,3,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R07658

namespace NOTTKernel.R07658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07658

namespace NOTTKernel.R07658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07658

namespace NOTTKernel.R07658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07658

namespace NOTTKernel.R07658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07658

namespace NOTTKernel.R07658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07658

namespace NOTTKernel.R07658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R07658

namespace NOTTKernel.R07658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,5,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07658
