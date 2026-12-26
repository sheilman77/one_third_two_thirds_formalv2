import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,3,7,7,31,63],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216326402399601893158560,[],[[4679843065944441030719270000,7,4,5],[237287702936874594608301000000000,5,5,7],[135347927120437012786389000,12,3,5],[3312432605150000,24,6,2429423538340000,17370884141003613],[301342705379600000,24,7,1214711769170000,9492800247880647],[2018291537002366448200000000,1,0],[2018291537002366448200000000,1,1],[2018291537002366448200000000,1,2],[2018291537002366448200000000,1,3],[2018291537002366448200000000,1,4],[2018291537002366448200000000,1,5],[2018291537002366448200000000,1,6],[2018291537002366448200000000,1,7]]⟩
def wire : List Int := (([8,0,-21297093317474,16,0,0,1,3092968021578,0,0,1,1,1,3091306482118,0,1,0,1661539460,3,2,1,3089644942658,0,1,1,3323078920,7,3,1,5999004859610,0,1,3,-8728079750856,11,3,1,1973744366781,0,1,3,3347701727631,15,4,1,4883104283733,0,2] ++ [11,-11637439667808,7,4463602303508,23,4,1,1187133846361,0,1,7,19247484052996,31,5,1,71233270484,0,2,23,5579502879385,15,24059355066245,39,4,1,7057321753792,0,1,7,-4233267576728,47,5,1,5941421177915,0,2,39,5579502879385,15,-5291584470910,55,5,1,2245450740543,0,2,39,24059355066245]) ++ ([23,-5291584470910,63,6,1,1129550164666,0,3,55,6695403455262,47,28871226079494,31,-6349901365092,95,6,1,3323078921,0,1,31,407461149378,127,7,1,1061639973103,0,2,95,-7408218259274,63,475371340941,191,7,1,67910191563,0,1,63,7431479811721,255,8,1,0,0,2,191,543281532504] ++ [127,8493119784824]))
def view : Image := ⟨[0,1,3,7,11,15,23,31,39,47,55,63,95,127,191,255],16,255,-21297093317474,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3092968021578,0,17266964419376,[],[0,1,3,7,11,15,23,31,39,47,55,63,95,127,191,255]⟩] (HAppend.hAppend [⟨1,3091306482118,0,17265302879916,[(0, 1661539460)],[1,3,7,11,15,23,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨2,3089644942658,0,17261979800996,[(1, 3323078920)],[3,7,11,15,23,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨3,5999004859610,0,26319349607309,[(3, -8728079750856)],[7,15,23,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨4,1973744366781,0,13914278073365,[(3, 3347701727631)],[11,15,31,47,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨5,4883104283733,0,25551717741173,[(11, -11637439667808),(7, 4463602303508)],[15,31,47,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1187133846361,0,7071865554313,[(7, 19247484052996)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,71233270484,0,1492362674928,[(23, 5579502879385),(15, 24059355066245)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,7057321753792,0,38729519865732,[(7, -4233267576728)],[39,47,55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,5941421177915,0,36845987423719,[(39, 5579502879385),(15, -5291584470910)],[47,63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2245450740543,0,14670164799487,[(39, 24059355066245),(23, -5291584470910)],[55,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1129550164666,0,7974761344225,[(55, 6695403455262),(47, 28871226079494),(31, -6349901365092)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,3323078921,0,1084901525550,[(31, 407461149378)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,1061639973103,0,8493119784824,[(95, -7408218259274),(63, 475371340941)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,67910191563,0,543281532504,[(63, 7431479811721)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,0,0,0,[(191, 543281532504),(127, 8493119784824)],[255]⟩])))))).toArray,[0,1,3,7,11,15,23,31,39,47,55,63,95,127,191]⟩
def initial : Sparse.Cells := [(15, 19, 23986007973542),(14, 8, 7539750673583),(13, 11, -81324312593137),(12, 3, -10990540722658),(11, 8, -51912087820185),(10, 2, -26258389828297),(9, 3, -94395554874826),(8, 1, -34253456026678),(7, 3, -12212924170792),(6, 1, -10772704396954),(5, 2, -55138432785713),(4, 1, -17944406971463),(3, 1, -30020188449950),(2, 1, -21292108699094),(1, 1, -21295431778014),(0, 1, -21297093317474)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,9,[]⟩,⟨1,8,[]⟩,⟨3,7,[]⟩,⟨7,5,[]⟩,⟨11,6,[]⟩,⟨15,5,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R11028

namespace NOTTKernel.R11028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11028

namespace NOTTKernel.R11028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11028

namespace NOTTKernel.R11028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11028

namespace NOTTKernel.R11028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11028

namespace NOTTKernel.R11028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R11028

namespace NOTTKernel.R11028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,3,7,7,31,63],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11028
