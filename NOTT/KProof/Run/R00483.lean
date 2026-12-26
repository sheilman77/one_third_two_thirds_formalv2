import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,23],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003269881111,[],[[159416631254600000,0,1,2],[344667345630200000,0,2,3],[434353416394700000,0,3,4],[28631275953400000,0,4,5],[16465665383550000000,25,6,20,157],[4671258730000000,1,0],[4671258730000000,1,1],[4671258730000000,1,2],[4671258730000000,1,3],[4671258730000000,1,4],[4671258730000000,1,5],[4671258730000000,1,6]]⟩
def wire : List Int := (([7,4,-5829744187206,25,0,0,0,332583188782,0,0,1,1,1,332116062909,0,1,0,467125873,2,1,1,332116062909,0,1,0,467125873,3,2,1,331648937036,0,2,2,934251746,1,934251746,5,2,1,331648937036,0,1,1,1595100564292,7,3,1,331181811163] ++ ([0,2,5,1401377619,3,1401377619,9,2,1,331648937036,0,1,1,3447607708048,11,3,1,331181811163,0,2,9,1401377619,3,3448074833921,13,3,1,331181811163,0,2,9,1595567690165,5,1401377619,15,4,1,330714685290,0,3,13,1868503492,11,1868503492,7,1868503492,18,2] ++ [1,331648937036,0,1,2,4344468415693,19,3,1,331181811163,0,2,18,1401377619,3,4344935541566,23,4,1,330714685290,0,2,19,1868503492,7,4345402667439,27,4,1,330714685290,0,2,19,3448541959794,11,1868503492,31,5,1,330247559417,0,3,27,2335629365,23,2335629365,15,2335629365])) ++ ([37,3,1,331181811163,0,1,5,287714137153,39,4,1,330714685290,0,2,37,1868503492,7,288181263026,45,4,1,330714685290,0,2,37,1868503492,13,288181263026,47,5,1,330247559417,0,3,45,2335629365,39,2335629365,15,288648388899,55,5,1,330247559417,0,2,39,4345869793312] ++ ([23,2335629365,63,6,1,329780433544,0,3,55,2802755238,47,2802755238,31,2802755238,87,5,1,934251746,0,1,23,1648902167720,95,6,1,467125873,0,2,87,2802755238,31,1978682601264,119,6,1,467125873,0,2,87,2802755238,55,1978682601264,127,7,1,0,0,3] ++ [119,3269881111,95,3269881111,63,2308463034808])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,87,95,119,127],25,127,-5829744187206,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,332583188782,0,1988959370470,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,87,95,119,127]⟩] [⟨1,332116062909,0,1988492244597,[(0, 467125873)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,332116062909,0,1988492244597,[(0, 467125873)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend [⟨3,331648937036,0,1987557992851,[(2, 934251746),(1, 934251746)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,331648937036,0,1987557992851,[(1, 1595100564292)],[5,7,13,15,23,31,37,39,45,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,331181811163,0,1986156615232,[(5, 1401377619),(3, 1401377619)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,331648937036,0,1987557992851,[(1, 3447607708048)],[9,11,13,15,27,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,331181811163,0,1986156615232,[(9, 1401377619),(3, 3448074833921)],[11,15,27,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,331181811163,0,1986156615232,[(9, 1595567690165),(5, 1401377619)],[13,15,31,45,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,330714685290,0,1984288111740,[(13, 1868503492),(11, 1868503492),(7, 1868503492)],[15,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,331648937036,0,1658244685180,[(2, 4344468415693)],[18,19,23,27,31,55,63,87,95,119,127]⟩] [⟨11,331181811163,0,1656843307561,[(18, 1401377619),(3, 4344935541566)],[19,23,27,31,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,330714685290,0,1654974804069,[(19, 1868503492),(7, 4345402667439)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,330714685290,0,1984288111740,[(19, 3448541959794),(11, 1868503492)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,330247559417,0,1981952482375,[(27, 2335629365),(23, 2335629365),(15, 2335629365)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,331181811163,0,2315469922903,[(5, 287714137153)],[37,39,45,47,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,330714685290,0,2313601419411,[(37, 1868503492),(7, 288181263026)],[39,47,55,63,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨17,330714685290,0,2313601419411,[(37, 1868503492),(13, 288181263026)],[45,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,330247559417,0,2311265790046,[(45, 2335629365),(39, 2335629365),(15, 288648388899)],[47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,330247559417,0,1981952482375,[(39, 4345869793312),(23, 2335629365)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,329780433544,0,2308463034808,[(55, 2802755238),(47, 2802755238),(31, 2802755238)],[63,127]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,934251746,0,6072636349,[(23, 1648902167720)],[87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,467125873,0,3269881111,[(87, 2802755238),(31, 1978682601264)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨23,467125873,0,3269881111,[(87, 2802755238),(55, 1978682601264)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,0,0,0,[(119, 3269881111),(95, 3269881111),(63, 2308463034808)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(24, 87, 24907789672397),(23, 16, 13537707899894),(22, 26, 5669276594907),(21, 6, 2598346731692),(20, 45, -98317366395426),(19, 10, -8864281375866),(18, 15, -53059670311777),(17, 3, -8387108112886),(16, 4, -18966708050676),(15, 1, -3946462359888),(14, 20, -36519538693493),(13, 6, -1239794341203),(12, 6, -7295066274628),(11, 3, -4450221804063),(10, 1, -1484808645640),(9, 8, -28031390664962),(8, 2, -5018876782542),(7, 3, -7140803926998),(6, 1, -2381669353285),(5, 3, -15886657983358),(4, 1, -4234176497041),(3, 2, -11656685619174),(2, 1, -5829277061333),(1, 1, -5829277061333),(0, 1, -5829744187206)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,65,[]⟩]
def batchB001 : List Choice := [⟨2,50,[]⟩,⟨3,22,[]⟩]
def batchB003 : List Choice := [⟨5,34,[15,21]⟩,⟨7,12,[]⟩,⟨9,6,[]⟩,⟨11,3,[]⟩,⟨13,5,[]⟩,⟨15,2,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,10,[]⟩,⟨39,4,[]⟩,⟨45,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB020 : List Choice := [⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB020))⟩
end NOTTKernel.R00483

namespace NOTTKernel.R00483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00483

namespace NOTTKernel.R00483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00483

namespace NOTTKernel.R00483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00483

namespace NOTTKernel.R00483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00483

namespace NOTTKernel.R00483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00483

namespace NOTTKernel.R00483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00483

namespace NOTTKernel.R00483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00483

namespace NOTTKernel.R00483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB020))
end NOTTKernel.R00483

namespace NOTTKernel.R00483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,23],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00483
