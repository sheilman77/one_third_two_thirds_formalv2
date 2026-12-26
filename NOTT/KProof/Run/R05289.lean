import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05289
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,31,383],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024195704760,[],[[36086410930130000,7,6,7],[31956794534940000,7,7,8],[21511447864860000000,1,9],[1046954237483000000000,5,8,9],[24195704760000000,1,0],[24195704760000000,1,1],[24195704760000000,1,2],[24195704760000000,1,3],[24195704760000000,1,4],[24195704760000000,1,5],[24195704760000000,1,6],[24195704760000000,1,7],[24195704760000000,1,8]]⟩
def wire : List Int := ((([10,2,-22308641608483,34,0,0,0,2172920920768,0,0,1,1,0,2170501350292,0,1,0,2419570476,2,1,1,2170501350292,0,1,0,2419570476,3,2,1,2168081779816,0,2,2,4839140952,1,4839140952,5,2,1,2168081779816,0,1,1,4839140952,7,3,1,2165662209340] ++ [0,2,5,7258711428,3,7258711428,9,2,1,2168081779816,0,1,1,4839140952,11,3,1,2165662209340,0,2,9,7258711428,3,7258711428,13,3,1,2165662209340,0,2,9,7258711428,5,7258711428,15,4,1,2163242638864,0,3,13,9678281904,11,9678281904,7,9678281904,23,4]) ++ ([1,2163242638864,0,1,7,9678281904,31,5,1,4898991177706,0,2,23,-13678742694210,15,-13678742694210,35,3,1,2165662209340,0,1,3,7258711428,39,4,1,2163242638864,0,2,35,9678281904,7,9678281904,43,4,1,2163242638864,0,2,35,9678281904,11,9678281904,47,5,1,2160823068388] ++ [0,3,43,12097852380,39,12097852380,15,12097852380,55,5,1,2160823068388,0,2,39,12097852380,23,12097852380,63,6,1,4896571607230,0,3,55,-16414491233052,47,-16414491233052,31,14517422856,95,6,1,391002770549,0,1,31,27047930442942,127,7,1,388583200073,0,2,95,16936993332,63,31555918850099])) ++ (([159,6,1,4515247118584,0,1,31,2302464354732,191,7,1,4512827548108,0,2,159,16936993332,63,2686208413854,223,7,1,7258711427,0,2,159,31555918850099,95,2686208413854,255,8,1,4839140951,0,3,223,19356563808,191,36063907257256,127,3069952472976,287,6,1,5998342585758,0,1,31,-6596108448312] ++ [319,7,1,5995923015282,0,2,287,16936993332,63,-7695459856364,351,7,1,1490354178601,0,2,287,31555918850099,95,-7695459856364,383,8,1,1487934608125,0,3,351,19356563808,319,36063907257256,127,-8794811264416,415,7,1,5614598526636,0,2,287,2686208413854,159,-7695459856364,447,8,1,5612178956160,0,3]) ++ ([415,19356563808,319,3069952472976,191,-8794811264416,479,8,1,1106610119479,0,3,415,36063907257256,351,3069952472976,223,-8794811264416,511,9,1,1104190549003,0,4,479,21776134284,447,40571895664413,383,3453696532098,255,-9894162672468,895,9,1,383744059122,0,1,383,9937714941027,1023,10,1,0,0,2,895,3837440591220] ++ [511,11041905490030])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023],34,1023,-22308641608483,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2172920920768,0,17246691248716,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩] [⟨1,2170501350292,0,17244271678240,[(0, 2419570476)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend [⟨2,2170501350292,0,17244271678240,[(0, 2419570476)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩] [⟨3,2168081779816,0,17239432537288,[(2, 4839140952),(1, 4839140952)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2168081779816,0,17239432537288,[(1, 4839140952)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2165662209340,0,17232173825860,[(5, 7258711428),(3, 7258711428)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2168081779816,0,17239432537288,[(1, 4839140952)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2165662209340,0,17232173825860,[(9, 7258711428),(3, 7258711428)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2165662209340,0,17232173825860,[(9, 7258711428),(5, 7258711428)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2163242638864,0,17222495543956,[(13, 9678281904),(11, 9678281904),(7, 9678281904)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2163242638864,0,17222495543956,[(7, 9678281904)],[23,31,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4898991177706,0,30901238238166,[(23, -13678742694210),(15, -13678742694210)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2165662209340,0,19380899041869,[(3, 7258711428)],[35,39,43,47,55,63,127,191,255,319,383,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2163242638864,0,19371220759965,[(35, 9678281904),(7, 9678281904)],[39,47,55,63,127,191,255,319,383,447,511,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2163242638864,0,19371220759965,[(35, 9678281904),(11, 9678281904)],[43,47,63,127,191,255,319,383,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,2160823068388,0,19359122907585,[(43, 12097852380),(39, 12097852380),(15, 12097852380)],[47,63,127,191,255,319,383,447,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2160823068388,0,19359122907585,[(39, 12097852380),(23, 12097852380)],[55,63,127,191,255,319,383,447,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,4896571607230,0,35773614140637,[(55, -16414491233052),(47, -16414491233052),(31, 14517422856)],[63,127,191,255,319,383,447,511,895,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,391002770549,0,3853307795224,[(31, 27047930442942)],[95,127,223,255,351,383,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,388583200073,0,4217695290538,[(95, 16936993332),(63, 31555918850099)],[127,255,383,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,4515247118584,0,32723018231469,[(31, 2302464354732)],[159,191,223,255,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,4512827548108,0,37211650074818,[(159, 16936993332),(63, 2686208413854)],[191,255,447,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,7258711427,0,1167099381370,[(159, 31555918850099),(95, 2686208413854)],[223,255,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,4839140951,0,1147742817562,[(223, 19356563808),(191, 36063907257256),(127, 3069952472976)],[255,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,5998342585758,0,45350430946154,[(31, -6596108448312)],[287,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,5995923015282,0,49839062789503,[(287, 16936993332),(63, -7695459856364)],[319,383,447,511,895,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1490354178601,0,13794512096055,[(287, 31555918850099),(95, -7695459856364)],[351,383,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,1487934608125,0,13775155532247,[(351, 19356563808),(319, 36063907257256),(127, -8794811264416)],[383,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,5614598526636,0,47127588881570,[(287, 2686208413854),(159, -7695459856364)],[415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,5612178956160,0,51613801154443,[(415, 19356563808),(319, 3069952472976),(191, -8794811264416)],[447,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,1106610119479,0,11063681624314,[(415, 36063907257256),(351, 3069952472976),(223, -8794811264416)],[479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,1104190549003,0,11041905490030,[(479, 21776134284),(447, 40571895664413),(383, 3453696532098),(255, -9894162672468)],[511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 383 (default : Site)) [⟨32,383744059122,0,3837440591220,[(383, 9937714941027)],[895,1023]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨33,0,0,0,[(895, 3837440591220),(511, 11041905490030)],[1023]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895]⟩
def initial : Sparse.Cells := [(33, 538, 1500227220442304),(32, 118, -307359162413560),(31, 420, -3282831912720696),(30, 66, -621490398562704),(29, 118, -4993865709980566),(28, 22, -893522000051516),(27, 118, -1480009525454746),(26, 22, -303755058282511),(25, 48, -2153991179587628),(24, 11, -468152267508695),(23, 118, -216412187422498),(22, 22, -91672406476629),(21, 48, -1671985152756078),(20, 11, -370267966675211),(19, 48, -331605739644703),(18, 11, -98067839704901),(17, 37, -1401293204320117),(16, 8, -178178784410744),(15, 18, -400902264924174),(14, 5, -111422229518615),(13, 5, -111422229518615),(12, 2, -44588248371254),(11, 11, -395595074577263),(10, 3, -66853337711169),(9, 8, -178275567229784),(8, 2, -44588248371254),(7, 3, -66882372556881),(6, 1, -22301382897055),(5, 3, -66882372556881),(4, 1, -22301382897055),(3, 2, -44602765794110),(2, 1, -22306222038007),(1, 1, -22306222038007),(0, 1, -22308641608483)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,29,[]⟩,⟨3,28,[]⟩,⟨5,26,[]⟩]
def batchB003 : List Choice := [⟨7,24,[]⟩,⟨9,24,[]⟩,⟨11,22,[]⟩,⟨13,21,[]⟩]
def batchB007 : List Choice := [⟨15,20,[]⟩,⟨23,20,[]⟩,⟨31,16,[]⟩,⟨35,7,[]⟩,⟨39,5,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩]
def batchB016 : List Choice := [⟨95,20,[]⟩,⟨127,4,[]⟩,⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨895,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB003) (HAppend.hAppend batchB007 batchB016))⟩
end NOTTKernel.R05289

namespace NOTTKernel.R05289
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05289

namespace NOTTKernel.R05289
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05289

namespace NOTTKernel.R05289
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05289

namespace NOTTKernel.R05289
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05289

namespace NOTTKernel.R05289
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05289

namespace NOTTKernel.R05289
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05289

namespace NOTTKernel.R05289
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05289

namespace NOTTKernel.R05289
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB003) (Sparse.both passB007 passB016))
end NOTTKernel.R05289

namespace NOTTKernel.R05289
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,31,383],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05289
