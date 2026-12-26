import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10285
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004083182443,[],[[370261521046100000,0,5,6],[370616922192800000,0,6,7],[48975830309100000,0,7,8],[35970729316900000,2,1,2],[2021665363000000,4,6,7],[6424114382150000,7,7,8],[71941458633800000,6,8],[4536869380000000,1,0],[4536869380000000,1,1],[4536869380000000,1,2],[4536869380000000,1,3],[4536869380000000,1,4],[4536869380000000,1,5],[4536869380000000,1,6],[4536869380000000,1,7],[4536869380000000,1,8]]⟩
def wire : List Int := ((([9,7,-9548899843430,34,0,0,0,723497768777,0,0,1,1,0,723044081839,0,1,0,453686938,2,1,0,3629495501,0,1,0,719868273276,3,2,1,3175808563,0,2,2,907373876,1,1439736546552,5,2,1,1668581900737,0,1,1,-1891075637796,7,3,1,948713627461] ++ [0,2,5,2159604819828,3,-2836613456694,15,4,1,949731712908,0,1,7,-4072341788,23,4,1,948259940523,0,1,7,1814747752,31,5,1,950749798355,0,2,23,-12449289160,15,-5090427235,47,5,1,949278025970,0,1,15,2268434690,63,6,1,950296111417,0,2,47,-6108512682]) ++ ([31,2722121628,79,5,1,927589599956,0,1,15,3813325775221,95,6,1,928607685403,0,2,79,-6108512682,31,3835467888173,111,6,1,927135913018,0,2,79,2722121628,47,132852677712,127,7,1,928153998465,0,3,111,-7126598129,95,3175808566,63,154994790664,159,6,1,166958191480,0,1] ++ [31,8408918863178,191,7,1,166504504542,0,2,159,3175808566,63,9192710470053,223,7,1,144816078528,0,2,159,3857610001125,95,5486541248125,255,8,1,144362391590,0,3,223,3629495504,191,177136903616,127,6270332855000,261,3,1,1524219509147,0,1,5,922845477861,263,4,1,804351235871,0,2])) ++ (([261,2879473093104,7,1067207869451,271,5,1,805369321318,0,2,263,-5090427235,15,1211570261041,279,5,1,803897548933,0,2,263,2268434690,23,1211570261041,287,6,1,806387406765,0,3,279,-14939146992,271,-6108512682,31,1355932652631,303,6,1,804915634380,0,2,271,2722121628,47,1355932652631,319,7] ++ [1,805933719827,0,3,303,-7126598129,287,3175808566,63,1500295044221,335,6,1,783227208366,0,2,271,3835467888173,79,1355932652631,351,7,1,784245293813,0,3,335,-7126598129,287,3857610001125,95,1500295044221,367,7,1,782773521428,0,3,335,3175808566,303,154994790664,111,1500295044221,383,8,1,783791606875]) ++ ([0,4,367,-8144683576,351,3629495504,319,177136903616,127,1644657435811,415,7,1,22595799890,0,2,287,9192710470053,159,1010536741130,447,8,1,22142112952,0,3,415,3629495504,319,9976502076928,191,1154899132720,479,8,1,453686938,0,3,415,3879752114077,351,6270332855000,223,1154899132720,511,9,1,0] ++ [0,4,479,4083182442,447,199279016568,383,7054124461875,255,1299261524310])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,261,263,271,279,287,303,319,335,351,367,383,415,447,479,511],34,511,-9548899843430,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,723497768777,0,5577678742253,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,261,263,271,279,287,303,319,335,351,367,383,415,447,479,511]⟩] [⟨1,723044081839,0,6296639641653,[(0, 453686938)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,261,263,271,279,287,303,319,335,351,367,383,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,3629495501,0,4857810468977,[(0, 719868273276)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,263,271,279,287,303,319,335,351,367,383,415,447,479,511]⟩] [⟨3,3175808563,0,4856903095101,[(2, 907373876),(1, 1439736546552)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,263,271,279,287,303,319,335,351,367,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1668581900737,0,9853121371623,[(1, -1891075637796)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,261,263,271,279,287,303,319,335,351,367,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,948713627461,0,7693516551795,[(5, 2159604819828),(3, -2836613456694)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,263,271,279,287,303,319,335,351,367,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,949731712908,0,7697588893583,[(7, -4072341788)],[15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,948259940523,0,7714862002442,[(7, 1814747752)],[23,31,63,95,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,950749798355,0,7727311291602,[(23, -12449289160),(15, -5090427235)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,949278025970,0,7695320458893,[(15, 2268434690)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,950296111417,0,7724589169974,[(47, -6108512682),(31, 2722121628)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,927589599956,0,6639415050605,[(15, 3813325775221)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,928607685403,0,6645523563287,[(79, -6108512682),(31, 3835467888173)],[95,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,927135913018,0,7562467781181,[(79, 2722121628),(47, 132852677712)],[111,127,255,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,928153998465,0,7569594379310,[(111, -7126598129),(95, 3175808566),(63, 154994790664)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,166958191480,0,1213445253202,[(31, 8408918863178)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,166504504542,0,1354178149288,[(159, 3175808566),(63, 9192710470053)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,144816078528,0,1158982315162,[(159, 3857610001125),(95, 5486541248125)],[223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,144362391590,0,1299261524310,[(223, 3629495504),(191, 177136903616),(127, 6270332855000)],[255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨19,1524219509147,0,10078079356460,[(5, 922845477861)],[261,263,271,279,287,303,319,335,351,367,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,804351235871,0,7198606263356,[(261, 2879473093104),(7, 1067207869451)],[263,271,279,287,303,319,335,351,367,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,805369321318,0,7203696690591,[(263, -5090427235),(15, 1211570261041)],[271,287,303,319,335,351,367,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,803897548933,0,7219498027065,[(263, 2268434690),(23, 1211570261041)],[279,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,806387406765,0,7234437174057,[(279, -14939146992),(271, -6108512682),(31, 1355932652631)],[287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,804915634380,0,7200974568963,[(271, 2722121628),(47, 1355932652631)],[303,319,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,805933719827,0,7231261365491,[(303, -7126598129),(287, 3175808566),(63, 1500295044221)],[319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,783227208366,0,6267289439313,[(271, 3835467888173),(79, 1355932652631)],[335,351,367,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,784245293813,0,6274416037442,[(335, -7126598129),(287, 3857610001125),(95, 1500295044221)],[351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,782773521428,0,7045979778299,[(335, 3175808566),(303, 154994790664),(111, 1500295044221)],[367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,783791606875,0,7054124461875,[(367, -8144683576),(351, 3629495504),(319, 177136903616),(127, 1644657435811)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,22595799890,0,202908512072,[(287, 9192710470053),(159, 1010536741130)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,22142112952,0,199279016568,[(415, 3629495504),(319, 9976502076928),(191, 1154899132720)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,453686938,0,4083182442,[(415, 3879752114077),(351, 6270332855000),(223, 1154899132720)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,0,0,0,[(479, 4083182442),(447, 199279016568),(383, 7054124461875),(255, 1299261524310)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,261,263,271,279,287,303,319,335,351,367,383,415,447,479]⟩
def initial : Sparse.Cells := [(33, 342, 141640964199677),(32, 80, 142158604103450),(31, 80, 11938564037428),(30, 26, -8499198506120),(29, 128, -918861298305238),(28, 26, -187948892886781),(27, 39, -209913834869550),(26, 10, -54159547172946),(25, 39, -359694557729001),(24, 10, -92421939560354),(23, 20, -185030794213603),(22, 7, -64566306237963),(21, 7, -64613402954283),(20, 4, -36325557309036),(19, 1, -10516676316427),(18, 54, -82951934989503),(17, 15, -2168385822682),(16, 15, -26369114601547),(15, 6, -13385834140357),(14, 24, -207613919072074),(13, 6, -51950882411107),(12, 9, -61307082922200),(11, 3, -20462217393767),(10, 9, -95736729543063),(9, 3, -31895389415360),(8, 6, -63839347319425),(7, 3, -31884533450810),(6, 3, -31902194719430),(5, 3, -31889977694066),(4, 1, -11439521794288),(3, 2, -16936833806218),(2, 1, -8829031570154),(1, 1, -9548446156492),(0, 1, -9548899843430)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,56,[]⟩,⟨5,32,[]⟩]
def batchB002 : List Choice := [⟨7,27,[]⟩,⟨15,15,[]⟩,⟨23,11,[]⟩,⟨31,9,[]⟩,⟨47,9,[6]⟩,⟨63,6,[4]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,3,[]⟩,⟨127,2,[]⟩]
def batchB012 : List Choice := [⟨159,69,[1,2,3,10,11,15,16,17,19,20,21,23,24,25,28,29,30,34,35,36,38,39,40,42,43,44,46,47,50,51,52,56,57,59,61,64,66,67,68]⟩,⟨191,2,[]⟩,⟨223,0,[]⟩,⟨255,1,[]⟩,⟨261,7,[]⟩,⟨263,6,[]⟩,⟨271,4,[]⟩]
def batchB019 : List Choice := [⟨279,3,[]⟩,⟨287,2,[]⟩,⟨303,2,[]⟩,⟨319,1,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨415,1,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB012 batchB019))⟩
end NOTTKernel.R10285

namespace NOTTKernel.R10285
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10285

namespace NOTTKernel.R10285
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10285

namespace NOTTKernel.R10285
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10285

namespace NOTTKernel.R10285
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10285

namespace NOTTKernel.R10285
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10285

namespace NOTTKernel.R10285
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10285

namespace NOTTKernel.R10285
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10285

namespace NOTTKernel.R10285
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB012 passB019))
end NOTTKernel.R10285

namespace NOTTKernel.R10285
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10285
