import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07045
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,23,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001971686576,[],[[654608677600200000,0,0,1],[324038375989800000,0,3,4],[10676473205000000000,25,7,20,173],[2464608220000000,1,0],[2464608220000000,1,1],[2464608220000000,1,2],[2464608220000000,1,3],[2464608220000000,1,4],[2464608220000000,1,5],[2464608220000000,1,6],[2464608220000000,1,7]]⟩
def wire : List Int := (([8,1,-5124329175633,18,0,0,0,215501150676,0,0,1,1,1,215254689854,0,1,0,246460822,2,1,1,215254689854,0,1,0,6546333236824,3,2,1,215008229032,0,2,2,492921644,1,492921644,5,2,1,215008229032,0,1,1,492921644,7,3,1,214761768210] ++ [0,2,5,739382466,3,739382466,11,3,1,214761768210,0,1,3,739382466,15,4,1,214515307388,0,2,11,985843288,7,985843288,21,3,1,214761768210,0,1,5,3241123142364,23,4,1,214515307388,0,2,21,985843288,7,3241369603186,31,5,1,214268846566,0,2]) ++ ([23,1232304110,15,1232304110,43,4,1,214515307388,0,1,11,985843288,47,5,1,214268846566,0,2,43,1232304110,15,1232304110,63,6,1,214022385744,0,2,47,1478764932,31,1478764932,87,5,1,214268846566,0,1,23,1232304110,95,6,1,214022385744,0,2,87,1478764932] ++ [31,1478764932,127,7,1,213775924922,0,2,95,1725225754,63,1725225754,255,8,1,0,0,1,127,1710207399376]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,255],18,255,-5124329175633,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,215501150676,0,1717108302392,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,255]⟩] [⟨1,215254689854,0,1716861841570,[(0, 246460822)],[1,3,5,7,11,15,21,23,31,43,47,63,87,95,127,255]⟩]) (HAppend.hAppend [⟨2,215254689854,0,1716861841570,[(0, 6546333236824)],[2,3,7,11,15,23,31,43,47,63,87,95,127,255]⟩] [⟨3,215008229032,0,1716368919926,[(2, 492921644),(1, 492921644)],[3,7,11,15,23,31,43,47,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,215008229032,0,1716368919926,[(1, 492921644)],[5,7,15,21,23,31,47,63,87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,214761768210,0,1715629537460,[(5, 739382466),(3, 739382466)],[7,15,23,31,47,63,87,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,214761768210,0,1715629537460,[(3, 739382466)],[11,15,31,43,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,214515307388,0,1714643694172,[(11, 985843288),(7, 985843288)],[15,31,47,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,214761768210,0,1715629537460,[(5, 3241123142364)],[21,23,31,63,87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,214515307388,0,1714643694172,[(21, 985843288),(7, 3241369603186)],[23,31,63,87,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,214268846566,0,1713411390062,[(23, 1232304110),(15, 1232304110)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,214515307388,0,1714643694172,[(11, 985843288)],[43,47,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,214268846566,0,1713411390062,[(43, 1232304110),(15, 1232304110)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,214022385744,0,1711932625130,[(47, 1478764932),(31, 1478764932)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨14,214268846566,0,1713411390062,[(23, 1232304110)],[87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,214022385744,0,1711932625130,[(87, 1478764932),(31, 1478764932)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,213775924922,0,1710207399376,[(95, 1725225754),(63, 1725225754)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(127, 1710207399376)],[255]⟩])))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127]⟩
def initial : Sparse.Cells := [(17, 29, 5536067554807),(16, 29, -44059947027097),(15, 13, -14441578295631),(14, 4, -974907237618),(13, 16, -29668400278332),(12, 7, -16206165515115),(11, 2, -3697642358824),(10, 9, -13485895002129),(9, 4, -979836454058),(8, 1, -1882466650803),(7, 5, -12517149285061),(6, 2, -3699614045400),(5, 3, -8822464456101),(4, 1, -5123589793167),(3, 2, -3701092810332),(2, 1, 1422004061191),(1, 1, -5124082714811),(0, 1, -5124329175633)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,152,[]⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,6,[]⟩,⟨5,27,[]⟩,⟨7,8,[]⟩,⟨11,6,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R07045

namespace NOTTKernel.R07045
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07045

namespace NOTTKernel.R07045
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07045

namespace NOTTKernel.R07045
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07045

namespace NOTTKernel.R07045
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 16, 37134735000192856420389499422968306652593809523055587002401396720360871464373279005452295817040195322754865123722000004400511994094238855274950334434269963891344931404675594639114571557507179137978947391268118511288380055618937218207534342830833841305561510112428231332405712362476429370005961059489753938692999512280364746107485753506904448994602258134728823576476510558228818534739227246458244366099650372965158173504095177336155215158234403814555313728851921267066164718158023999898026794593133337403302071330069870559242696384529)] 12 167543764221072601633707272016739964929)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 16, 3496914385656178483725684712040962222023464469380287869720307186014438875537183539916590857592137178042165292261644879365734522128070201956727156891254049175637975233521401681895217666360324038911750542165805649765760424135293662834395579379794253152377960004283573316572739190930977576387922729427992359978246468552095524218208776898839282576982624020568987316748917409392661827168080068485119343441283219224501467819249157902759938735261897779387628571141572148526449607832337411392924921251116225638898103413785954608099307890987953446929)] 2 129071),(Sparse.frame 127 [(1125899906842624, 16, 37134735000192856420389499422968306652593809523055587002401396720360871464373279005452295817040195322754865123722000004400511994094238855274950334434269963891344931404675594639114571557507179137978947391268118511288380055618937218207534342830833841305561510112428231332405712362476429370005961059489753938692999512280364746107485753506904448994602258134728823576476510558228818534739227246458244366099650372965158173504095177336155215158234403814555313728851921267066164718158023999898026794593133337403302071330069870559242696384529)] 11 81808478623570606266458628914423811)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 152 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 56 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07045

namespace NOTTKernel.R07045
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07045

namespace NOTTKernel.R07045
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07045

namespace NOTTKernel.R07045
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R07045

namespace NOTTKernel.R07045
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,23,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07045
