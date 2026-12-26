import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002941360960,[],[[575851647241700000,0,3,4],[148766499399600000,0,5,6],[144460958746600000,0,6,7],[22859779926900000,2,1,2],[3948177490450000,7,6,7],[45719559853800000,6,7],[3676701200000000,1,0],[3676701200000000,1,1],[3676701200000000,1,2],[3676701200000000,1,3],[3676701200000000,1,4],[3676701200000000,1,5],[3676701200000000,1,6],[3676701200000000,1,7]]⟩
def wire : List Int := (([8,7,-6852112522533,22,0,0,0,460136959497,0,0,1,1,0,459769289377,0,1,0,367670120,2,1,0,2573690839,0,1,0,457563268658,3,2,1,2206020719,0,2,2,735340240,1,915126537316,5,2,1,1057248359985,0,1,1,-1194958141216,7,3,1,599685091327] ++ [0,2,5,1372689805974,3,-1792437211824,15,4,1,599317421207,0,1,7,1470680480,23,4,1,599317421207,0,1,7,5759987152897,31,5,1,598949751087,0,2,23,1838350600,15,1838350600,47,5,1,598949751087,0,1,15,1838350600,63,6,1,598582080967,0,2,47,2206020720]) ++ ([31,2206020720,95,6,1,105632380397,0,1,31,4447569218136,127,7,1,105264710277,0,2,95,2573690840,63,3453221594830,133,3,1,951983649708,0,1,5,1760403718297,135,4,1,494420381050,0,2,133,1830253074632,7,1865668428574,143,5,1,494052710930,0,2,135,1838350600,15,1970933138851] ++ ([151,5,1,494052710930,0,2,135,5760354823017,23,1970933138851,159,6,1,493685040810,0,3,151,2206020720,143,2206020720,31,2076197849128,175,6,1,493685040810,0,2,143,2206020720,47,2076197849128,191,7,1,493317370690,0,3,175,2573690840,159,2573690840,63,2181462559405,223,7,1,367670120] ++ [0,2,159,4940886588826,95,736852971939,255,8,1,0,0,3,223,2941360960,191,3946538965520,127,842117682216])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,133,135,143,151,159,175,191,223,255],22,255,-6852112522533,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,460136959497,0,2966715725920,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,133,135,143,151,159,175,191,223,255]⟩] [⟨1,459769289377,0,3423543654338,[(0, 367670120)],[1,3,5,7,15,23,31,47,63,95,127,133,135,143,151,159,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,2573690839,0,2509152457262,[(0, 457563268658)],[2,3,7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩] (HAppend.hAppend [⟨3,2206020719,0,2508417117022,[(2, 735340240),(1, 915126537316)],[3,7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1057248359985,0,5673544134820,[(1, -1194958141216)],[5,7,15,23,31,47,63,95,127,133,135,143,151,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,599685091327,0,4300854328846,[(5, 1372689805974),(3, -1792437211824)],[7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,599317421207,0,4299383648366,[(7, 1470680480)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,599317421207,0,4299383648366,[(7, 5759987152897)],[23,31,63,95,127,151,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,598949751087,0,4297545297766,[(23, 1838350600),(15, 1838350600)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,598949751087,0,4297545297766,[(15, 1838350600)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,598582080967,0,4295339277046,[(47, 2206020720),(31, 2206020720)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,105632380397,0,739794332899,[(31, 4447569218136)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,105264710277,0,842117682216,[(95, 2573690840),(63, 3453221594830)],[127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨13,951983649708,0,5783410102312,[(5, 1760403718297)],[133,135,143,151,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,494420381050,0,3953157027680,[(133, 1830253074632),(7, 1865668428574)],[135,143,151,159,175,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,494052710930,0,3951318677080,[(135, 1838350600),(15, 1970933138851)],[143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,494052710930,0,3951318677080,[(135, 5760354823017),(23, 1970933138851)],[151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,493685040810,0,3949112656360,[(151, 2206020720),(143, 2206020720),(31, 2076197849128)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,493685040810,0,3949112656360,[(143, 2206020720),(47, 2076197849128)],[175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,493317370690,0,3946538965520,[(175, 2573690840),(159, 2573690840),(63, 2181462559405)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,367670120,0,2941360960,[(159, 4940886588826),(95, 736852971939)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 2941360960),(191, 3946538965520),(127, 842117682216)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,133,135,143,151,159,175,191,223]⟩
def initial : Sparse.Cells := [(21, 80, 60313694834845),(20, 26, 50729247986749),(19, 39, -136492654519717),(18, 10, -54448472789026),(17, 20, -51311780853882),(16, 7, 2196499572264),(15, 7, -38113115734655),(14, 4, -21448360755013),(13, 1, -6286299275332),(12, 15, -20546158905667),(11, 6, -1197820767523),(10, 9, -50442774636654),(9, 3, -22579392746795),(8, 6, -27883236076339),(7, 3, -5309358381344),(6, 3, -22584907798595),(5, 3, -22589319840035),(4, 1, -8046702993629),(3, 2, -12330432228732),(2, 1, -6394549253875),(1, 1, -6851744852413),(0, 1, -6852112522533)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,64,[40,41,44,45,49,50,57]⟩,⟨5,26,[17]⟩]
def batchB002 : List Choice := [⟨7,26,[15,18]⟩,⟨15,51,[1,4,7,8,9,13,14,15,20,21,24,25,26,27,30,31,32,33,34,37,39,40,41,42,45,46,47,48]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩]
def batchB006 : List Choice := [⟨47,38,[1,2,5,6,7,8,9,12,13,14,15,16,17,18,21,23,24,25,26,27,28,30,31,32,33,34,35,36]⟩,⟨63,7,[2,3,4,5,6]⟩,⟨95,2,[]⟩,⟨127,5,[1,2,3,4]⟩,⟨133,4,[]⟩,⟨135,3,[]⟩,⟨143,2,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R10359

namespace NOTTKernel.R10359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10359

namespace NOTTKernel.R10359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10359

namespace NOTTKernel.R10359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10359

namespace NOTTKernel.R10359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10359

namespace NOTTKernel.R10359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10359

namespace NOTTKernel.R10359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10359

namespace NOTTKernel.R10359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R10359

namespace NOTTKernel.R10359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10359
