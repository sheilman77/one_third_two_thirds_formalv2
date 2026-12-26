import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,3,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003885479955,[],[[212059640666300000,0,3,4],[316042285126100000,0,4,5],[389451879882500000,0,5,6],[1707314192730000,7,4,5],[1366999633870000,7,5,6],[25851528029550000000,25,6,20,157],[5550685650000000,1,0],[5550685650000000,1,1],[5550685650000000,1,2],[5550685650000000,1,3],[5550685650000000,1,4],[5550685650000000,1,5],[5550685650000000,1,6]]⟩
def wire : List Int := (([7,1,-7038972367606,26,0,0,0,520916040544,0,0,1,1,1,520360971979,0,1,0,555068565,2,1,1,554337747879,0,1,0,-33421707335,3,2,1,596217973575,0,2,2,-83760451392,1,-151714003192,5,2,1,519805903414,0,1,1,1110137130,7,3,1,595662905010] ++ ([0,2,5,-227571004788,3,1665205695,13,3,1,519250834849,0,1,5,1665205695,15,4,1,595107836445,0,2,13,-303428006384,7,2220274260,23,4,1,381941122912,0,1,7,2975483535055,31,5,1,381386054347,0,2,23,2775342825,15,1068608910490,35,3,1,595717584997,0,1] ++ [3,3161924016995,39,4,1,595162516432,0,2,35,2220274260,7,3162424405573,47,5,1,594607447867,0,2,39,2775342825,15,3162924794151,55,5,1,381440734334,0,2,39,3189205317153,23,2501942890,63,6,1,380885665769,0,3,55,3330411390,47,1282330692588,31,3002331468,66,2,1,173452082110])) ++ ([0,1,2,4656290130363,67,3,1,215332307806,0,2,66,-125640677088,3,5037175796132,71,4,1,214777239241,0,2,67,2220274260,7,5418061461901,79,5,1,214222170676,0,2,71,2775342825,15,5798947127670,87,5,1,1055457143,0,2,71,3189205317153,23,5798947127670,95,6,1,500388578] ++ ([0,3,87,3330411390,79,1282330692588,31,6179832793439,99,4,1,214831919228,0,2,67,3162424405573,35,1523542663076,103,5,1,214276850663,0,3,99,2775342825,71,3162924794151,39,1904428328845,111,6,1,213721782098,0,3,103,3330411390,79,3163425182729,47,2285313994614,119,6,1,555068565,0,3] ++ [103,3402927099251,87,3002331468,55,2285313994614,127,7,1,0,0,4,119,3885479955,111,1496052474686,95,3502720046,63,2666199660383])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,66,67,71,79,87,95,99,103,111,119,127],26,127,-7038972367606,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,520916040544,0,3437713307347,[],[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,66,67,71,79,87,95,99,103,111,119,127]⟩] [⟨1,520360971979,0,3437158238782,[(0, 555068565)],[1,3,5,7,13,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,554337747879,0,3657935930904,[(0, -33421707335)],[2,3,7,15,23,31,35,39,47,55,63,66,67,71,79,87,95,99,103,111,119,127]⟩] (HAppend.hAppend [⟨3,596217973575,0,3741696382296,[(2, -83760451392),(1, -151714003192)],[3,7,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,519805903414,0,3436048101652,[(1, 1110137130)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,595662905010,0,3740031176601,[(5, -227571004788),(3, 1665205695)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨6,519250834849,0,3434382895957,[(5, 1665205695)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,595107836445,0,3737810902341,[(13, -303428006384),(7, 2220274260)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,381941122912,0,2291701417459,[(7, 2975483535055)],[23,31,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,381386054347,0,2669201991851,[(23, 2775342825),(15, 1068608910490)],[31,63,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,595717584997,0,3025700891977,[(3, 3161924016995)],[35,39,47,55,63,99,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,595162516432,0,3403811214921,[(35, 2220274260),(7, 3162424405573)],[39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,594607447867,0,3781366469300,[(39, 2775342825),(15, 3162924794151)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,381440734334,0,2289199474569,[(39, 3189205317153),(23, 2501942890)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,380885665769,0,2666199660383,[(55, 3330411390),(47, 1282330692588),(31, 3002331468)],[63,127]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨15,173452082110,0,1165188352631,[(2, 4656290130363)],[66,67,71,79,87,95,99,103,111,119,127]⟩] [⟨16,215332307806,0,1290829029719,[(66, -125640677088),(3, 5037175796132)],[67,71,79,87,95,99,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,214777239241,0,1288608755459,[(67, 2220274260),(7, 5418061461901)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,214222170676,0,1285833412634,[(71, 2775342825),(15, 5798947127670)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1055457143,0,6833131436,[(71, 3189205317153),(23, 5798947127670)],[87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,500388578,0,3502720046,[(87, 3330411390),(79, 1282330692588),(31, 6179832793439)],[95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,214831919228,0,1502158228901,[(67, 3162424405573),(35, 1523542663076)],[99,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,214276850663,0,1499382886076,[(99, 2775342825),(71, 3162924794151),(39, 1904428328845)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,213721782098,0,1496052474686,[(103, 3330411390),(79, 3163425182729),(47, 2285313994614)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,555068565,0,3885479955,[(103, 3402927099251),(87, 3002331468),(55, 2285313994614)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 3885479955),(111, 1496052474686),(95, 3502720046),(63, 2666199660383)],[127]⟩]))))))).toArray,[1,2,3,5,7,13,15,23,31,35,39,47,55,63,66,67,71,79,87,95,99,103,111,119]⟩
def initial : Sparse.Cells := [(25, 118, 103473679330878),(24, 33, 61492565591522),(23, 35, -8133745307536),(22, 16, -6087415832989),(21, 5, -2301758109673),(20, 26, 12574799834926),(19, 9, 11690023073858),(18, 10, -17888469389425),(17, 6, -12160667233360),(16, 3, -6813678857968),(15, 1, -2416103944578),(14, 24, -79029860810947),(13, 8, -16866408177487),(12, 9, -36413224446178),(11, 5, -20138557613212),(10, 2, -8022437794576),(9, 7, -37338864031970),(8, 3, -12681382978710),(7, 4, -28940242723695),(6, 1, -7035641956216),(5, 3, -21607833583875),(4, 1, -7037307161911),(3, 2, -14346285828566),(2, 1, -7072394074941),(1, 1, -7038417299041),(0, 1, -7038972367606)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,77,[]⟩]
def batchB001 : List Choice := [⟨2,35,[]⟩,⟨3,24,[]⟩,⟨5,29,[]⟩]
def batchB004 : List Choice := [⟨7,18,[]⟩,⟨13,17,[10,12,15]⟩,⟨15,11,[4,6,9]⟩,⟨23,5,[4]⟩,⟨31,5,[4]⟩,⟨35,2,[]⟩,⟨39,1,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨66,20,[1,9,18,19]⟩]
def batchB015 : List Choice := [⟨67,8,[6,7]⟩,⟨71,3,[2]⟩,⟨79,2,[1]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 batchB015))⟩
end NOTTKernel.R07488

namespace NOTTKernel.R07488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07488

namespace NOTTKernel.R07488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07488

namespace NOTTKernel.R07488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07488

namespace NOTTKernel.R07488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07488

namespace NOTTKernel.R07488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07488

namespace NOTTKernel.R07488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07488

namespace NOTTKernel.R07488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07488

namespace NOTTKernel.R07488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 passB015))
end NOTTKernel.R07488

namespace NOTTKernel.R07488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,3,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07488
