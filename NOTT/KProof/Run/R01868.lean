import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01868
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,3,23],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004202614731,[],[[404538364452200000,0,2,3],[542199967130000000,0,3,4],[189175855030000000,1,5],[5148998457410000000,1,6],[6003735330000000,1,0],[6003735330000000,1,1],[6003735330000000,1,2],[6003735330000000,1,3],[6003735330000000,1,4]]⟩
def wire : List Int := (([7,2,-7616150105211,27,0,0,0,536819298909,0,0,1,1,0,536218925376,0,1,0,600373533,2,1,1,536218925376,0,1,0,600373533,3,2,1,535618551843,0,2,2,1200747066,1,1200747066,5,2,1,535618551843,0,1,1,1200747066,7,3,1,535018178310] ++ ([0,2,5,1801120599,3,1801120599,9,2,1,535618551843,0,1,1,4046584391588,11,3,1,535018178310,0,2,9,1801120599,3,4047184765121,13,3,1,535018178310,0,2,9,1801120599,5,1801120599,15,4,1,534417804777,0,3,13,2401494132,11,2401494132,7,2401494132,18,2] ++ [1,535618551843,0,1,2,5423200418366,19,3,1,535018178310,0,2,18,1801120599,3,5423800791899,23,4,1,534417804777,0,2,19,2401494132,7,5424401165432,27,4,1,534417804777,0,2,19,4047785138654,11,2401494132,31,5,1,533817431244,0,3,27,3001867665,23,3001867665,15,3001867665])) ++ ([35,3,1,516700966340,0,1,3,56752756509,39,4,1,516100592807,0,2,35,2401494132,7,75670342012,43,4,1,516100592807,0,2,35,4047785138654,11,75670342012,47,5,1,515500219274,0,3,43,3001867665,39,3001867665,15,94587927515,51,4,1,516100592807,0,2,35,5424401165432] ++ ([19,75670342012,55,5,1,515500219274,0,3,51,3001867665,39,5425001538965,23,94587927515,59,5,1,515500219274,0,3,51,4048385512187,43,3001867665,27,94587927515,63,6,1,514899845741,0,4,59,3602241198,55,3602241198,47,3602241198,31,113505513018,87,5,1,19517959036,0,1,23,2574499228705] ++ [95,6,1,18917585503,0,2,87,3602241198,31,3089399074446,119,6,1,600373533,0,2,87,113505513018,55,3089399074446,127,7,1,0,0,3,119,4202614731,95,132423098521,63,3604298920187])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119,127],27,127,-7616150105211,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,536819298909,0,3230827775962,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119,127]⟩] (HAppend.hAppend [⟨1,536218925376,0,3230227402429,[(0, 600373533)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119,127]⟩] [⟨2,536218925376,0,3230227402429,[(0, 600373533)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119,127]⟩])) (HAppend.hAppend [⟨3,535618551843,0,3229026655363,[(2, 1200747066),(1, 1200747066)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,535618551843,0,3229026655363,[(1, 1200747066)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,535018178310,0,3227225534764,[(5, 1801120599),(3, 1801120599)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,535618551843,0,3229026655363,[(1, 4046584391588)],[9,11,13,15,27,31,43,47,59,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,535018178310,0,3227225534764,[(9, 1801120599),(3, 4047184765121)],[11,15,27,31,43,47,59,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,535018178310,0,3227225534764,[(9, 1801120599),(5, 1801120599)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,534417804777,0,3224824040632,[(13, 2401494132),(11, 2401494132),(7, 2401494132)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,535618551843,0,2696409971185,[(2, 5423200418366)],[18,19,23,27,31,51,55,59,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,535018178310,0,2694608850586,[(18, 1801120599),(3, 5423800791899)],[19,23,27,31,51,55,59,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,534417804777,0,2692207356454,[(19, 2401494132),(7, 5424401165432)],[23,31,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,534417804777,0,3224824040632,[(19, 4047785138654),(11, 2401494132)],[27,31,59,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,533817431244,0,3221822172967,[(27, 3001867665),(23, 3001867665),(15, 3001867665)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,516700966340,0,3613304523182,[(3, 56752756509)],[35,39,43,47,51,55,59,63,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,516100592807,0,3610903029050,[(35, 2401494132),(7, 75670342012)],[39,47,55,63,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,516100592807,0,3610903029050,[(35, 4047785138654),(11, 75670342012)],[43,47,59,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,515500219274,0,3607901161385,[(43, 3001867665),(39, 3001867665),(15, 94587927515)],[47,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,516100592807,0,3096603556842,[(35, 5424401165432),(19, 75670342012)],[51,55,59,63,119,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,515500219274,0,3093601689177,[(51, 3001867665),(39, 5425001538965),(23, 94587927515)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,515500219274,0,3607901161385,[(51, 4048385512187),(43, 3001867665),(27, 94587927515)],[59,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,514899845741,0,3604298920187,[(59, 3602241198),(55, 3602241198),(47, 3602241198),(31, 113505513018)],[63,127]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,19517959036,0,117708127749,[(23, 2574499228705)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,18917585503,0,132423098521,[(87, 3602241198),(31, 3089399074446)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨25,600373533,0,4202614731,[(87, 113505513018),(55, 3089399074446)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(119, 4202614731),(95, 132423098521),(63, 3604298920187)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,87,95,119]⟩
def initial : Sparse.Cells := [(26, 118, 70023692169592),(25, 22, 18676152145352),(24, 26, 1236653559452),(23, 6, 2318115180744),(22, 70, -205725496033930),(21, 16, -12403240362684),(20, 16, -33753381304636),(19, 5, -10611023677445),(18, 18, -99128040129470),(17, 5, -17494103811335),(16, 5, -37721022033945),(15, 2, -15115192456206),(14, 20, -62891056557400),(13, 6, -5122577338254),(12, 6, -13128880191486),(11, 3, -6571644578139),(10, 1, -2192349313312),(9, 8, -44699636380960),(8, 2, -11179712083504),(7, 3, -10701492658473),(6, 1, -3568965340090),(5, 3, -22837643592039),(4, 1, -7614348984612),(3, 2, -15228697969224),(2, 1, -7615549731678),(1, 1, -7615549731678),(0, 1, -7616150105211)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,45,[]⟩,⟨3,24,[]⟩]
def batchB002 : List Choice := [⟨5,56,[13,14,19,20,21,22,23,25,29,30,31,32,36,37,38,40,41,45,49]⟩,⟨7,10,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩]
def batchB006 : List Choice := [⟨13,17,[1,6,7,9,13]⟩,⟨15,3,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨35,8,[]⟩,⟨39,4,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R01868

namespace NOTTKernel.R01868
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01868

namespace NOTTKernel.R01868
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01868

namespace NOTTKernel.R01868
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01868

namespace NOTTKernel.R01868
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01868

namespace NOTTKernel.R01868
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01868

namespace NOTTKernel.R01868
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01868

namespace NOTTKernel.R01868
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R01868

namespace NOTTKernel.R01868
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,3,23],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01868
