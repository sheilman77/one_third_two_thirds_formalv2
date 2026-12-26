import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,3,19],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005924998814,[],[[388070458825400000,0,2,3],[558252965111400000,0,3,4],[243835106710000000,1,5],[5140751067650000000,1,6],[8464284020000000,1,0],[8464284020000000,1,1],[8464284020000000,1,2],[8464284020000000,1,3],[8464284020000000,1,4]]⟩
def wire : List Int := (([7,2,-7653463945941,31,0,0,0,542690759446,0,0,1,1,0,541844331044,0,1,0,846428402,2,1,1,541844331044,0,1,0,846428402,3,2,1,540997902642,0,2,2,1692856804,1,1692856804,5,2,1,540997902642,0,1,1,1692856804,7,3,1,540151474240] ++ ([0,2,5,2539285206,3,2539285206,9,2,1,540997902642,0,1,1,3882397445058,11,3,1,540151474240,0,2,9,2539285206,3,3883243873460,13,3,1,540151474240,0,2,9,2539285206,5,2539285206,15,4,1,539305045838,0,3,13,3385713608,11,3385713608,7,3385713608,18,2] ++ [1,540997902642,0,1,2,5584222507918,19,3,1,540151474240,0,2,18,2539285206,3,5585068936320,23,4,1,539305045838,0,2,19,3385713608,7,5585915364722,27,4,1,539305045838,0,2,19,3884090301862,11,3385713608,31,5,1,538458617436,0,3,27,4232142010,23,4232142010,15,4232142010])) ++ (([35,3,1,516614391971,0,1,3,73150532013,39,4,1,515767963569,0,2,35,3385713608,7,97534042684,43,4,1,515767963569,0,2,35,3884090301862,11,97534042684,47,5,1,514921535167,0,3,43,4232142010,39,4232142010,15,121917553355,51,4,1,515767963569,0,2,35,5585915364722] ++ [19,97534042684,55,5,1,514921535167,0,3,51,4232142010,39,5586761793124,23,121917553355,59,5,1,514921535167,0,3,51,3884936730264,43,4232142010,27,121917553355,63,6,1,514075106765,0,4,59,5078570412,55,5078570412,47,5078570412,31,146301064026,83,4,1,26076367475,0,1,19,2056300427060]) ++ ([87,5,1,25229939073,0,2,83,4232142010,23,2570375533825,91,5,1,25229939073,0,2,83,3884936730264,27,2570375533825,95,6,1,24383510671,0,3,91,5078570412,87,5078570412,31,3084450640590,115,5,1,1692856804,0,2,83,121917553355,51,2570375533825,119,6,1,846428402,0,3] ++ [115,5078570412,87,146301064026,55,3084450640590,123,6,1,846428402,0,3,115,3885783158666,91,146301064026,59,3084450640590,127,7,1,0,0,4,123,5924998814,119,5924998814,95,170684574697,63,3598525747355])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127],31,127,-7653463945941,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,542690759446,0,3267831641317,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (HAppend.hAppend [⟨1,541844331044,0,3266985212915,[(0, 846428402)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] [⟨2,541844331044,0,3266985212915,[(0, 846428402)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,540997902642,0,3265292356111,[(2, 1692856804),(1, 1692856804)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,540997902642,0,3265292356111,[(1, 1692856804)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,540151474240,0,3262753070905,[(5, 2539285206),(3, 2539285206)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,540997902642,0,2728526595479,[(1, 3882397445058)],[9,11,13,15,27,31,43,47,59,63,91,95,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,540151474240,0,2725987310273,[(9, 2539285206),(3, 3883243873460)],[11,15,27,31,43,47,59,63,91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,540151474240,0,3262753070905,[(9, 2539285206),(5, 2539285206)],[13,15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,539305045838,0,3259367357297,[(13, 3385713608),(11, 3385713608),(7, 3385713608)],[15,31,47,63,95,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,540997902642,0,2191760834847,[(2, 5584222507918)],[18,19,23,27,31,51,55,59,63,83,87,91,95,115,119,123,127]⟩] [⟨11,540151474240,0,2189221549641,[(18, 2539285206),(3, 5585068936320)],[19,23,27,31,51,55,59,63,83,87,91,95,115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,539305045838,0,2722601596665,[(19, 3385713608),(7, 5585915364722)],[23,31,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,539305045838,0,2722601596665,[(19, 3884090301862),(11, 3385713608)],[27,31,59,63,91,95,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,538458617436,0,3255135215287,[(27, 4232142010),(23, 4232142010),(15, 4232142010)],[31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,516614391971,0,3611222173385,[(3, 73150532013)],[35,39,43,47,51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,515767963569,0,3607836459777,[(35, 3385713608),(7, 97534042684)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,515767963569,0,3094607781414,[(35, 3884090301862),(11, 97534042684)],[43,47,59,63,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,514921535167,0,3603604317767,[(43, 4232142010),(39, 4232142010),(15, 121917553355)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,515767963569,0,2581379103051,[(35, 5585915364722),(19, 97534042684)],[51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,514921535167,0,3090375639404,[(51, 4232142010),(39, 5586761793124),(23, 121917553355)],[55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,514921535167,0,3090375639404,[(51, 3884936730264),(43, 4232142010),(27, 121917553355)],[59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,514075106765,0,3598525747355,[(59, 5078570412),(55, 5078570412),(47, 5078570412),(31, 146301064026)],[63,127]⟩] (List.replicate 19 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,26076367475,0,132921122581,[(19, 2056300427060)],[83,87,91,95,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,25229939073,0,152226062840,[(83, 4232142010),(23, 2570375533825)],[87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,25229939073,0,152226062840,[(83, 3884936730264),(27, 2570375533825)],[91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,24383510671,0,170684574697,[(91, 5078570412),(87, 5078570412),(31, 3084450640590)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 19 (default : Site)) [⟨27,1692856804,0,11003569226,[(83, 121917553355),(51, 2570375533825)],[115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,846428402,0,5924998814,[(115, 5078570412),(87, 146301064026),(55, 3084450640590)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,846428402,0,5924998814,[(115, 3885783158666),(91, 146301064026),(59, 3084450640590)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,0,0,0,[(123, 5924998814),(119, 5924998814),(95, 170684574697),(63, 3598525747355)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123]⟩
def initial : Sparse.Cells := [(30, 174, 192279806936748),(29, 33, 92317360704105),(28, 33, 25661935453977),(27, 8, 3300281863932),(26, 38, 22256569108652),(25, 9, 21210216013017),(24, 9, 3031463672073),(23, 3, -28665892065),(22, 70, -206729924405046),(21, 16, -13947322267846),(20, 16, -31378358470998),(19, 5, -9888682573193),(18, 18, -100818655811668),(17, 5, -18397807887493),(16, 5, -37801330828763),(15, 2, -15155548257444),(14, 20, -63765537655654),(13, 6, -5838181488660),(12, 6, -12374820064842),(11, 3, -6197567173245),(10, 1, -2068395009621),(9, 8, -45637178942352),(8, 2, -11416066162804),(7, 3, -11303042361825),(6, 1, -3770220072481),(5, 3, -22945156126587),(4, 1, -7650924660735),(3, 2, -15301849321470),(2, 1, -7652617517539),(1, 1, -7652617517539),(0, 1, -7653463945941)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,45,[]⟩,⟨3,26,[]⟩]
def batchB002 : List Choice := [⟨5,37,[13,14,19,25]⟩,⟨7,10,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,11,[1,6]⟩,⟨15,3,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨35,10,[]⟩]
def batchB014 : List Choice := [⟨39,4,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB014))⟩
end NOTTKernel.R01867

namespace NOTTKernel.R01867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01867

namespace NOTTKernel.R01867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01867

namespace NOTTKernel.R01867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01867

namespace NOTTKernel.R01867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01867

namespace NOTTKernel.R01867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01867

namespace NOTTKernel.R01867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01867

namespace NOTTKernel.R01867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB014))
end NOTTKernel.R01867

namespace NOTTKernel.R01867
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,3,19],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01867
