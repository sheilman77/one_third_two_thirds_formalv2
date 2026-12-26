import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08110
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,11,239],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025872464592,[],[[10664102027730000,7,4,5],[154649794825100000,4,5,6],[36935459244880000,7,6,7],[20421132278930000000,1,8],[1654307414883000000000,5,7,8],[28747182880000000,1,0],[28747182880000000,1,1],[28747182880000000,1,2],[28747182880000000,1,3],[28747182880000000,1,4],[28747182880000000,1,5],[28747182880000000,1,6],[28747182880000000,1,7]]⟩
def wire : List Int := ((([9,7,-19103847408467,34,0,0,0,2065110974195,0,0,1,1,0,2062236255907,0,1,0,2874718288,2,1,0,2062236255907,0,1,0,2874718288,3,2,1,2059361537619,0,2,2,5749436576,1,5749436576,5,2,1,2437002844151,0,1,1,-749533176488,7,3,1,2434128125863] ++ [0,2,5,8624154864,3,-1124299764732,11,3,1,4741410124379,0,1,3,-8046145760280,15,4,1,5116176712623,0,2,11,-1499066352976,7,-10728194347040,21,3,1,1102661667191,0,1,5,4003023530880,23,4,1,1099786948903,0,2,21,11498873152,7,5337364707840,31,5,1,3781835535663,0,2]) ++ ([23,-13410242933800,15,6671705884800,37,3,1,1841455329753,0,1,5,1786642543194,39,4,1,1838580611465,0,2,37,11498873152,7,2382190057592,47,5,1,4520629198225,0,2,39,-13410242933800,15,2977737571990,53,4,1,507114152793,0,2,37,5337364707840,21,2382190057592,55,5,1,504239434505,0,3] ++ [53,14373591440,39,6671705884800,23,2977737571990,63,6,1,3186288021265,0,3,55,-16092291520560,47,8006047061760,31,3573285086388,75,4,1,1560871539690,0,1,11,12722154338756,79,5,1,1935638127934,0,2,75,-1873832941220,15,15902692923445,95,6,1,601296950974,0,2,79,8006047061760,31,19083231508134,111,6])) ++ (([1,1340090613536,0,2,79,3573285086388,47,19083231508134,127,7,1,5749436576,0,3,111,9340388238720,95,4168832600786,63,22263770092823,139,4,1,5123466500813,0,1,11,-1528225505736,143,5,1,5498233089057,0,2,139,-1873832941220,15,-1910281882170,159,6,1,4163891912097,0,2,143,8006047061760,31,-2292338258604] ++ [175,6,1,4902685574659,0,2,143,3573285086388,47,-2292338258604,191,7,1,3568344397699,0,3,175,9340388238720,159,4168832600786,63,-2674394635038,203,5,1,1942927916124,0,2,139,15902692923445,75,-1910281882170,207,6,1,2317694504368,0,3,203,-2248599529464,143,19083231508134,79,-2292338258604,223,7,1,983353327408]) ++ ([0,3,207,9340388238720,159,22263770092823,95,-2674394635038,239,7,1,1722146989970,0,3,207,4168832600786,175,22263770092823,111,-2674394635038,255,8,1,387805813010,0,4,239,10674729415680,223,4764380115184,191,25444308677512,127,-3056451011472,495,8,1,1334341176960,0,1,239,3102446504080,511,9,1,0,0,2] ++ [495,12009070592640,255,3490252317090])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,495,511],34,511,-19103847408467,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2065110974195,0,12258208599593,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,495,511]⟩] [⟨1,2062236255907,0,12255333881305,[(0, 2874718288)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,495,511]⟩]) (HAppend.hAppend [⟨2,2062236255907,0,13801831829555,[(0, 2874718288)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,495,511]⟩] [⟨3,2059361537619,0,13796082392979,[(2, 5749436576),(1, 5749436576)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2437002844151,0,13004867057793,[(1, -749533176488)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2434128125863,0,14920382157711,[(5, 8624154864),(3, -1124299764732)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4741410124379,0,23457002365700,[(3, -8046145760280)],[11,15,31,47,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5116176712623,0,28511373891609,[(11, -1499066352976),(7, -10728194347040)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1102661667191,0,9001843526913,[(5, 4003023530880)],[21,23,31,53,55,63,95,127,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1099786948903,0,9583017449871,[(21, 11498873152),(7, 5337364707840)],[23,31,55,63,95,127,159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3781835535663,0,23685865414538,[(23, -13410242933800),(15, 6671705884800)],[31,63,95,127,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,1841455329753,0,11957018177161,[(5, 1786642543194)],[37,39,47,53,55,63,111,127,175,191,239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,1838580611465,0,13276985762681,[(37, 11498873152),(7, 2382190057592)],[39,47,55,63,111,127,175,191,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4520629198225,0,28857421052472,[(39, -13410242933800),(15, 2977737571990)],[47,63,111,127,175,191,239,255,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,507114152793,0,6619653469321,[(37, 5337364707840),(21, 2382190057592)],[53,55,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,504239434505,0,6605279877881,[(53, 14373591440),(39, 6671705884800),(23, 2977737571990)],[55,63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3186288021265,0,22697571398441,[(55, -16092291520560),(47, 8006047061760),(31, 3573285086388)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨17,1560871539690,0,10734848026944,[(11, 12722154338756)],[75,79,95,111,127,203,207,223,239,255,495,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,1935638127934,0,12608680968164,[(75, -1873832941220),(15, 15902692923445)],[79,95,111,127,207,223,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,601296950974,0,4602633906404,[(79, 8006047061760),(31, 19083231508134)],[95,127,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1340090613536,0,9774189544338,[(79, 3573285086388),(47, 19083231508134)],[111,127,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5749436576,0,433801305618,[(111, 9340388238720),(95, 4168832600786),(63, 22263770092823)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨22,5123466500813,0,31249114064975,[(11, -1528225505736)],[139,143,159,175,191,203,207,223,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,5498233089057,0,36678252179128,[(139, -1873832941220),(15, -1910281882170)],[143,159,175,191,207,223,239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,4163891912097,0,30518402525097,[(143, 8006047061760),(31, -2292338258604)],[159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,4902685574659,0,36428751825593,[(143, 3573285086388),(47, -2292338258604)],[175,191,239,255,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,3568344397699,0,28934560994602,[(175, 9340388238720),(159, 4168832600786),(63, -2674394635038)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨27,1942927916124,0,15346421141530,[(139, 15902692923445),(75, -1910281882170)],[203,207,223,239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,2317694504368,0,17595020670994,[(203, -2248599529464),(143, 19083231508134),(79, -2292338258604)],[207,223,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,983353327408,0,8254632432274,[(207, 9340388238720),(159, 22263770092823),(95, -2674394635038)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,1722146989970,0,14164981732770,[(207, 4168832600786),(175, 22263770092823),(111, -2674394635038)],[239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,387805813010,0,3490252317090,[(239, 10674729415680),(223, 4764380115184),(191, 25444308677512),(127, -3056451011472)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 239 (default : Site)) [⟨32,1334341176960,0,12009070592640,[(239, 3102446504080)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨33,0,0,0,[(495, 12009070592640),(255, 3490252317090)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,495]⟩
def initial : Sparse.Cells := [(33, 270, 763789848609168),(32, 50, -370693682718574),(31, 220, -233825508064058),(30, 50, -525816007922574),(29, 50, -311565845779594),(28, 18, -272854599672707),(27, 4, -58192796306942),(26, 60, -1414915363241500),(25, 16, -475688082003138),(24, 16, -415107001673054),(23, 7, -220384645855839),(22, 2, -57339189039238),(21, 60, -96755227625990),(20, 16, -165742320385437),(19, 16, -105161240055353),(18, 7, -102819012138780),(17, 2, -28838429350254),(16, 28, -665384763216340),(15, 10, -118856808997394),(14, 2, -26191790893828),(13, 9, -259685387424579),(12, 4, -71186722026018),(11, 1, -18063863323473),(10, 9, -230133640922099),(9, 4, -60104817087588),(8, 1, -15847482335787),(7, 5, -149746381523311),(6, 2, -54282738027766),(5, 3, -60280927748473),(4, 1, -19850505866667),(3, 2, -38190446507206),(2, 1, -19100972690179),(1, 1, -19100972690179),(0, 1, -19103847408467)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,18,[]⟩,⟨5,32,[]⟩,⟨7,10,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,18,[]⟩]
def batchB006 : List Choice := [⟨23,10,[]⟩,⟨31,2,[]⟩,⟨37,10,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,6,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨75,7,[]⟩,⟨79,6,[]⟩,⟨95,4,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R08110

namespace NOTTKernel.R08110
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08110

namespace NOTTKernel.R08110
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08110

namespace NOTTKernel.R08110
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08110

namespace NOTTKernel.R08110
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08110

namespace NOTTKernel.R08110
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08110

namespace NOTTKernel.R08110
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R08110

namespace NOTTKernel.R08110
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,11,239],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08110
