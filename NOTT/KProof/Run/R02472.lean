import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,27,45],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002128673616,[],[[301566400958900000,0,2,3],[308461988089400000,0,3,4],[372602080880100000,0,4,5],[72906729650000000,1,6],[1669367961550000000,1,7],[2660842020000000,1,0],[2660842020000000,1,1],[2660842020000000,1,2],[2660842020000000,1,3],[2660842020000000,1,4],[2660842020000000,1,5]]⟩
def wire : List Int := (([8,2,-4910275341482,27,0,0,0,175823974332,0,0,1,1,0,175557890130,0,1,0,266084202,2,1,1,175557890130,0,1,0,266084202,3,2,1,175291805928,0,2,2,532168404,1,532168404,5,2,1,175291805928,0,1,1,532168404,7,3,1,175025721726] ++ ([0,2,5,798252606,3,798252606,9,2,1,175291805928,0,1,1,3016196177993,11,3,1,175025721726,0,2,9,798252606,3,3016462262195,13,3,1,175025721726,0,2,9,798252606,5,798252606,15,4,1,174759637524,0,3,13,1064336808,11,1064336808,7,1064336808,19,3] ++ [1,175025721726,0,1,3,3085418133500,23,4,1,174759637524,0,2,19,1064336808,7,3085684217702,27,4,1,174759637524,0,2,19,3016728346397,11,1064336808,31,5,1,174493553322,0,3,27,1330421010,23,1330421010,15,1330421010,37,3,1,175025721726,0,1,5,3726819061407,39,4])) ++ ([1,174759637524,0,2,37,1064336808,7,3727085145609,45,4,1,174759637524,0,2,37,1064336808,13,3727085145609,47,5,1,174493553322,0,3,45,1330421010,39,1330421010,15,3727351229811,55,5,1,174493553322,0,2,39,3085950301904,23,1330421010,63,6,1,174227469120,0,3,55,1596505212] ++ ([47,1596505212,31,1596505212,91,5,1,167468964559,0,1,27,36453364825,95,6,1,167202880357,0,2,91,1596505212,31,43744037790,127,7,1,166936796155,0,2,95,1862589414,63,51034710755,173,5,1,7822841369,0,1,45,834683980775,175,6,1,7556757167,0,2,173,1596505212] ++ [47,1001620776930,191,7,1,7290672965,0,2,175,1862589414,63,1168557573085,255,8,1,0,0,2,191,58325383720,127,1335494369240])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,173,175,191,255],27,255,-4910275341482,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,175823974332,0,1232470725047,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,173,175,191,255]⟩] (HAppend.hAppend [⟨1,175557890130,0,1232204640845,[(0, 266084202)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,173,175,191,255]⟩] [⟨2,175557890130,0,1232204640845,[(0, 266084202)],[2,3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,175,191,255]⟩])) (HAppend.hAppend [⟨3,175291805928,0,1231672472441,[(2, 532168404),(1, 532168404)],[3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,175291805928,0,1231672472441,[(1, 532168404)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,173,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,175025721726,0,1230874219835,[(5, 798252606),(3, 798252606)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,175291805928,0,1231672472441,[(1, 3016196177993)],[9,11,13,15,27,31,45,47,63,91,95,127,173,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,175025721726,0,1230874219835,[(9, 798252606),(3, 3016462262195)],[11,15,27,31,47,63,91,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,175025721726,0,1230874219835,[(9, 798252606),(5, 798252606)],[13,15,31,45,47,63,95,127,173,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,174759637524,0,1229809883027,[(13, 1064336808),(11, 1064336808),(7, 1064336808)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,175025721726,0,1230874219835,[(3, 3085418133500)],[19,23,27,31,55,63,91,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,174759637524,0,1229809883027,[(19, 1064336808),(7, 3085684217702)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,174759637524,0,1229809883027,[(19, 3016728346397),(11, 1064336808)],[27,31,63,91,95,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,174493553322,0,1228479462017,[(27, 1330421010),(23, 1330421010),(15, 1330421010)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,175025721726,0,897532795929,[(5, 3726819061407)],[37,39,45,47,55,63,127,173,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,174759637524,0,1063139171074,[(37, 1064336808),(7, 3727085145609)],[39,47,55,63,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,174759637524,0,896468459121,[(37, 1064336808),(13, 3727085145609)],[45,47,63,127,173,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,174493553322,0,1061808750064,[(45, 1330421010),(39, 1330421010),(15, 3727351229811)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,174493553322,0,1228479462017,[(39, 3085950301904),(23, 1330421010)],[55,63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,174227469120,0,1226882956805,[(55, 1596505212),(47, 1596505212),(31, 1596505212)],[63,127,191,255]⟩] (List.replicate 27 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,167468964559,0,1338953463866,[(27, 36453364825)],[91,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,167202880357,0,1337356958654,[(91, 1596505212),(31, 43744037790)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,166936796155,0,1335494369240,[(95, 1862589414),(63, 51034710755)],[127,255]⟩] (List.replicate 45 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,7822841369,0,61784478346,[(45, 834683980775)],[173,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,7556757167,0,60187973134,[(173, 1596505212),(47, 1001620776930)],[175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,7290672965,0,58325383720,[(175, 1862589414),(63, 1168557573085)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(191, 58325383720),(127, 1335494369240)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,173,175,191]⟩
def initial : Sparse.Cells := [(26, 125, 26833100386380),(25, 60, 19862083251408),(24, 18, 14378407052697),(23, 3, 1974934879931),(22, 65, -83335639888828),(21, 23, -41892668816749),(20, 5, -3108245863452),(19, 42, -43629268480311),(18, 9, -1490894542818),(17, 15, -2625628996820),(16, 3, -529117062394),(15, 4, -4726374762644),(14, 1, -1182658027469),(13, 18, -39579798159577),(12, 5, -3290512687577),(11, 5, -9114973092840),(10, 2, -3648117910752),(9, 8, -27198259957340),(8, 2, -6801693662951),(7, 3, -5679044480043),(6, 1, -1893813079287),(5, 3, -14726036508810),(4, 1, -4909477088876),(3, 2, -9818954177752),(2, 1, -4910009257280),(1, 1, -4910009257280),(0, 1, -4910275341482)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,88,[]⟩]
def batchB001 : List Choice := [⟨3,61,[]⟩]
def hB002P00000_2 : List Nat := [105,129,136,146,157]
def batchB002 : List Choice := [⟨5,164,(HAppend.hAppend [] hB002P00000_2)⟩]
def batchB003 : List Choice := [⟨7,40,[34]⟩,⟨9,44,[]⟩]
def batchB005 : List Choice := [⟨11,21,[]⟩,⟨13,30,[24]⟩,⟨15,16,[10]⟩,⟨19,4,[]⟩,⟨23,8,[]⟩,⟨27,4,[]⟩,⟨31,5,[]⟩]
def batchB012 : List Choice := [⟨37,1,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨91,2,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨173,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB012)))⟩
end NOTTKernel.R02472

namespace NOTTKernel.R02472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02472

namespace NOTTKernel.R02472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02472

namespace NOTTKernel.R02472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02472

namespace NOTTKernel.R02472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02472

namespace NOTTKernel.R02472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02472

namespace NOTTKernel.R02472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 241383066444618446229834926915266888270858025657605352802739707565780259848358028841485063934741120164336010886997605190086333588181361840356142566944557819795222732495639111698752724037005577418677004885621187945563500250624505004124926487157567056488124803942682097216331551825585113578443469280410474244074237313775504358044474750717270013216633410052662350122752490725539915391872726892769769986388832215537871509326538165303880988492528756113909223900579578829734155846648419313948576665942097895940913046000804204892284322933690246825312804303410346660639487641415434507166116404781575983366170)] 8 14358725343344087233738757)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 8, 83968698861263319960143293430021097970765973309012891079007439102668249437808658686562309522751219624422742717911937435803590991443890330558151006995638897149433725963721009071479664772753271502885154048350561511142107640267945915794700074745333991346153933478497505306)] 3 398522391),(Sparse.frame 126 [(2251799813685248, 13, 10156070704373293344771062949855894928733155261691543558888627890899525451256922376877864285167957028516391725325427801460192475281151030944910724341681153343636660794263769815989837104119820737105231950522829488769012717542083135934781323539418641654099729913856192518083271091741886574864855900426237210622267556593267664353265836884075042693878225712848427842662629544517307935105550660620551433596327471886466632371614837425746680840218)] 2 194591),(Sparse.frame 127 [(1125899906842624, 18, 241383066444618446229834926915266888270858025657605352802739707565780259848358028841485063934741120164336010886997605190086333588181361840356142566944557819795222732495639111698752724037005577418677004885621187945563500250624505004124926487157567056488124803942682097216331551825585113578443469280410474244074237313775504358044474750717270013216633410052662350122752490725539915391872726892769769986388832215537871509326538165303880988492528756113909223900579578829734155846648419313948576665942097895940913046000804204892284322933690246825312804303410346660639487641415434507166116404781575983366170)] 6 3423386894069692429)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 hB002P00000_2 [] 164 :=
  FilterStep.segment view sB002P00000_1 96 hB002P00000_2 [] 68 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02472

namespace NOTTKernel.R02472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R02472

namespace NOTTKernel.R02472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02472

namespace NOTTKernel.R02472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02472

namespace NOTTKernel.R02472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02472

namespace NOTTKernel.R02472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB012)))
end NOTTKernel.R02472

namespace NOTTKernel.R02472
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,27,45],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02472
