import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,47,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041381877780,[],[[50000000000000000,7,5,6],[30540089670220000000,1,8],[1950589019398000000000,5,6,8],[45979864200000000,1,0],[45979864200000000,1,1],[45979864200000000,1,2],[45979864200000000,1,3],[45979864200000000,1,4],[45979864200000000,1,5],[45979864200000000,1,6],[45979864200000000,1,7]]⟩
def wire : List Int := (([9,7,-30189336511759,29,0,0,0,3090792858382,0,0,1,1,0,3086194871962,0,1,0,4597986420,2,1,0,3086194871962,0,1,0,4597986420,3,2,1,3081596885542,0,2,2,9195972840,1,9195972840,5,2,1,6274935904940,0,1,1,-6377482065956,7,3,1,6270337918520] ++ ([0,2,5,13793959260,3,-9566223098934,11,3,1,3076998899122,0,1,3,13793959260,15,4,1,6265739932100,0,2,11,-12754964131912,7,18391945680,21,3,1,6270337918520,0,1,5,13793959260,23,4,1,6265739932100,0,2,21,18391945680,7,18391945680,31,5,1,6261141945680,0,2] ++ [23,22989932100,15,22989932100,47,5,1,18391945680,0,1,15,31236739932100,63,6,1,13793959260,0,2,47,27587918520,31,37484087918520,69,3,1,7369159879724,0,1,5,-3282671924352,71,4,1,7364561893304,0,2,69,18391945680,7,-4376895899136,79,5,1,7359963906884,0,2,71,22989932100])) ++ ([15,-5471119873920,85,4,1,7364561893304,0,2,69,18391945680,21,-4376895899136,87,5,1,7359963906884,0,3,85,22989932100,71,22989932100,23,-5471119873920,95,6,1,7355365920464,0,3,87,27587918520,79,27587918520,31,-6565343848704,111,6,1,1112615920464,0,2,79,37484087918520,47,-6565343848704,127,7] ++ ([1,1108017934044,0,3,111,32185904940,95,43731435904940,63,-7659567823488,175,6,1,13793959260,0,1,47,27587918520,191,7,1,9195972840,0,2,175,32185904940,63,32185904940,239,7,1,1108017934044,0,2,175,-7659567823488,111,32185904940,255,8,1,1103419947624,0,3,239,36783891360,191,-8753791798272] ++ [127,36783891360,343,6,1,6256543959260,0,1,87,6620519685744,351,7,1,6251945972840,0,2,343,32185904940,95,7723939633368,383,8,1,4597986420,0,2,351,49978783891360,127,8827359580992,511,9,1,0,0,2,383,41381877780,255,9930779528616])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,343,351,383,511],29,511,-30189336511759,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3090792858382,0,19746125272512,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,343,351,383,511]⟩] (HAppend.hAppend [⟨1,3086194871962,0,19741527286092,[(0, 4597986420)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,343,351,383,511]⟩] [⟨2,3086194871962,0,19741527286092,[(0, 4597986420)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,343,351,383,511]⟩])) (HAppend.hAppend [⟨3,3081596885542,0,19732331313252,[(2, 9195972840),(1, 9195972840)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6274935904940,0,32505687390844,[(1, -6377482065956)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,343,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6270337918520,0,32491893431584,[(5, 13793959260),(3, -9566223098934)],[7,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,343,351,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3076998899122,0,19718537353992,[(3, 13793959260)],[11,15,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6265739932100,0,32473501485904,[(11, -12754964131912),(7, 18391945680)],[15,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6270337918520,0,38734643431584,[(5, 13793959260)],[21,23,31,63,85,87,95,127,191,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6265739932100,0,38716251485904,[(21, 18391945680),(7, 18391945680)],[23,31,63,87,95,127,191,255,343,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6261141945680,0,38693261553804,[(23, 22989932100),(15, 22989932100)],[31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,18391945680,0,1236761553804,[(15, 31236739932100)],[47,63,111,127,175,191,239,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,13793959260,0,1209173635284,[(47, 27587918520),(31, 37484087918520)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,7369159879724,0,46426397160012,[(5, -3282671924352)],[69,71,79,85,87,95,111,127,239,255,343,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,7364561893304,0,46408005214332,[(69, 18391945680),(7, -4376895899136)],[71,79,87,95,111,127,239,255,343,351,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,7359963906884,0,46385015282232,[(71, 22989932100),(15, -5471119873920)],[79,95,111,127,239,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,7364561893304,0,52650755214332,[(69, 18391945680),(21, -4376895899136)],[85,87,95,127,255,343,351,383,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,7359963906884,0,52627765282232,[(85, 22989932100),(71, 22989932100),(23, -5471119873920)],[87,95,127,255,343,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,7355365920464,0,52600177363712,[(87, 27587918520),(79, 27587918520),(31, -6565343848704)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1112615920464,0,8900927363712,[(79, 37484087918520),(47, -6565343848704)],[111,127,239,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1108017934044,0,8868741458772,[(111, 32185904940),(95, 43731435904940),(63, -7659567823488)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,13793959260,0,1209173635284,[(47, 27587918520)],[175,191,239,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,9195972840,0,1176987730344,[(175, 32185904940),(63, 32185904940)],[191,255,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1108017934044,0,9967563419976,[(175, -7659567823488),(111, 32185904940)],[239,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,1103419947624,0,9930779528616,[(239, 36783891360),(191, -8753791798272),(127, 36783891360)],[255,511]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,6256543959260,0,50052351674080,[(87, 6620519685744)],[343,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,6251945972840,0,50020165769140,[(343, 32185904940),(95, 7723939633368)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,4597986420,0,41381877780,[(351, 49978783891360),(127, 8827359580992)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨28,0,0,0,[(383, 41381877780),(255, 9930779528616)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,343,351,383]⟩
def initial : Sparse.Cells := [(28, 188, 824931720835608),(27, 94, 699161784283742),(26, 38, -1375928318861850),(25, 10, -357789129133270),(24, 94, -811613235649358),(23, 19, -222495233999485),(22, 19, -107118928073065),(21, 5, -45488568295063),(20, 56, -318435821261640),(19, 14, -139159429256142),(18, 28, -1234731358512284),(17, 10, -423994325990710),(16, 2, -80751823101138),(15, 9, -398062993391639),(14, 4, -168989146202276),(13, 1, -39844892515647),(12, 14, -62241891971862),(11, 5, -45626507887663),(10, 9, -354110114943479),(9, 4, -152506816784216),(8, 1, -36548426632035),(7, 5, -201810207548163),(6, 2, -60323497186478),(5, 3, -116031957934901),(4, 1, -36562220591295),(3, 2, -60351085104998),(2, 1, -30184738525339),(1, 1, -30184738525339),(0, 1, -30189336511759)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,49,[]⟩,⟨5,24,[]⟩]
def batchB002 : List Choice := [⟨7,27,[]⟩,⟨11,35,[]⟩,⟨15,27,[]⟩]
def batchB005 : List Choice := [⟨21,5,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩]
def batchB008 : List Choice := [⟨47,93,[1,2,3,4,44,59,60,77,78,79]⟩]
def batchB009 : List Choice := [⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,17,[1,2,3]⟩,⟨191,1,[]⟩,⟨239,1,[]⟩,⟨255,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB005 (HAppend.hAppend batchB008 batchB009)))⟩
end NOTTKernel.R09076

namespace NOTTKernel.R09076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09076

namespace NOTTKernel.R09076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09076

namespace NOTTKernel.R09076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09076

namespace NOTTKernel.R09076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09076

namespace NOTTKernel.R09076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09076

namespace NOTTKernel.R09076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09076

namespace NOTTKernel.R09076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09076

namespace NOTTKernel.R09076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09076

namespace NOTTKernel.R09076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB005 (Sparse.both passB008 passB009)))
end NOTTKernel.R09076

namespace NOTTKernel.R09076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,47,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09076
