import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,23,21],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004517940432,[],[[683304748721300000,0,3,4],[170328490929600000,0,5,6],[8464975644540000000,1,7],[6177347815910000,7,6,7],[5647425540000000,1,0],[5647425540000000,1,1],[5647425540000000,1,2],[5647425540000000,1,3],[5647425540000000,1,4],[5647425540000000,1,5],[5647425540000000,1,6]]⟩
def wire : List Int := (([8,7,-10587182132149,31,0,0,0,850450762331,0,0,1,1,0,849886019777,0,1,0,564742554,2,1,0,849886019777,0,1,0,564742554,3,2,1,849321277223,0,2,2,1129485108,1,1129485108,5,2,1,849321277223,0,1,1,1129485108,7,3,1,848756534669] ++ ([0,2,5,1694227662,3,1694227662,11,3,1,848756534669,0,1,3,1694227662,15,4,1,848191792115,0,2,11,2258970216,7,2258970216,21,3,1,1002294514634,0,1,5,6374127774980,23,4,1,1001729772080,0,2,21,2258970216,7,6221154537569,31,5,1,1001165029526,0,2] ++ [23,2823712770,15,-764866187055,37,3,1,848756534669,0,1,5,1694227662,39,4,1,848191792115,0,2,37,2258970216,7,2258970216,47,5,1,847627049561,0,2,39,2823712770,15,2823712770,53,4,1,1001729772080,0,2,37,6221154537569,21,2258970216,55,5,1,1001165029526,0,3])) ++ (([53,2823712770,39,6068181300158,23,2823712770,63,6,1,1000600286972,0,3,55,3388455324,47,-917839424466,31,3388455324,87,5,1,229892267971,0,1,23,5562472429841,95,6,1,229327525417,0,2,87,3388455324,31,6334309933950,119,6,1,229327525417,0,2,87,3388455324,55,4631025024654,127,7] ++ [1,228762782863,0,3,119,3953197878,95,3953197878,63,5402862528763,149,4,1,773531731771,0,1,21,915051131452,151,5,1,772966989217,0,2,149,2823712770,23,1143813914315,159,6,1,772402246663,0,2,151,3388455324,31,1372576697178,181,5,1,772966989217,0,2,149,2823712770,53,1143813914315]) ++ ([183,6,1,772402246663,0,3,181,3388455324,151,3388455324,55,1372576697178,191,7,1,771837504109,0,3,183,3953197878,159,3953197878,63,1601339480041,215,6,1,1129485108,0,2,151,6334309933950,87,1372576697178,223,7,1,564742554,0,3,215,3953197878,159,7106147438059,95,1601339480041,247,7] ++ [1,564742554,0,3,215,3953197878,183,5402862528763,119,1601339480041,255,8,1,0,0,4,247,4517940432,223,4517940432,191,6174700032872,127,1830102262904])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,149,151,159,181,183,191,215,223,247,255],31,255,-10587182132149,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,850450762331,0,6323596505511,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,149,151,159,181,183,191,215,223,247,255]⟩] (HAppend.hAppend [⟨1,849886019777,0,6323031762957,[(0, 564742554)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,149,151,159,181,183,191,215,223,247,255]⟩] [⟨2,849886019777,0,6323031762957,[(0, 564742554)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,849321277223,0,6321902277849,[(2, 1129485108),(1, 1129485108)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,849321277223,0,6321902277849,[(1, 1129485108)],[5,7,15,21,23,31,37,39,47,53,55,63,87,95,119,127,149,151,159,181,183,191,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,848756534669,0,6320208050187,[(5, 1694227662),(3, 1694227662)],[7,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,848756534669,0,6320208050187,[(3, 1694227662)],[11,15,31,47,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,848191792115,0,6317949079971,[(11, 2258970216),(7, 2258970216)],[15,31,47,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1002294514634,0,6241965128113,[(5, 6374127774980)],[21,23,31,53,55,63,87,95,119,127,149,151,159,181,183,191,215,223,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1001729772080,0,6239706157897,[(21, 2258970216),(7, 6221154537569)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1001165029526,0,7236353246991,[(23, 2823712770),(15, -764866187055)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,848756534669,0,6320208050187,[(5, 1694227662)],[37,39,47,53,55,63,119,127,181,183,191,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,848191792115,0,6317949079971,[(37, 2258970216),(7, 2258970216)],[39,47,55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,847627049561,0,6315125367201,[(39, 2823712770),(15, 2823712770)],[47,63,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,1001729772080,0,6239706157897,[(37, 6221154537569),(21, 2258970216)],[53,55,63,119,127,181,183,191,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,1001165029526,0,6236882445127,[(53, 2823712770),(39, 6068181300158),(23, 2823712770)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,1000600286972,0,7232964791667,[(55, 3388455324),(47, -917839424466),(31, 3388455324)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨17,229892267971,0,1381047835488,[(23, 5562472429841)],[87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,229327525417,0,1605857420473,[(87, 3388455324),(31, 6334309933950)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨19,229327525417,0,1605857420473,[(87, 3388455324),(55, 4631025024654)],[119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,228762782863,0,1830102262904,[(119, 3953197878),(95, 3953197878),(63, 5402862528763)],[127,255]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,773531731771,0,5413592637289,[(21, 915051131452)],[149,151,159,181,183,191,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨22,772966989217,0,5410768924519,[(149, 2823712770),(23, 1143813914315)],[151,159,183,191,215,223,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,772402246663,0,6178653230750,[(151, 3388455324),(31, 1372576697178)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨24,772966989217,0,5410768924519,[(149, 2823712770),(53, 1143813914315)],[181,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,772402246663,0,5407380469195,[(181, 3388455324),(151, 3388455324),(55, 1372576697178)],[183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,771837504109,0,6174700032872,[(183, 3953197878),(159, 3953197878),(63, 1601339480041)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨27,1129485108,0,8471138310,[(151, 6334309933950),(87, 1372576697178)],[215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,564742554,0,4517940432,[(215, 3953197878),(159, 7106147438059),(95, 1601339480041)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨29,564742554,0,4517940432,[(215, 3953197878),(183, 5402862528763),(119, 1601339480041)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,0,0,0,[(247, 4517940432),(223, 4517940432),(191, 6174700032872),(127, 1830102262904)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,149,151,159,181,183,191,215,223,247]⟩
def initial : Sparse.Cells := [(30, 192, 241266983148775),(29, 41, 97431579829540),(28, 36, 56733177876635),(27, 9, 26099479395683),(26, 60, -309771569178299),(25, 18, -55745201570704),(24, 3, -9577597755202),(23, 14, -77662843848161),(22, 5, -16015248205084),(21, 1, -3296308998055),(20, 55, -74611713224405),(19, 14, 7371444985351),(18, 13, -12042513825148),(17, 4, 4952871142305),(16, 28, -221327531532678),(15, 10, -43905230224790),(14, 2, -8571740298547),(13, 9, -95208398944551),(12, 4, -42326138826436),(11, 1, -10583793676825),(10, 9, -74017728194299),(9, 4, -17297018577059),(8, 1, -4211360129507),(7, 5, -52907673533045),(6, 2, -21167587353650),(5, 3, -31751381030475),(4, 1, -10585487904487),(3, 2, -21170975808974),(2, 1, -10586617389595),(1, 1, -10586617389595),(0, 1, -10587182132149)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,29,[]⟩,⟨5,21,[]⟩,⟨7,10,[]⟩,⟨11,24,[1,8,10]⟩]
def batchB004 : List Choice := [⟨15,15,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,8,[]⟩,⟨39,2,[]⟩,⟨47,2,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R08338

namespace NOTTKernel.R08338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08338

namespace NOTTKernel.R08338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08338

namespace NOTTKernel.R08338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08338

namespace NOTTKernel.R08338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08338

namespace NOTTKernel.R08338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08338

namespace NOTTKernel.R08338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R08338

namespace NOTTKernel.R08338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,23,21],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08338
