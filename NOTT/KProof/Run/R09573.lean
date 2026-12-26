import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09573
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨54685260000000000,546986158817144266080,[1,1,1,2,1,3,2,5,1,4,9,5,14,9,23,14,37,14,51],[[7100787544173089298000000,0,6,7],[15114354291834020370000000,15],[224140958032484959200000000,32,8,100,953,9530,5],[148398685715851200000000,1,0],[148398685715851200000000,1,1],[148398685715851200000000,1,2],[148398685715851200000000,1,3],[148398685715851200000000,1,4],[148398685715851200000000,1,5],[148398685715851200000000,1,6],[148398685715851200000000,1,7],[148398685715851200000000,1,8],[1,33,5,0,453430628755020611100000000000],[1,34,5,1,453430628755020611100000000000],[1,33,7,0,453430628755020611100000000000],[1,34,7,1,151143542918340203700000000000],[1,33,15,0,453430628755020611100000000000],[1,34,15,1,90686125751004122220000000000],[1,33,21,0,453430628755020611100000000000],[1,34,21,1,453430628755020611100000000000],[1,33,23,0,906861257510041222200000000000],[1,34,23,1,226715314377510305550000000000],[1,33,31,0,1360291886265061833300000000000],[1,34,31,1,151143542918340203700000000000],[1,33,47,0,453430628755020611100000000000],[1,34,47,1,90686125751004122220000000000],[1,33,63,0,1813722515020082444400000000000],[1,34,63,1,129551608215720174600000000000],[1,33,95,0,1360291886265061833300000000000],[1,34,95,1,151143542918340203700000000000],[1,33,127,0,3174014401285144277700000000000],[1,34,127,1,138000626142832359900000000000],[1,33,191,0,1813722515020082444400000000000],[1,34,191,1,129551608215720174600000000000],[1,33,255,0,4987736916305226722100000000000],[1,34,255,1,134803700440681803300000000000],[1,33,447,0,1813722515020082444400000000000],[1,34,447,1,129551608215720174600000000000],[1,33,511,0,6801459431325309166500000000000],[1,34,511,1,133361949633829591500000000000]]⟩
def wire : List Int := (([9,7,-1597140957911,19,0,0,0,412316858700,0,0,1,1,0,412045489988,0,1,0,271368712,2,1,0,412045489988,0,1,0,271368712,3,2,1,411774121276,0,2,2,542737424,1,542737424,5,2,1,411774121276,-8291642551485,1,1,542737424,7,3,1,411502752564] ++ [-2763880850495,2,5,814106136,3,814106136,11,3,1,411502752564,0,1,3,814106136,15,4,1,411231383852,-1658328510297,2,11,1085474848,7,1085474848,21,3,1,411502752564,-8291642551485,1,5,814106136,23,4,1,411231383852,-4145821275743,2,21,1085474848,7,1085474848,31,5,1,410960015140,-2763880850495,2]) ++ ([23,1356843560,15,1356843560,47,5,1,410960015140,-1658328510297,1,15,1356843560,63,6,1,410688646428,-2369040728996,2,47,1628212272,31,1628212272,95,6,1,410688646428,-2763880850495,1,31,1628212272,127,7,1,410417277716,-2523543385235,2,95,1899580984,63,1899580984,191,7,1,410417277716,-2369040728996,1,63,1300382489207] ++ [255,8,1,410145909004,-2465082920712,2,191,2170949696,127,2170949696,447,8,1,271368712,-2369040728996,1,191,3281167272032,511,9,1,0,-2438718397496,2,447,2442318408,255,3691313181036]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,447,511],19,511,-1597140957911,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,412316858700,0,3701082454668,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,447,511]⟩] [⟨1,412045489988,0,3700811085956,[(0, 271368712)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,412045489988,0,3700811085956,[(0, 271368712)],[2,3,7,11,15,23,31,47,63,95,127,191,255,447,511]⟩] [⟨3,411774121276,0,3700268348532,[(2, 542737424),(1, 542737424)],[3,7,11,15,23,31,47,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,411774121276,-8291642551485,3700268348532,[(1, 542737424)],[5,7,15,21,23,31,47,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,411502752564,-2763880850495,3699454242396,[(5, 814106136),(3, 814106136)],[7,15,23,31,47,63,95,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,411502752564,0,3699454242396,[(3, 814106136)],[11,15,31,47,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,411231383852,-1658328510297,3698368767548,[(11, 1085474848),(7, 1085474848)],[15,31,47,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,411502752564,-8291642551485,3699454242396,[(5, 814106136)],[21,23,31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,411231383852,-4145821275743,3698368767548,[(21, 1085474848),(7, 1085474848)],[23,31,63,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,410960015140,-2763880850495,3697011923988,[(23, 1356843560),(15, 1356843560)],[31,63,95,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,410960015140,-1658328510297,3697011923988,[(15, 1356843560)],[47,63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,410688646428,-2369040728996,3695383711716,[(47, 1628212272),(31, 1628212272)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,410688646428,-2763880850495,3695383711716,[(31, 1628212272)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,410417277716,-2523543385235,3693484130732,[(95, 1899580984),(63, 1899580984)],[127,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,410417277716,-2369040728996,3283609590440,[(63, 1300382489207)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,410145909004,-2465082920712,3691313181036,[(191, 2170949696),(127, 2170949696)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨17,271368712,-2369040728996,2442318408,[(191, 3281167272032)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,-2438718397496,0,[(447, 2442318408),(255, 3691313181036)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,191,255,447]⟩
def initial : Sparse.Cells := [(18, 51, 13545655928467),(17, 14, 8694935441976),(16, 37, -131762059669545),(15, 14, -37241406366472),(14, 23, -94600978441830),(13, 9, -39197907589086),(12, 14, -55446761215370),(11, 5, -16256994687640),(10, 9, -39212561499534),(9, 4, -22960994186136),(8, 1, -9887155297124),(7, 5, -16263778905440),(6, 2, -3191025491278),(5, 3, -13078180788402),(4, 1, -9887969403260),(3, 2, -3192653703550),(2, 1, -1596869589199),(1, 1, -1596869589199),(0, 1, -1597140957911)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩]
def batchB001 : List Choice := [⟨5,94,[]⟩]
def batchB002 : List Choice := [⟨7,8,[]⟩,⟨11,0,[]⟩,⟨15,3,[]⟩,⟨21,26,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R09573

namespace NOTTKernel.R09573
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09573

namespace NOTTKernel.R09573
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09573

namespace NOTTKernel.R09573
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09573

namespace NOTTKernel.R09573
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09573

namespace NOTTKernel.R09573
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09573

namespace NOTTKernel.R09573
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09573

namespace NOTTKernel.R09573
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R09573

namespace NOTTKernel.R09573
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09573
