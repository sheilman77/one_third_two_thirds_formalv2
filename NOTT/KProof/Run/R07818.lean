import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07818
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057413744120,[],[[395019958475900000,3,4,5,4],[31604125008070000,7,6,7],[288938791443400000,6,7],[71767180150000000,1,0],[71767180150000000,1,1],[71767180150000000,1,2],[71767180150000000,1,3],[71767180150000000,1,4],[71767180150000000,1,5],[71767180150000000,1,6],[71767180150000000,1,7]]⟩
def wire : List Int := (([8,3,-24222308308096,24,0,0,0,2946801658552,0,0,1,1,1,3993858543655,0,1,0,-1047056885103,2,1,1,2939624940537,0,1,0,7176718015,3,2,1,3986681825640,0,2,2,-2094113770206,1,14353436030,5,2,1,3986681825640,0,1,1,14353436030,7,3,1,4346873669008] ++ [0,2,5,-1080575530104,3,-1080575530104,15,4,1,4339696950993,0,1,7,28706872060,23,4,1,22128804852,0,1,7,17298979456624,31,5,1,14952086837,0,2,23,35883590075,15,21623724320780,47,5,1,8282719817737,0,1,15,-19715114333720,63,6,1,3957974953581,0,2,47,25948469184936]) ++ ([31,-23658137200464,111,6,1,4329610071840,0,1,47,23718658475382,127,7,1,4865207684,0,2,111,30273214049092,63,27671768221279,129,2,1,3988993335971,0,1,1,9730415368,131,3,1,3981816617956,0,2,129,21530154045,3,14595623052,133,3,1,3981816617956,0,2,129,21530154045,5,14595623052] ++ ([135,4,1,4342008461324,0,3,133,-1440767373472,131,-1440767373472,7,19460830736,143,5,1,4334831743309,0,2,135,35883590075,15,24326038420,151,5,1,17263597168,0,2,135,21623724320780,23,24326038420,159,6,1,10086879153,0,3,151,43060308090,143,25948469184936,31,29191246104,175,6,1,8277854610053] ++ [0,2,143,-23658137200464,47,29191246104,191,7,1,3953109745897,0,3,175,30273214049092,159,-27601160067208,63,34056453788,239,7,1,4324744864156,0,2,175,27671768221279,111,34056453788,255,8,1,0,0,3,239,34597958913248,191,31624877967176,127,38921661472])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,129,131,133,135,143,151,159,175,191,239,255],24,255,-24222308308096,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2946801658552,0,18219903146691,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,129,131,133,135,143,151,159,175,191,239,255]⟩] [⟨1,3993858543655,0,20321193634912,[(0, -1047056885103)],[1,3,5,7,15,23,31,47,63,111,127,129,131,133,135,143,151,159,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,2939624940537,0,18212726428676,[(0, 7176718015)],[2,3,7,15,23,31,47,63,111,127,131,135,143,151,159,175,191,239,255]⟩] (HAppend.hAppend [⟨3,3986681825640,0,20306840198882,[(2, -2094113770206),(1, 14353436030)],[3,7,15,23,31,47,63,111,127,131,135,143,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3986681825640,0,20306840198882,[(1, 14353436030)],[5,7,15,23,31,47,63,111,127,133,135,143,151,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4346873669008,0,21387415728986,[(5, -1080575530104),(3, -1080575530104)],[7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4339696950993,0,25676277003067,[(7, 28706872060)],[15,31,47,63,111,127,143,159,175,191,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,22128804852,0,4088436272362,[(7, 17298979456624)],[23,31,63,127,151,159,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,14952086837,0,4052552682287,[(23, 35883590075),(15, 21623724320780)],[31,63,127,159,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,8282719817737,0,53659159067687,[(15, -19715114333720)],[47,63,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,3957974953581,0,27710689882751,[(47, 25948469184936),(31, -23658137200464)],[63,127,191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨11,4329610071840,0,30312135710564,[(47, 23718658475382)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4865207684,0,38921661472,[(111, 30273214049092),(63, 27671768221279)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,3988993335971,0,24271265309411,[(1, 9730415368)],[129,131,133,135,143,151,159,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,3981816617956,0,24249735155366,[(129, 21530154045),(3, 14595623052)],[131,135,143,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3981816617956,0,24249735155366,[(129, 21530154045),(5, 14595623052)],[133,135,143,151,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,4342008461324,0,25690502528838,[(133, -1440767373472),(131, -1440767373472),(7, 19460830736)],[135,143,151,159,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4334831743309,0,29972187084904,[(135, 35883590075),(15, 24326038420)],[143,159,175,191,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,17263597168,0,4066778208058,[(135, 21623724320780),(23, 24326038420)],[151,159,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,10086879153,0,4023717899968,[(151, 43060308090),(143, 25948469184936),(31, 29191246104)],[159,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,8277854610053,0,61898092016268,[(143, -23658137200464),(47, 29191246104)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,3953109745897,0,31624877967176,[(175, 30273214049092),(159, -27601160067208),(63, 34056453788)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨22,4324744864156,0,34597958913248,[(175, 27671768221279),(111, 34056453788)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 34597958913248),(191, 31624877967176),(127, 38921661472)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,111,127,129,131,133,135,143,151,159,175,191,239]⟩
def initial : Sparse.Cells := [(23, 80, 444075897241086),(22, 17, -373802440387237),(21, 51, -1409140372166399),(20, 14, -693345122422736),(19, 28, -120710530924069),(18, 11, -69559425506695),(17, 11, -294072969106027),(16, 8, -214458141093130),(15, 2, -50478520757903),(14, 3, -76773170495138),(13, 1, -25259634777831),(12, 12, 25517572005866),(11, 3, -67964242423771),(10, 9, -246383741709150),(9, 3, -139120217849917),(8, 6, -43160108211257),(7, 3, -28164057095065),(6, 3, -79974874848757),(5, 3, -80060995464937),(4, 1, -25255011757169),(3, 2, -51564257117456),(2, 1, -24215131590081),(1, 1, -25269365193199),(0, 1, -24222308308096)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,21,[]⟩,⟨2,20,[]⟩,⟨3,19,[]⟩,⟨5,19,[]⟩]
def batchB004 : List Choice := [⟨7,22,[]⟩,⟨15,4,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,4,[]⟩,⟨159,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R07818

namespace NOTTKernel.R07818
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07818

namespace NOTTKernel.R07818
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07818

namespace NOTTKernel.R07818
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07818

namespace NOTTKernel.R07818
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07818

namespace NOTTKernel.R07818
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07818

namespace NOTTKernel.R07818
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R07818

namespace NOTTKernel.R07818
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07818
