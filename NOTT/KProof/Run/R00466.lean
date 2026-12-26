import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,3,43],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052380402991,[],[[210694875255200000,4,4,5],[661446092911000000000,5,5,6],[2970481614104000,12,2,5],[213056177021650000000,25,6,20,157],[74829147130000000,1,0],[74829147130000000,1,1],[74829147130000000,1,2],[74829147130000000,1,3],[74829147130000000,1,4],[74829147130000000,1,5],[74829147130000000,1,6]]⟩
def wire : List Int := (([7,4,-26211859208327,27,0,0,0,4313503943422,0,0,1,1,1,4306021028709,0,1,0,7482914713,2,1,1,4459406897895,0,1,0,-145902954473,3,2,1,5266755945279,0,2,2,-1614698094768,1,-1921469833140,5,2,1,1328056499892,0,1,1,5955929057634,7,3,1,2288791416462] ++ ([0,2,5,-2882204749710,3,8933893586451,9,2,1,4298538113996,0,1,1,14965829426,11,3,1,5259273030566,0,2,9,-2882204749710,3,22448744139,13,3,1,1320573585179,0,2,9,8933893586451,5,22448744139,15,4,1,2281308501749,0,3,13,-3842939666280,11,11911858115268,7,29931658852,18,2] ++ [1,2191589361445,0,1,2,4535635072900,19,3,1,2998938408829,0,2,18,-2422047142152,3,6803452609350,23,4,1,20973880012,0,2,19,11911858115268,7,9071270145800,27,4,1,2991455494116,0,2,19,29931658852,11,9071270145800,31,5,1,13490965299,0,3,27,14889822644085,23,37414573565,15,11339087682250])) ++ ([35,3,1,8860425342215,0,1,3,-10781008190808,39,4,1,5882460813398,0,2,35,11911858115268,7,-14374677587744,43,4,1,8852942427502,0,2,35,29931658852,11,-14374677587744,47,5,1,5874977898685,0,3,43,14889822644085,39,37414573565,15,-17968346984680,51,4,1,6592607805765,0,2,35,9071270145800] ++ ([19,-14374677587744,55,5,1,3614643276948,0,3,51,14889822644085,39,11339087682250,23,-17968346984680,59,5,1,6585124891052,0,3,51,37414573565,43,11339087682250,27,-17968346984680,63,6,1,3607160362235,0,4,59,17867787172902,55,44897488278,47,13606905218700,31,-21562016381616,107,5,1,5245782065267,0,1,43,18035801811175] ++ [111,6,1,2267817536450,0,2,107,17867787172902,47,21642962173410,123,6,1,2977964528817,0,2,107,13606905218700,59,21642962173410,127,7,1,0,0,3,123,20845751701719,111,15874722755150,63,25250122535645])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127],27,127,-26211859208327,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4313503943422,0,15877998096031,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩] (HAppend.hAppend [⟨1,4306021028709,0,15870515181318,[(0, 7482914713)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩] [⟨2,4459406897895,0,17750966773610,[(0, -145902954473)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩])) (HAppend.hAppend [⟨3,5266755945279,0,21730684459845,[(2, -1614698094768),(1, -1921469833140)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1328056499892,0,9914586123684,[(1, 5955929057634)],[5,7,13,15,23,31,39,47,55,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2288791416462,0,12796790873394,[(5, -2882204749710),(3, 8933893586451)],[7,15,23,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4298538113996,0,20118147756450,[(1, 14965829426)],[9,11,13,15,27,31,43,47,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5259273030566,0,26939051951547,[(9, -2882204749710),(3, 22448744139)],[11,15,27,31,43,47,59,63,107,111,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1320573585179,0,11184254169999,[(9, 8933893586451),(5, 22448744139)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2281308501749,0,15027193836279,[(13, -3842939666280),(11, 11911858115268),(7, 29931658852)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,2191589361445,0,13215331700710,[(2, 4535635072900)],[18,19,23,27,31,51,55,59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,2998938408829,0,15637378842862,[(18, -2422047142152),(3, 6803452609350)],[19,23,27,31,51,55,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,20973880012,0,3725520727594,[(19, 11911858115268),(7, 9071270145800)],[23,31,55,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,2991455494116,0,18577928798114,[(19, 29931658852),(11, 9071270145800)],[27,31,59,63,123,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,13490965299,0,3688106154029,[(27, 14889822644085),(23, 37414573565),(15, 11339087682250)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,8860425342215,0,48545965821441,[(3, -10781008190808)],[35,39,43,47,51,55,59,63,107,111,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,5882460813398,0,36634107706173,[(35, 11911858115268),(7, -14374677587744)],[39,47,55,63,111,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,8852942427502,0,51778311739227,[(35, 29931658852),(11, -14374677587744)],[43,47,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,5874977898685,0,37517684928560,[(43, 14889822644085),(39, 37414573565),(15, -17968346984680)],[47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,6592607805765,0,40184842668008,[(35, 9071270145800),(19, -14374677587744)],[51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3614643276948,0,25295020023923,[(51, 14889822644085),(39, 11339087682250),(23, -17968346984680)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,6585124891052,0,42488713875129,[(51, 37414573565),(43, 11339087682250),(27, -17968346984680)],[59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,3607160362235,0,25250122535645,[(59, 17867787172902),(55, 44897488278),(47, 13606905218700),(31, -21562016381616)],[63,127]⟩] (List.replicate 43 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,5245782065267,0,33742509928052,[(43, 18035801811175)],[107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,2267817536450,0,15874722755150,[(107, 17867787172902),(47, 21642962173410)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨25,2977964528817,0,20845751701719,[(107, 13606905218700),(59, 21642962173410)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,0,0,0,[(123, 20845751701719),(111, 15874722755150),(63, 25250122535645)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123]⟩
def initial : Sparse.Cells := [(26, 114, 518156305813622),(25, 21, -252060058076790),(24, 23, -225868389572815),(23, 5, -115670507265533),(22, 70, -1574303233136472),(21, 16, -550711471679317),(20, 16, -369512093218973),(19, 5, -169377390635244),(18, 18, -589110137293172),(17, 5, -205849516321408),(16, 5, -158321810495744),(15, 2, -77660322765938),(14, 20, -165256451828170),(13, 6, -124556994093660),(12, 6, -65147361811580),(11, 3, -66735575397674),(10, 1, -21822127089900),(9, 8, -155828220686830),(8, 2, -37481515369578),(7, 3, -85125024109942),(6, 1, -26189410464188),(5, 3, -61361171197110),(4, 1, -20248447235980),(3, 2, -56098306384322),(2, 1, -26357762162800),(1, 1, -26204376293614),(0, 1, -26211859208327)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,28,[]⟩,⟨2,23,[]⟩,⟨3,16,[]⟩]
def batchB003 : List Choice := [⟨5,27,[]⟩,⟨7,14,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,8,[]⟩,⟨15,2,[]⟩,⟨18,20,[]⟩]
def batchB010 : List Choice := [⟨19,12,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB010))⟩
end NOTTKernel.R00466

namespace NOTTKernel.R00466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00466

namespace NOTTKernel.R00466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00466

namespace NOTTKernel.R00466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00466

namespace NOTTKernel.R00466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00466

namespace NOTTKernel.R00466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00466

namespace NOTTKernel.R00466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00466

namespace NOTTKernel.R00466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB010))
end NOTTKernel.R00466

namespace NOTTKernel.R00466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,3,43],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00466
