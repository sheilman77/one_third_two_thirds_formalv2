import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10579
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,31,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027838886643,[],[[31649754185750000,7,4,5],[34175122907120000,7,5,6],[1113057335569000000000,5,6,8],[11522274775720000000,32,8,200,1849,9245,3],[30932096270000000,1,0],[30932096270000000,1,1],[30932096270000000,1,2],[30932096270000000,1,3],[30932096270000000,1,4],[30932096270000000,1,5],[30932096270000000,1,6],[30932096270000000,1,7],[30932096270000000,1,8]]⟩
def wire : List Int := (([9,7,-19288785609035,21,0,0,0,2332293841785,0,0,1,1,0,2329200632158,0,1,0,3093209627,2,1,0,2329200632158,0,1,0,3093209627,3,2,1,2326107422531,0,2,2,6186419254,1,6186419254,5,2,1,2326107422531,0,1,1,6186419254,7,3,1,2323014212904] ++ [0,2,5,9279628881,3,9279628881,15,4,1,5069055658990,0,1,7,-10984165784344,31,5,1,1114332390502,0,1,15,19773616342440,47,5,1,3964002897370,0,1,15,5525263808100,63,6,1,9279628882,0,2,47,23728339610928,31,6630316569720,79,5,1,6257360068937,0,1,15,-5941522049735]) ++ ([95,6,1,2302636800449,0,2,79,23728339610928,31,-7129826459682,111,6,1,5152307307317,0,2,79,6630316569720,47,-7129826459682,127,7,1,1197584038829,0,3,111,27683062879416,95,7735369331340,63,-8318130869629,159,6,1,1111239180875,0,1,31,18559257762,191,7,1,6186419255,0,2,159,7735369331340] ++ ([63,21652467389,223,7,1,2299543590822,0,2,159,-8318130869629,95,21652467389,255,8,1,1194490829202,0,3,223,8840422092960,191,-9506435279576,127,24745677016,367,7,1,3957816478115,0,1,111,8361435804414,383,8,1,3093209627,0,2,367,31637786147904,127,9555926633616,511,9,1,0,0,2] ++ [383,27838886643,255,10750417462818])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,367,383,511],21,511,-19288785609035,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2332293841785,0,16703961036208,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩] [⟨1,2329200632158,0,16700867826581,[(0, 3093209627)],[1,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩]) (HAppend.hAppend [⟨2,2329200632158,0,16700867826581,[(0, 3093209627)],[2,3,7,15,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩] [⟨3,2326107422531,0,16694681407327,[(2, 6186419254),(1, 6186419254)],[3,7,15,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2326107422531,0,16694681407327,[(1, 6186419254)],[5,7,15,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2323014212904,0,16685401778446,[(5, 9279628881),(3, 9279628881)],[7,15,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5069055658990,0,27669567562790,[(7, -10984165784344)],[15,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,1114332390502,0,7895951220350,[(15, 19773616342440)],[31,63,95,127,159,191,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,3964002897370,0,24993974261558,[(15, 5525263808100)],[47,63,111,127,191,255,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,9279628882,0,1265634650630,[(47, 23728339610928),(31, 6630316569720)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,6257360068937,0,41047474462527,[(15, -5941522049735)],[79,95,111,127,223,255,367,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,2302636800449,0,17319134851599,[(79, 23728339610928),(31, -7129826459682)],[95,127,223,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,5152307307317,0,37266828399675,[(79, 6630316569720),(47, -7129826459682)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1197584038829,0,9583765520259,[(111, 27683062879416),(95, 7735369331340),(63, -8318130869629)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,1111239180875,0,8979351514582,[(31, 18559257762)],[159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,6186419255,0,1243982183242,[(159, 7735369331340),(63, 21652467389)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,2299543590822,0,19590839555778,[(159, -8318130869629),(95, 21652467389)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,1194490829202,0,10750417462818,[(223, 8840422092960),(191, -9506435279576),(127, 24745677016)],[255,511]⟩] (List.replicate 111 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3957816478115,0,31665625034547,[(111, 8361435804414)],[367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,3093209627,0,27838886643,[(367, 31637786147904),(127, 9555926633616)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 27838886643),(255, 10750417462818)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,367,383]⟩
def initial : Sparse.Cells := [(20, 60, 187892543910015),(19, 24, 101268230446785),(18, 6, -134105042382009),(17, 36, -301058848477650),(16, 9, -146445657892647),(15, 9, -22604370628029),(14, 3, -31386649606245),(13, 18, -126460123463718),(12, 6, -184273657208493),(11, 6, -90234530481849),(10, 3, -108587742556056),(9, 6, -14553743820138),(8, 3, -74187384982551),(7, 3, -31442327379531),(6, 3, -90763176406851),(5, 3, -57810679053819),(4, 1, -19279505980154),(3, 2, -38559011960308),(2, 1, -19285692399408),(1, 1, -19285692399408),(0, 1, -19288785609035)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,2,[]⟩,⟨7,1,[]⟩,⟨15,0,[]⟩,⟨31,12,[]⟩,⟨47,3,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10579

namespace NOTTKernel.R10579
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10579

namespace NOTTKernel.R10579
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10579

namespace NOTTKernel.R10579
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10579

namespace NOTTKernel.R10579
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10579

namespace NOTTKernel.R10579
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10579

namespace NOTTKernel.R10579
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,31,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10579
