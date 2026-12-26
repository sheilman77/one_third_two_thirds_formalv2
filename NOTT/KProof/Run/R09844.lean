import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,15,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000313036976,[],[[340855898457700000,0,1,2],[386834456293200000,0,3,4],[253867967613600000,0,4,5],[3078683625100000,0,6,7],[1536690697260000000,1,7],[391296220000000,1,0],[391296220000000,1,1],[391296220000000,1,2],[391296220000000,1,3],[391296220000000,1,4],[391296220000000,1,5],[391296220000000,1,6]]⟩
def wire : List Int := (([8,7,-4725544335041,20,0,0,0,153942977080,0,0,1,1,0,153903847458,0,1,0,39129622,2,1,0,153903847458,0,1,0,39129622,3,2,1,153864717836,0,2,2,78259244,1,78259244,5,2,1,153864717836,0,1,1,3408637243821,7,3,1,153825588214] ++ [0,2,5,117388866,3,117388866,13,3,1,153825588214,0,1,5,117388866,15,4,1,153786458592,0,2,13,156518488,7,156518488,19,3,1,153825588214,0,1,3,3868461951798,23,4,1,153786458592,0,2,19,156518488,7,3868501081420,31,5,1,153747328970,0,2]) ++ ([23,195648110,15,195648110,45,4,1,153786458592,0,1,13,2538836194624,47,5,1,153747328970,0,2,45,195648110,15,2538875324246,63,6,1,153708199348,0,2,47,234777732,31,234777732,79,5,1,153747328970,0,1,15,195648110,95,6,1,153708199348,0,2,79,234777732] ++ [31,234777732,111,6,1,153708199348,0,2,79,2538914453868,47,234777732,127,7,1,153669069726,0,3,111,273907354,95,273907354,63,273907354,191,7,1,39129622,0,1,63,1106470324333,255,8,1,0,0,2,191,313036976,127,1229352557808]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,191,255],20,255,-4725544335041,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,153942977080,0,1107605083371,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,191,255]⟩] [⟨1,153903847458,0,1107565953749,[(0, 39129622)],[1,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,153903847458,0,1107565953749,[(0, 39129622)],[2,3,7,15,19,23,31,47,63,79,95,111,127,191,255]⟩] [⟨3,153864717836,0,1107487694505,[(2, 78259244),(1, 78259244)],[3,7,15,19,23,31,47,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,153864717836,0,1107487694505,[(1, 3408637243821)],[5,7,13,15,23,31,45,47,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,153825588214,0,1107370305639,[(5, 117388866),(3, 117388866)],[7,15,23,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,153825588214,0,1107370305639,[(5, 117388866)],[13,15,31,45,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,153786458592,0,1107213787151,[(13, 156518488),(7, 156518488)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,153825588214,0,1107370305639,[(3, 3868461951798)],[19,23,31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨9,153786458592,0,1107213787151,[(19, 156518488),(7, 3868501081420)],[23,31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,153747328970,0,1107018139041,[(23, 195648110),(15, 195648110)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨11,153786458592,0,1107213787151,[(13, 2538836194624)],[45,47,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,153747328970,0,1107018139041,[(45, 195648110),(15, 2538875324246)],[47,63,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,153708199348,0,1106783361309,[(47, 234777732),(31, 234777732)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,153747328970,0,1229861242894,[(15, 195648110)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,153708199348,0,1229626465162,[(79, 234777732),(31, 234777732)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,153708199348,0,1229626465162,[(79, 2538914453868),(47, 234777732)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,153669069726,0,1229352557808,[(111, 273907354),(95, 273907354),(63, 273907354)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,39129622,0,313036976,[(63, 1106470324333)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(191, 313036976),(127, 1229352557808)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(19, 50, 4773769106466),(18, 14, 1830943061758),(17, 36, -41318248554044),(16, 9, -2631591508702),(15, 13, -25036876231182),(14, 4, -12082711593690),(13, 14, -13659641478904),(12, 5, -705711619144),(11, 1, 1222085621892),(10, 9, -12957216748008),(9, 5, -875483394868),(8, 2, -1713929988754),(7, 4, -12083494186130),(6, 1, -1316750572732),(5, 3, -10767369687350),(4, 1, -1316867961598),(3, 2, -9450853892350),(2, 1, -4725505205419),(1, 1, -4725505205419),(0, 1, -4725544335041)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [79,89]
def batchB000 : List Choice := [⟨3,107,(HAppend.hAppend hB000P00000_1 [])⟩]
def batchB001 : List Choice := [⟨5,45,[]⟩,⟨7,35,[]⟩]
def batchB003 : List Choice := [⟨13,18,[]⟩,⟨15,18,[]⟩,⟨19,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,6,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R09844

namespace NOTTKernel.R09844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09844

namespace NOTTKernel.R09844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09844

namespace NOTTKernel.R09844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09844

namespace NOTTKernel.R09844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 14, 76458931196119574553514593323733729532792901635511340840766338916587023699282698364064613952453004863457543968419000231333871097468364777274520635420613408908926781738803256347135563962032843052776392180249834471573556004010694806806363093227025787161099609056831980562566942143845166843927149214168231375473941051806531236872722564211915930755745806067794215911963277035531874781051144051074583491497344427964942618582029610125945071128696380625500557778963)] 8 14361824396348504806537219)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 5, 1384006422258670110127449350034725020908585712208409632069776104674848389570433999557536216698679341313979099768199292083341543990200367518193573629261994162888723)] 1 95),(Sparse.frame 126 [(2251799813685248, 10, 382553474596522920619053149143709019572828649196281485661948469108920115606075517969053421532011802720887014582522907763652969368691990160371154258576096898781360908735650814394307889449515755043966751199553978144883850851104937028915127133258116895511313054296418813589607291686951173721393942846657851972716462017720174466964635795865619)] 1 95),(Sparse.frame 127 [(562949953421312, 14, 76458931196119574553514593323733729532792901635511340840766338916587023699282698364064613952453004863457543968419000231333871097468364777274520635420613408908926781738803256347135563962032843052776392180249834471573556004010694806806363093227025787161099609056831980562566942143845166843927149214168231375473941051806531236872722564211915930755745806067794215911963277035531874781051144051074583491497344427964942618582029610125945071128696380625500557778963)] 5 1671936409122835)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 107 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 11 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09844

namespace NOTTKernel.R09844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09844

namespace NOTTKernel.R09844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09844

namespace NOTTKernel.R09844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09844

namespace NOTTKernel.R09844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R09844

namespace NOTTKernel.R09844
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,15,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09844
