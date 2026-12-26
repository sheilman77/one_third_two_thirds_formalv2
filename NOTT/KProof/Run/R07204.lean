import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006997075384,[],[[176720308026500000,0,3,4],[429953598578300000,0,5,6],[98331523348800000,2,3,4],[98331523348800000000,25,7,20,173],[8746344230000000,1,0],[8746344230000000,1,1],[8746344230000000,1,2],[8746344230000000,1,3],[8746344230000000,1,4],[8746344230000000,1,5],[8746344230000000,1,6],[8746344230000000,1,7]]⟩
def wire : List Int := (([8,1,-17769706297565,18,0,0,0,1973627542360,0,0,1,1,1,1972752907937,0,1,0,874634423,2,1,1,1972752907937,0,1,0,874634423,3,2,1,1971878273514,0,2,2,1749268846,1,1749268846,5,2,1,1971878273514,0,1,1,1749268846,7,3,1,1971003639091] ++ [0,2,5,2623903269,3,2623903269,11,3,1,4373172115,0,1,3,5902515304197,15,4,1,3498537692,0,2,11,3498537692,7,7870020405596,21,3,1,3937634106067,0,1,5,-4130064417394,23,4,1,3936759471644,0,2,21,3498537692,7,-6095820249947,31,5,1,1969254370245,0,2]) ++ ([23,9837525506995,15,-9828779162765,47,5,1,2623903269,0,1,15,4373172115,63,6,1,1968379735822,0,2,47,-11794534995318,31,5247806538,85,4,1,3936759471644,0,1,21,4303034523475,87,5,1,3935884837221,0,2,85,4373172115,23,4303909157898,95,6,1,1968379735822,0,2,87,11805030608394] ++ [31,4304783792321,127,7,1,1967505101399,0,2,95,6122440961,63,6122440961,255,8,1,0,0,1,127,15740040811192]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,255],18,255,-17769706297565,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1973627542360,0,9864639174108,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,255]⟩] [⟨1,1972752907937,0,9863764539685,[(0, 874634423)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,255]⟩]) (HAppend.hAppend [⟨2,1972752907937,0,9863764539685,[(0, 874634423)],[2,3,7,11,15,23,31,47,63,87,95,127,255]⟩] [⟨3,1971878273514,0,9862015270839,[(2, 1749268846),(1, 1749268846)],[3,7,11,15,23,31,47,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1971878273514,0,11828645737815,[(1, 1749268846)],[5,7,15,21,23,31,47,63,85,87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1971003639091,0,11826021834546,[(5, 2623903269),(3, 2623903269)],[7,15,23,31,47,63,87,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4373172115,0,3959499966642,[(3, 5902515304197)],[11,15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3498537692,0,3956001428950,[(11, 3498537692),(7, 7870020405596)],[15,31,47,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,3937634106067,0,25592435103378,[(5, -4130064417394)],[21,23,31,63,85,87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3936759471644,0,25588936565686,[(21, 3498537692),(7, -6095820249947)],[23,31,63,87,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1969254370245,0,15751411058691,[(23, 9837525506995),(15, -9828779162765)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,2623903269,0,3951628256835,[(15, 4373172115)],[47,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1968379735822,0,15746163252153,[(47, -11794534995318),(31, 5247806538)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨13,3936759471644,0,27555567032662,[(21, 4303034523475)],[85,87,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,3935884837221,0,27551193860547,[(85, 4373172115),(23, 4303909157898)],[87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1968379735822,0,15746163252153,[(87, 11805030608394),(31, 4304783792321)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,1967505101399,0,15740040811192,[(95, 6122440961),(63, 6122440961)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(127, 15740040811192)],[255]⟩])))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127]⟩
def initial : Sparse.Cells := [(17, 28, 19155701745691),(16, 28, -421565440967685),(15, 14, -152754109452441),(14, 5, -93848586981428),(13, 1, -17594112288215),(12, 14, -268982759862152),(11, 5, -53383585500532),(10, 9, -156673729643872),(9, 4, -93474484496920),(8, 1, -21897146811690),(7, 5, -53405451361107),(6, 2, -23729134180198),(5, 3, -53293375473081),(4, 1, -17767082394296),(3, 2, -35534164788592),(2, 1, -17768831663142),(1, 1, -17768831663142),(0, 1, -17769706297565)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,105,[]⟩]
def batchB001 : List Choice := [⟨2,90,[]⟩]
def batchB002 : List Choice := [⟨3,56,[]⟩,⟨5,31,[]⟩]
def batchB004 : List Choice := [⟨7,16,[]⟩,⟨11,25,[]⟩,⟨15,8,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R07204

namespace NOTTKernel.R07204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07204

namespace NOTTKernel.R07204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07204

namespace NOTTKernel.R07204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07204

namespace NOTTKernel.R07204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 16, 1183426796372449001663281540282925311685441702130845867916568201132631725467743320081800662049607955713572041388869182518627136365436727393167966604821908303368161322167726013767672467880738112234687712179137025493576734938966283721140558070752093816697354695502694969720704321721847664197882578804972845694741478208478759012672891578096204207018704272925433038501244483589961503744945159223178575577533006524044531941352085546332561044244225708676966132680017015295600186408414173252940713444973993176138694768724899199345092197258053535149274293808534802755601)] 11 81808474908541414800507400139839489)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(9007199254740992, 7, 48883887570833686871458995381637017442905861808321048020944554573432125830808343296297330644526329602822170346776406336945610145015159250337031127147975162407236504477922382057257025790574067320248674248907654343065235038268334190908237918225)] 4 541363075087),(Sparse.frame 127 [(9007199254740992, 16, 1183426796372449001663281540282925311685441702130845867916568201132631725467743320081800662049607955713572041388869182518627136365436727393167966604821908303368161322167726013767672467880738112234687712179137025493576734938966283721140558070752093816697354695502694969720704321721847664197882578804972845694741478208478759012672891578096204207018704272925433038501244483589961503744945159223178575577533006524044531941352085546332561044244225708676966132680017015295600186408414173252940713444973993176138694768724899199345092197258053535149274293808534802755601)] 5 1108711577794581)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 105 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 9 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07204

namespace NOTTKernel.R07204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07204

namespace NOTTKernel.R07204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07204

namespace NOTTKernel.R07204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07204

namespace NOTTKernel.R07204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07204

namespace NOTTKernel.R07204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R07204

namespace NOTTKernel.R07204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07204
