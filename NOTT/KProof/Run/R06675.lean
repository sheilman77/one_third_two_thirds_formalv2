import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,2,7,5,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003060374472,[],[[389796402513400000,0,0,1],[115984354135300000,0,3,4],[231064822540300000,0,4,5],[242516488016500000,0,5,6],[10318966397300000000,25,6,20,157],[4371963530000000,1,0],[4371963530000000,1,1],[4371963530000000,1,2],[4371963530000000,1,3],[4371963530000000,1,4],[4371963530000000,1,5],[4371963530000000,1,6]]⟩
def wire : List Int := (([7,1,-4904612559809,20,0,0,0,209439702417,0,0,1,1,1,209002506064,0,1,0,437196353,2,1,1,209002506064,0,1,0,3898401221487,3,2,1,208565309711,0,2,2,874392706,1,874392706,5,2,1,208565309711,0,1,1,874392706,7,3,1,208128113358] ++ [0,2,5,1311589059,3,1311589059,10,2,1,208565309711,0,1,2,874392706,11,3,1,208128113358,0,2,10,1311589059,3,1311589059,15,4,1,207690917005,0,2,11,1748785412,7,1748785412,23,4,1,207690917005,0,1,7,1161592326765,31,5,1,207253720652,0,2]) ++ ([23,2185981765,15,2185981765,37,3,1,208128113358,0,1,5,2311959814462,39,4,1,207690917005,0,2,37,1748785412,7,2312397010815,47,5,1,207253720652,0,2,39,2185981765,15,2312834207168,55,5,1,207253720652,0,2,39,1162029523118,23,2185981765,63,6,1,206816524299,0,3] ++ [55,2623178118,47,2623178118,31,2623178118,79,5,1,874392706,0,1,15,3459247501660,95,6,1,437196353,0,2,79,2623178118,31,3666064025959,111,6,1,437196353,0,2,79,2313271403521,47,1240899145794,127,7,1,0,0,3,111,3060374471,95,3060374471,63,1447715670093]))
def view : Image := ⟨[0,1,2,3,5,7,10,11,15,23,31,37,39,47,55,63,79,95,111,127],20,127,-4904612559809,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,209439702417,0,1456896793506,[],[0,1,2,3,5,7,10,11,15,23,31,37,39,47,55,63,79,95,111,127]⟩] [⟨1,209002506064,0,1456459597153,[(0, 437196353)],[1,3,5,7,11,15,23,31,37,39,47,55,63,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,209002506064,0,1456459597153,[(0, 3898401221487)],[2,3,7,10,11,15,23,31,39,47,55,63,79,95,111,127]⟩] [⟨3,208565309711,0,1455585204447,[(2, 874392706),(1, 874392706)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,208565309711,0,1455585204447,[(1, 874392706)],[5,7,15,23,31,37,39,47,55,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,208128113358,0,1454273615388,[(5, 1311589059),(3, 1311589059)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨6,208565309711,0,1455585204447,[(2, 874392706)],[10,11,15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend [⟨7,208128113358,0,1454273615388,[(10, 1311589059),(3, 1311589059)],[11,15,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,207690917005,0,1452524829976,[(11, 1748785412),(7, 1748785412)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨9,207690917005,0,1452524829976,[(7, 1161592326765)],[23,31,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,207253720652,0,1450338848211,[(23, 2185981765),(15, 2185981765)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,208128113358,0,1247894287442,[(5, 2311959814462)],[37,39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,207690917005,0,1246145502030,[(37, 1748785412),(7, 2312397010815)],[39,47,55,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,207253720652,0,1243959520265,[(39, 2185981765),(15, 2312834207168)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,207253720652,0,1450338848211,[(39, 1162029523118),(23, 2185981765)],[55,63,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,206816524299,0,1447715670093,[(55, 2623178118),(47, 2623178118),(31, 2623178118)],[63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,874392706,0,5683552589,[(15, 3459247501660)],[79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,437196353,0,3060374471,[(79, 2623178118),(31, 3666064025959)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,437196353,0,3060374471,[(79, 2313271403521),(47, 1240899145794)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 3060374471),(95, 3060374471),(63, 1447715670093)],[127]⟩]))))))).toArray,[1,2,3,5,7,10,11,15,23,31,37,39,47,55,63,79,95,111]⟩
def initial : Sparse.Cells := [(19, 57, 23482902105411),(18, 16, 19054345596180),(17, 15, 11047144003996),(16, 6, 3047933507688),(15, 26, -44354066525784),(14, 7, -9128956560247),(13, 10, -10282207790574),(12, 4, -6460405458370),(11, 1, -2591341156288),(10, 9, -25011104806031),(9, 3, -7323227139644),(8, 6, -17707551502272),(7, 3, -6910040094805),(6, 1, -1005336945616),(5, 3, -10808004119939),(4, 1, -4903300970750),(3, 2, -5908637916366),(2, 1, -1006211338322),(1, 1, -4904175363456),(0, 1, -4904612559809)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [171,175,177,181,187]
def batchB000 : List Choice := [⟨1,188,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,35,[]⟩,⟨3,26,[]⟩]
def batchB003 : List Choice := [⟨5,42,[35]⟩,⟨7,16,[]⟩,⟨10,17,[]⟩,⟨11,12,[]⟩]
def batchB007 : List Choice := [⟨15,8,[]⟩,⟨23,13,[9,12]⟩,⟨31,5,[4]⟩,⟨37,2,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R06675

namespace NOTTKernel.R06675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06675

namespace NOTTKernel.R06675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06675

namespace NOTTKernel.R06675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06675

namespace NOTTKernel.R06675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 17, 10734795102173129106352213089557065545649270123319020276796257200918263208323167427313917607060883312758286468189441267799358359491148347822799958866849494141829395977592592818838654112962298102740578968019000561625640598842916972312291328307341901104942713878231914715153840035379244708008285066189225912276555453442773902425573667732202022759550477798194453161974747904944314838472234310136985905631677384051980242898516696607470645357164116970934948589510595002274976570672660793412443548562968839473053700454450693234549869196429526309197003904358223891)] 13 343150901970061042037424713484912404994049)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 17, 10734795102173129106352213089557065545649270123319020276796257200918263208323167427313917607060883312758286468189441267799358359491148347822799958866849494141829395977592592818838654112962298102740578968019000561625640598842916972312291328307341901104942713878231914715153840035379244708008285066189225912276555453442773902425573667732202022759550477798194453161974747904944314838472234310136985905631677384051980242898516696607470645357164116970934948589510595002274976570672660793412443548562968839473053700454450693234549869196429526309197003904358223891)] 12 167554151352568868182336285881304885251)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 188 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 92 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06675

namespace NOTTKernel.R06675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06675

namespace NOTTKernel.R06675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06675

namespace NOTTKernel.R06675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06675

namespace NOTTKernel.R06675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06675

namespace NOTTKernel.R06675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R06675

namespace NOTTKernel.R06675
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,2,7,5,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06675
