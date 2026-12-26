import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,127,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003602600919,[],[[285329585530800000,0,5,6],[123140245011750000,2,5,6],[22210943442220000,7,7,8],[24628049002350000000,32,8,100,997,9970,5],[4002889910000000,1,0],[4002889910000000,1,1],[4002889910000000,1,2],[4002889910000000,1,3],[4002889910000000,1,4],[4002889910000000,1,5],[4002889910000000,1,6],[4002889910000000,1,7],[4002889910000000,1,8]]⟩
def wire : List Int := (([9,7,-22689707424488,22,0,0,0,2466407501153,0,0,1,1,0,2466007212162,0,1,0,400288991,2,1,0,2466007212162,0,1,0,400288991,3,2,1,2465606923171,0,2,2,800577982,1,800577982,5,2,1,2465606923171,0,1,1,800577982,7,3,1,2465206634180] ++ [0,2,5,1200866973,3,1200866973,11,3,1,2465206634180,0,1,3,1200866973,15,4,1,2464806345189,0,2,11,1601155964,7,1601155964,21,3,1,2465206634180,0,1,5,1200866973,23,4,1,3016859344446,0,2,21,-2206610841064,7,-2206610841064,31,5,1,3016459055455,0,2]) ++ ([23,2001444955,15,-2758263551330,47,5,1,1601155963,0,1,15,12316025946130,63,6,1,553253866229,0,2,47,-3309916261596,31,14779231135356,95,6,1,5478863666699,0,1,31,-11921131812156,127,7,1,3015658477473,0,2,95,17242436324582,63,-17236832278708,255,8,1,242110845004,0,1,127,22188381059752] ++ ([279,5,1,2774748499442,0,1,23,1210554225020,287,6,1,2774348210451,0,2,279,2401733946,31,1452665070024,319,7,1,311143021225,0,2,287,17242436324582,63,1694775915028,351,7,1,5236752821695,0,2,287,-14383536423400,95,1694775915028,383,8,1,2773547632469,0,3,351,19705641513808,319,-19699236889952] ++ [127,1936886760032,511,9,1,0,0,2,383,24961928692221,255,2178997605036])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255,279,287,319,351,383,511],22,511,-22689707424488,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2466407501153,0,15967580291741,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255,279,287,319,351,383,511]⟩] [⟨1,2466007212162,0,15967180002750,[(0, 400288991)],[1,3,5,7,11,15,21,23,31,47,63,95,127,255,279,287,319,351,383,511]⟩]) (HAppend.hAppend [⟨2,2466007212162,0,15967180002750,[(0, 400288991)],[2,3,7,11,15,23,31,47,63,95,127,255,279,287,319,351,383,511]⟩] (HAppend.hAppend [⟨3,2465606923171,0,15966379424768,[(2, 800577982),(1, 800577982)],[3,7,11,15,23,31,47,63,95,127,255,279,287,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2465606923171,0,15966379424768,[(1, 800577982)],[5,7,15,21,23,31,47,63,95,127,255,279,287,319,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2465206634180,0,15965178557795,[(5, 1200866973),(3, 1200866973)],[7,15,23,31,47,63,95,127,255,279,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2465206634180,0,15965178557795,[(3, 1200866973)],[11,15,31,47,63,95,127,255,287,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2464806345189,0,15963577401831,[(11, 1601155964),(7, 1601155964)],[15,31,47,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2465206634180,0,19532089456544,[(5, 1200866973)],[21,23,31,63,95,127,255,279,287,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3016859344446,0,21738700297608,[(21, -2206610841064),(7, -2206610841064)],[23,31,63,95,127,255,279,287,319,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,3016459055455,0,21736698852653,[(23, 2001444955),(15, -2758263551330)],[31,63,95,127,255,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1601155963,0,3647551455701,[(15, 12316025946130)],[47,63,127,255,319,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,553253866229,0,6957467717297,[(47, -3309916261596),(31, 14779231135356)],[63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨13,5478863666699,0,41609814989370,[(31, -11921131812156)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,3015658477473,0,24367378664788,[(95, 17242436324582),(63, -17236832278708)],[127,255,383,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨15,242110845004,0,2178997605036,[(127, 22188381059752)],[255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,2774748499442,0,22507529860797,[(23, 1210554225020)],[279,287,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,2774348210451,0,22505128126851,[(279, 2401733946),(31, 1452665070024)],[287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,311143021225,0,5262691802269,[(287, 17242436324582),(63, 1694775915028)],[319,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5236752821695,0,44667570206029,[(287, -14383536423400),(95, 1694775915028)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,2773547632469,0,24961928692221,[(351, 19705641513808),(319, -19699236889952),(127, 1936886760032)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 24961928692221),(255, 2178997605036)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,255,279,287,319,351,383]⟩
def initial : Sparse.Cells := [(21, 95, 102154822131406),(20, 72, -1673169946124248),(19, 22, -814248034790984),(18, 27, -222731217214690),(17, 13, -308437357436488),(16, 4, -94733449226344),(15, 23, -72051042500086),(14, 23, -582383806874382),(13, 9, -334077687085548),(12, 14, -162172394808160),(11, 5, -51848392942240),(10, 9, -226787500776144),(9, 4, -99575666126424),(8, 1, -22687305690542),(7, 5, -113428522672890),(6, 2, -45374611381084),(5, 3, -68061917071626),(4, 1, -22688506557515),(3, 2, -45377013115030),(2, 1, -22689307135497),(1, 1, -22689307135497),(0, 1, -22689707424488)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,34,[]⟩,⟨5,30,[]⟩,⟨7,24,[]⟩]
def batchB003 : List Choice := [⟨11,26,[]⟩,⟨15,20,[]⟩,⟨21,9,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨47,20,[16,17,18]⟩]
def batchB009 : List Choice := [⟨63,7,[5]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,3,[1,2]⟩,⟨279,3,[]⟩,⟨287,2,[]⟩,⟨319,1,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB009))⟩
end NOTTKernel.R09582

namespace NOTTKernel.R09582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09582

namespace NOTTKernel.R09582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09582

namespace NOTTKernel.R09582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09582

namespace NOTTKernel.R09582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09582

namespace NOTTKernel.R09582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09582

namespace NOTTKernel.R09582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09582

namespace NOTTKernel.R09582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB009))
end NOTTKernel.R09582

namespace NOTTKernel.R09582
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,127,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09582
