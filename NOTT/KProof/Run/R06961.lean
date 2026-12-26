import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,31,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003486374184,[],[[384506138731200000,0,3,4],[575498442818500000,0,4,5],[19997709225150000000,25,7,20,173],[4357967730000000,1,0],[4357967730000000,1,1],[4357967730000000,1,2],[4357967730000000,1,3],[4357967730000000,1,4],[4357967730000000,1,5],[4357967730000000,1,6],[4357967730000000,1,7]]⟩
def wire : List Int := (([8,1,-6683569147305,20,0,0,0,403440558687,0,0,1,1,1,403004761914,0,1,0,435796773,2,1,1,403004761914,0,1,0,435796773,3,2,1,402568965141,0,2,2,871593546,1,871593546,5,2,1,402568965141,0,1,1,871593546,7,3,1,402133168368] ++ [0,2,5,1307390319,3,1307390319,11,3,1,402133168368,0,1,3,1307390319,15,4,1,401697371595,0,2,11,1743187092,7,1743187092,21,3,1,402133168368,0,1,5,3846368777631,23,4,1,401697371595,0,2,21,1743187092,7,3846804574404,31,5,1,401261574822,0,2]) ++ ([23,2178983865,15,2178983865,39,4,1,401697371595,0,1,7,5756727615277,47,5,1,401261574822,0,2,39,2178983865,15,5757163412050,55,5,1,401261574822,0,2,39,3847240371177,23,2178983865,63,6,1,400825778049,0,3,55,2614780638,47,2614780638,31,2614780638,95,6,1,400825778049] ++ [0,1,31,2614780638,127,7,1,400389981276,0,2,95,3050577411,63,3050577411,175,6,1,871593546,0,1,47,2402339887656,191,7,1,435796773,0,2,175,3050577411,63,2802729868932,255,8,1,0,0,2,191,3486374184,127,3203119850208]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,175,191,255],20,255,-6683569147305,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,403440558687,0,2815367975349,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,175,191,255]⟩] [⟨1,403004761914,0,2814932178576,[(0, 435796773)],[1,3,5,7,11,15,21,23,31,39,47,55,63,95,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,403004761914,0,2814932178576,[(0, 435796773)],[2,3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩] [⟨3,402568965141,0,2814060585030,[(2, 871593546),(1, 871593546)],[3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,402568965141,0,2814060585030,[(1, 871593546)],[5,7,15,21,23,31,39,47,55,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,402133168368,0,2812753194711,[(5, 1307390319),(3, 1307390319)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,402133168368,0,2812753194711,[(3, 1307390319)],[11,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,401697371595,0,2811010007619,[(11, 1743187092),(7, 1743187092)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,402133168368,0,2812753194711,[(5, 3846368777631)],[21,23,31,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,401697371595,0,2811010007619,[(21, 1743187092),(7, 3846804574404)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,401261574822,0,2808831023754,[(23, 2178983865),(15, 2178983865)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,401697371595,0,2411055823116,[(7, 5756727615277)],[39,47,55,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,401261574822,0,2408876839251,[(39, 2178983865),(15, 5757163412050)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,401261574822,0,2808831023754,[(39, 3847240371177),(23, 2178983865)],[55,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,400825778049,0,2806216243116,[(55, 2614780638),(47, 2614780638),(31, 2614780638)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,400825778049,0,3206170427619,[(31, 2614780638)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,400389981276,0,3203119850208,[(95, 3050577411),(63, 3050577411)],[127,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,871593546,0,6536951595,[(47, 2402339887656)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,435796773,0,3486374184,[(175, 3050577411),(63, 2802729868932)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(191, 3486374184),(127, 3203119850208)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,175,191]⟩
def initial : Sparse.Cells := [(19, 65, 31186907351097),(18, 32, 24546744443443),(17, 8, 11842336961048),(16, 33, -99174356123098),(15, 9, -44689511186400),(14, 24, -54585513991261),(13, 7, -2558842374231),(12, 8, -7376382140200),(11, 3, -2772680254170),(10, 9, -44713044212142),(9, 4, -11336599169052),(8, 1, -2835892979355),(7, 5, -33396055897875),(6, 2, -13361908733334),(5, 3, -20042863100001),(4, 1, -6682261756986),(3, 2, -13364523513972),(2, 1, -6683133350532),(1, 1, -6683133350532),(0, 1, -6683569147305)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,96,[]⟩]
def batchB001 : List Choice := [⟨2,98,[]⟩]
def batchB002 : List Choice := [⟨3,56,[]⟩,⟨5,24,[]⟩]
def batchB004 : List Choice := [⟨7,18,[]⟩,⟨11,26,[21]⟩,⟨15,10,[5]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R06961

namespace NOTTKernel.R06961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06961

namespace NOTTKernel.R06961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06961

namespace NOTTKernel.R06961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06961

namespace NOTTKernel.R06961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06961

namespace NOTTKernel.R06961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 16, 47508470396559199167287359881659834113937438008915850781205114075098561793423742389900109667708348711283321135062844244741729447520201987158790013423636889508275284880736280967277295955948610124676105981204611272308558734232852364353083054151790637449376114976759539156526529408446690965851768905531676434026182481255034424639640400371319173778170109918058026880505480384836755949657494201485473255493166509401917842094191935890222837316883414343972434784192398310279247300777039653739028263465537204651994080703468449731848531882003)] 8 14358282333115170179520514)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 6, 15643462830581765929161042365739921626229814190282461906014500489352245462682939786827496245341139111035756842464940985206590227911316586784649670448455165971525012522187981400687400354555484217373896723)] 1 95),(Sparse.frame 127 [(1125899906842624, 16, 47508470396559199167287359881659834113937438008915850781205114075098561793423742389900109667708348711283321135062844244741729447520201987158790013423636889508275284880736280967277295955948610124676105981204611272308558734232852364353083054151790637449376114976759539156526529408446690965851768905531676434026182481255034424639640400371319173778170109918058026880505480384836755949657494201485473255493166509401917842094191935890222837316883414343972434784192398310279247300777039653739028263465537204651994080703468449731848531882003)] 1 95)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 98 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 2 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06961

namespace NOTTKernel.R06961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R06961

namespace NOTTKernel.R06961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06961

namespace NOTTKernel.R06961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06961

namespace NOTTKernel.R06961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R06961

namespace NOTTKernel.R06961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,31,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06961
