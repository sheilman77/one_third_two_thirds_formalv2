import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,0,7,7,9],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016608540131,[],[[127646776894300000,4,1,2],[43617661155290000,7,2,3],[24297932908890000000,1,6],[1934345473230000000000,5,3,6],[23726485900000000,1,0],[23726485900000000,1,1],[23726485900000000,1,2],[23726485900000000,1,3],[23726485900000000,1,4],[23726485900000000,1,5]]⟩
def wire : List Int := (([7,3,-17524161776138,25,0,0,0,5555418477251,0,0,1,1,1,5645972682241,0,1,0,-90554204990,2,1,1,4183651206139,0,1,0,1371767271112,3,2,1,4274205411129,0,2,2,-181108409980,1,2743534542224,5,2,1,1381257865472,0,1,1,8529429633538,7,3,1,9490594360] ++ ([0,2,5,4115301813336,3,12794144450307,8,1,1,6046120997730,0,1,0,-490702520479,9,2,1,6136675202720,0,2,8,-181108409980,1,-981405040958,10,2,1,4674353726618,0,2,8,2743534542224,2,-981405040958,11,3,1,4764907931608,0,3,10,-271662614970,9,4115301813336,3,-1472107561437,13,3] ++ [1,1871960385951,0,2,9,12794144450307,5,-1472107561437,15,4,1,500193114839,0,3,13,5487069084448,11,17058859267076,7,-1962810081916,23,4,1,7117945770,0,1,7,9490594360,31,5,1,497820466249,0,2,23,-2453512602395,15,11863242950,39,4,1,7117945770,0,1,7,9490594360,47,5])) ++ ([1,497820466249,0,2,39,-2453512602395,15,11863242950,55,5,1,4745297180,0,2,39,11863242950,23,11863242950,63,6,1,495447817659,0,3,55,-2944215122874,47,14235891540,31,14235891540,73,3,1,5641227385061,0,1,9,1486343452977,75,4,1,4269460113949,0,2,73,5487069084448,11,1981791270636] ++ ([77,4,1,1376512568292,0,2,73,17058859267076,13,1981791270636,79,5,1,4745297180,0,3,77,6858836355560,75,21323574083845,15,2477239088295,95,6,1,2372648590,0,2,79,14235891540,31,2972686905954,111,6,1,2372648590,0,2,79,14235891540,47,2972686905954,127,7,1,0,0,3] ++ [111,16608540130,95,16608540130,63,3468134723613])))
def view : Image := ⟨[0,1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127],25,127,-17524161776138,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5555418477251,0,13099450679933,[],[0,1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127]⟩] [⟨1,5645972682241,0,13190004884923,[(0, -90554204990)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,4183651206139,0,13158309478376,[(0, 1371767271112)],[2,3,7,10,11,15,23,31,39,47,55,63,75,79,95,111,127]⟩] (HAppend.hAppend [⟨3,4274205411129,0,13339417888356,[(2, -181108409980),(1, 2743534542224)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1381257865472,0,4660575251385,[(1, 8529429633538)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,9490594360,0,545273438049,[(5, 4115301813336),(3, 12794144450307)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] (HAppend.hAppend [⟨6,6046120997730,0,20608188644740,[(0, -490702520479)],[8,9,10,11,13,15,31,47,63,73,75,77,79,95,111,127]⟩] [⟨7,6136675202720,0,20789297054720,[(8, -181108409980),(1, -981405040958)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4674353726618,0,19295280172071,[(8, 2743534542224),(2, -981405040958)],[10,11,15,31,47,63,75,79,95,111,127]⟩] [⟨9,4764907931608,0,19566942787041,[(10, -271662614970),(9, 4115301813336),(3, -1472107561437)],[11,15,31,47,63,75,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,1871960385951,0,7995152604413,[(9, 12794144450307),(5, -1472107561437)],[13,15,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,500193114839,0,2508083519965,[(13, 5487069084448),(11, 17058859267076),(7, -1962810081916)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,7117945770,0,535782843689,[(7, 9490594360)],[23,31,55,63,95,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,497820466249,0,2989295446084,[(23, -2453512602395),(15, 11863242950)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,7117945770,0,535782843689,[(7, 9490594360)],[39,47,55,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,497820466249,0,2989295446084,[(39, -2453512602395),(15, 11863242950)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4745297180,0,523919600739,[(39, 11863242950),(23, 11863242950)],[55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,495447817659,0,3468134723613,[(55, -2944215122874),(47, 14235891540),(31, 14235891540)],[63,127]⟩]) (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨18,5641227385061,0,23948540054306,[(9, 1486343452977)],[73,75,77,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,4269460113949,0,21354418515515,[(73, 5487069084448),(11, 1981791270636)],[75,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,1376512568292,0,6889680787230,[(73, 17058859267076),(13, 1981791270636)],[77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,4745297180,0,30844431670,[(77, 6858836355560),(75, 21323574083845),(15, 2477239088295)],[79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,2372648590,0,16608540130,[(79, 14235891540),(31, 2972686905954)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,2372648590,0,16608540130,[(79, 14235891540),(47, 2972686905954)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(111, 16608540130),(95, 16608540130),(63, 3468134723613)],[127]⟩]))))))).toArray,[1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111]⟩
def initial : Sparse.Cells := [(24, 116, 241161324656960),(23, 40, 109487898489349),(22, 40, 109487898489349),(21, 25, 97398274931500),(20, 5, -15517513213765),(19, 8, -106613365139129),(18, 2, -33819406822729),(17, 36, -103996005582206),(16, 6, -21044636951240),(15, 15, -32856577319961),(14, 3, -10557908204470),(13, 15, -32856577319961),(12, 3, -10557908204470),(11, 12, -15080490223706),(10, 3, -21761198737096),(9, 6, -95658844109112),(8, 2, -32405129300377),(7, 2, -36792093728683),(6, 1, -18014864296617),(5, 3, -10586379987550),(4, 1, -9085286347590),(3, 2, -31204684353910),(2, 1, -16152394505026),(1, 1, -17614715981128),(0, 1, -17524161776138)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,36,[]⟩,⟨2,22,[]⟩,⟨3,26,[]⟩]
def batchB003 : List Choice := [⟨5,52,[]⟩,⟨7,21,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩]
def batchB017 : List Choice := [⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB017))⟩
end NOTTKernel.R00132

namespace NOTTKernel.R00132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00132

namespace NOTTKernel.R00132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00132

namespace NOTTKernel.R00132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00132

namespace NOTTKernel.R00132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00132

namespace NOTTKernel.R00132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00132

namespace NOTTKernel.R00132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00132

namespace NOTTKernel.R00132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB017))
end NOTTKernel.R00132

namespace NOTTKernel.R00132
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,0,7,7,9],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00132
