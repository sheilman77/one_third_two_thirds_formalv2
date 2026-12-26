import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,11,79],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042337858065,[],[[30460050376300000,7,4,5],[327248371969600000,4,5,6],[324941162374000000000,5,3,6],[409027522978000000000,5,6,7],[2947542557323000000,27,8688],[52922322580000000,1,0],[52922322580000000,1,1],[52922322580000000,1,2],[52922322580000000,1,3],[52922322580000000,1,4],[52922322580000000,1,5],[52922322580000000,1,6],[52922322580000000,1,7]]⟩
def wire : List Int := (([8,6,-23568904099444,27,0,0,0,2989880415384,-17685255343938,0,1,1,0,3309529345500,-17685255343938,1,0,-319648930116,2,1,1,2984588183126,0,1,0,5292232258,3,2,1,3304237113242,0,2,2,-639297860232,1,10584464516,5,2,1,4299558480139,-17685255343938,1,1,-1980058269278,7,3,1,4294266247881] ++ ([0,2,5,15876696774,3,-2970087403917,9,2,1,2654354788494,-17685255343938,1,1,1310349114012,11,3,1,3296326894008,0,2,9,-1925916316542,3,23730657702,13,3,1,3644383923133,-17685255343938,2,9,-2970087403917,5,1965523671018,15,4,1,4286356028647,0,3,13,-2567888422056,11,-3960116538556,7,31640876936,23,4] ++ [1,485884425891,0,1,7,15233527287960,31,5,1,477974206657,0,2,23,39551096170,15,19041909109950,37,3,1,3829550751022,-17685255343938,1,5,1410023187351,39,4,1,3824258518764,0,2,37,21168929032,7,1880030916468,45,4,1,3174376194016,-17685255343938,2,37,2620698228024,13,1880030916468,47,5,1,3816348299530])) ++ ([0,3,45,-3209860527570,39,39551096170,15,2350038645585,55,5,1,15876696774,0,2,39,19041909109950,23,2350038645585,63,6,1,7966477540,0,3,55,47461315404,47,22850290931940,31,2820046374702,75,4,1,5832167683071,0,1,11,-10143363156252,79,5,1,6822196817710,0,2,75,-4950145673195,15,-12679203945315] ++ ([95,6,1,3013814995720,0,2,79,22850290931940,31,-15215044734378,111,6,1,6352189088593,0,2,79,2820046374702,47,-15215044734378,127,7,1,2543807266603,0,3,111,26658672753930,95,3290054103819,63,-17750885523441,207,6,1,4278389551107,0,1,79,15262843599618,223,7,1,470007729117,0,2,207,26658672753930] ++ [95,17806650866221,239,7,1,3808381821990,0,2,207,3290054103819,111,17806650866221,255,8,1,0,0,3,239,30467054575920,223,3760061832936,127,20350458132824])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,207,223,239,255],27,255,-23568904099444,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2989880415384,-17685255343938,16626506826441,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3309529345500,-17685255343938,17271096918931,[(0, -319648930116)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,207,223,239,255]⟩] [⟨2,2984588183126,0,16621214594183,[(0, 5292232258)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,3304237113242,0,17260512454415,[(2, -639297860232),(1, 10584464516)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4299558480139,-17685255343938,20246476555106,[(1, -1980058269278)],[5,7,13,15,23,31,37,39,45,47,55,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4294266247881,0,20230599858332,[(5, 15876696774),(3, -2970087403917)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2654354788494,-17685255343938,18575495238937,[(1, 1310349114012)],[9,11,13,15,31,45,47,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3296326894008,0,20501411555479,[(9, -1925916316542),(3, 23730657702)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3644383923133,-17685255343938,21893639671979,[(9, -2970087403917),(5, 1965523671018)],[13,15,31,45,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4286356028647,0,24461528094035,[(13, -2567888422056),(11, -3960116538556),(7, 31640876936)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,485884425891,0,4997072570372,[(7, 15233527287960)],[23,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,477974206657,0,5419618984085,[(23, 39551096170),(15, 19041909109950)],[31,63,95,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3829550751022,-17685255343938,21710111963769,[(5, 1410023187351)],[37,39,45,47,55,63,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,3824258518764,0,21688943034737,[(37, 21168929032),(7, 1880030916468)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3174376194016,-17685255343938,22240003013753,[(37, 2620698228024),(13, 1880030916468)],[45,47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3816348299530,0,25449863541323,[(45, -3209860527570),(39, 39551096170),(15, 2350038645585)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,15876696774,0,2647033924787,[(39, 19041909109950),(23, 2350038645585)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,7966477540,0,2599572609383,[(55, 47461315404),(47, 22850290931940),(31, 2820046374702)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨18,5832167683071,0,39466857957902,[(11, -10143363156252)],[75,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,6822196817710,0,44417003631097,[(75, -4950145673195),(15, -12679203945315)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3013814995720,0,21566712699157,[(79, 22850290931940),(31, -15215044734378)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6352189088593,0,47009130886754,[(79, 2820046374702),(47, -15215044734378)],[111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,2543807266603,0,20350458132824,[(111, 26658672753930),(95, 3290054103819),(63, -17750885523441)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4278389551107,0,30418734586866,[(79, 15262843599618)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,470007729117,0,3760061832936,[(207, 26658672753930),(95, 17806650866221)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,3808381821990,0,30467054575920,[(207, 3290054103819),(111, 17806650866221)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 30467054575920),(223, 3760061832936),(127, 20350458132824)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(26, 151, 640771984318479),(25, 37, -781876866384281),(24, 33, -39703686134611),(23, 11, -270144323351976),(22, 81, -1437397631717301),(21, 26, -1010896060696060),(20, 22, -454551082132727),(19, 11, -438035602947774),(18, 3, -102967626677904),(17, 33, -151677948501159),(16, 7, -49626567597336),(15, 15, -375655296854338),(14, 3, -120584973029626),(13, 4, -98671114135411),(12, 1, -42143843455425),(11, 11, -100503187358135),(10, 3, -34173205838480),(9, 8, -218783907687765),(8, 2, -84821889635161),(7, 3, -72537537209148),(6, 1, -40263459259486),(5, 3, -79873787702360),(4, 1, -43553866642776),(3, 2, -48080878292462),(2, 1, -23563611867186),(1, 1, -41573808373498),(0, 1, -41254159443382)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,25,[]⟩,⟨3,24,[]⟩]
def batchB002 : List Choice := [⟨5,88,[]⟩]
def batchB003 : List Choice := [⟨7,24,[]⟩,⟨9,28,[]⟩,⟨11,5,[]⟩,⟨13,10,[]⟩,⟨15,4,[]⟩]
def batchB008 : List Choice := [⟨23,20,[]⟩,⟨31,4,[]⟩,⟨37,13,[]⟩,⟨39,6,[]⟩,⟨45,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R05502

namespace NOTTKernel.R05502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05502

namespace NOTTKernel.R05502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05502

namespace NOTTKernel.R05502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05502

namespace NOTTKernel.R05502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05502

namespace NOTTKernel.R05502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05502

namespace NOTTKernel.R05502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05502

namespace NOTTKernel.R05502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05502

namespace NOTTKernel.R05502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB008))
end NOTTKernel.R05502

namespace NOTTKernel.R05502
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,11,79],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05502
