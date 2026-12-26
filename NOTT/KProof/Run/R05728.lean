import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,79],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040598353575,[],[[32678782752280000,7,4,5],[318607683217300000,4,5,6],[297072353795000000000,5,3,6],[359968060425000000000,5,6,7],[2889004478378000000,27,8688],[50747941970000000,1,0],[50747941970000000,1,1],[50747941970000000,1,2],[50747941970000000,1,3],[50747941970000000,1,4],[50747941970000000,1,5],[50747941970000000,1,6],[50747941970000000,1,7]]⟩
def wire : List Int := (([8,6,-23009818342720,25,0,0,0,2929602831951,-17334026870268,0,1,1,0,3221600391549,-17334026870268,1,0,-291997559598,2,1,1,2924528037754,0,1,0,5074794197,3,2,1,3216525597352,0,2,2,-583995119196,1,10149588394,5,2,1,3216525597352,-17334026870268,1,1,10149588394,7,3,1,4255628341846] ++ ([0,2,5,-3117308233482,3,-3117308233482,9,2,1,2622380889762,-17334026870268,1,1,1198439003574,11,3,1,3209220549373,0,2,9,-1760518978833,3,21915143937,13,3,1,2617306095565,-17334026870268,2,9,15224382591,5,1797658505361,15,4,1,4248323293867,0,3,13,-6524068793208,11,-4156410977976,7,29220191916,23,4] ++ [1,170444127114,0,1,7,16340736858928,31,5,1,163139079135,0,2,23,36525239895,15,20425921073660,39,4,1,4100408597322,0,1,7,620878978096,47,5,1,4093103549343,0,2,39,36525239895,15,776098722620,55,5,1,15224382590,0,2,39,20425921073660,23,776098722620,63,6,1,7919334611])) ++ ([0,3,55,43830287874,47,24511105288392,31,931318467144,75,4,1,5735412426912,0,1,11,-10104767510156,79,5,1,6774515171406,0,2,75,-5195513722470,15,-12630959387695,95,6,1,2689330956674,0,2,79,24511105288392,31,-15157151265234,111,6,1,6619295426882,0,2,79,931318467144,47,-15157151265234,127,7] ++ ([1,2534111212150,0,3,111,28596289503124,95,1086538211668,63,-17683343142773,207,6,1,4240403959256,0,1,79,15204667272900,223,7,1,155219744524,0,2,207,28596289503124,95,17738778485050,239,7,1,4085184214732,0,2,207,1086538211668,111,17738778485050,255,8,1,0,0,3,239,32681473717856,223,1241757956192] ++ [127,20272889697200])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255],25,255,-23009818342720,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2929602831951,-17334026870268,16053983865368,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] [⟨1,3221600391549,-17334026870268,16643053778761,[(0, -291997559598)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2924528037754,0,16048909071171,[(0, 5074794197)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,3216525597352,0,16632904190367,[(2, -583995119196),(1, 10149588394)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3216525597352,-17334026870268,16632904190367,[(1, 10149588394)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4255628341846,0,19750212423849,[(5, -3117308233482),(3, -3117308233482)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2622380889762,-17334026870268,17437941684614,[(1, 1198439003574)],[9,11,13,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3209220549373,0,19790375117255,[(9, -1760518978833),(3, 21915143937)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2617306095565,-17334026870268,17422717302023,[(9, 15224382591),(5, 1797658505361)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4248323293867,0,23946786095231,[(13, -6524068793208),(11, -4156410977976),(7, 29220191916)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,170444127114,0,3409475564921,[(7, 16340736858928)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,163139079135,0,3520865021571,[(23, 36525239895),(15, 20425921073660)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,4100408597322,0,23059297915961,[(7, 620878978096)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4093103549343,0,27100651842819,[(39, 36525239895),(15, 776098722620)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,15224382590,0,2633376842301,[(39, 20425921073660),(23, 776098722620)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,7919334611,0,2589546554427,[(55, 43830287874),(47, 24511105288392),(31, 931318467144)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨16,5735412426912,0,38296128007164,[(11, -10104767510156)],[75,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,6774515171406,0,43491641729634,[(75, -5195513722470),(15, -12630959387695)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,2689330956674,0,18980536441242,[(79, 24511105288392),(31, -15157151265234)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,6619295426882,0,48869179200324,[(79, 931318467144),(47, -15157151265234)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,2534111212150,0,20272889697200,[(111, 28596289503124),(95, 1086538211668),(63, -17683343142773)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨21,4240403959256,0,29838047459316,[(79, 15204667272900)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,155219744524,0,1241757956192,[(207, 28596289503124),(95, 17738778485050)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,4085184214732,0,32681473717856,[(207, 1086538211668),(111, 17738778485050)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 32681473717856),(223, 1241757956192),(127, 20272889697200)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(24, 138, 555201085997210),(23, 33, -751377756590303),(22, 33, 14965315100257),(21, 11, -269633986205555),(20, 72, -1287501175954728),(19, 22, -883948817384196),(18, 22, -420213009899652),(17, 11, -436885326207455),(16, 3, -101014773101814),(15, 28, -141227950398660),(14, 6, -44557085092114),(13, 11, -290579330397751),(12, 3, -77661359061725),(11, 11, -86221177946935),(10, 3, -30501785419229),(9, 8, -219236336836671),(8, 2, -78250214065252),(7, 3, -70700470571346),(6, 1, -39437403769012),(5, 3, -79523995996013),(4, 1, -40625693184192),(3, 2, -46880404981643),(2, 1, -23004743548523),(1, 1, -40635842772586),(0, 1, -40343845212988)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,27,[]⟩,⟨3,26,[]⟩]
def batchB002 : List Choice := [⟨5,79,[]⟩]
def batchB003 : List Choice := [⟨7,24,[]⟩,⟨9,34,[]⟩,⟨11,7,[]⟩,⟨13,12,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,21,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R05728

namespace NOTTKernel.R05728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05728

namespace NOTTKernel.R05728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05728

namespace NOTTKernel.R05728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05728

namespace NOTTKernel.R05728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05728

namespace NOTTKernel.R05728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05728

namespace NOTTKernel.R05728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05728

namespace NOTTKernel.R05728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05728

namespace NOTTKernel.R05728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB008))
end NOTTKernel.R05728

namespace NOTTKernel.R05728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,79],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05728
