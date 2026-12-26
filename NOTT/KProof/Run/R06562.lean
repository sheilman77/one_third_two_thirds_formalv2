import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,255],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002728978038,[],[[237616924565800000,4,1,2],[38119153771710000,7,5,6],[1435746131513000000000,5,6,8],[2376169245658000000,27,9418],[3032197820000000,1,0],[3032197820000000,1,1],[3032197820000000,1,2],[3032197820000000,1,3],[3032197820000000,1,4],[3032197820000000,1,5],[3032197820000000,1,6],[3032197820000000,1,7],[3032197820000000,1,8]]⟩
def wire : List Int := (([9,6,-20202086438391,19,0,0,0,2551883344777,-14257015473948,0,1,1,0,2724565246079,-14257015473948,1,0,-172681901302,2,1,1,2425758254,0,1,0,2549457586523,3,2,1,175107659556,0,2,2,-345363802604,1,5098915173046,5,2,1,4927446150872,-14257015473948,1,1,-4405761809586,7,3,1,2377988564349] ++ [0,2,5,7648372759569,3,-6608642714379,9,2,1,2724262026297,-14257015473948,1,1,606439564,11,3,1,174804439774,0,2,9,7648372759569,3,909659346,13,3,1,4927142931090,-14257015473948,2,9,-6608642714379,5,909659346,15,4,1,2377685344567,0,3,13,10197830346092,11,-8811523619172,7,1212879128,23,4]) ++ ([1,4760883043076,0,1,7,-9531577914908,31,5,1,4760579823294,0,2,23,1516098910,15,-11914472393635,63,6,1,909659346,0,1,31,28558020983688,87,5,1,5701002937439,0,1,23,-4700599471815,95,6,1,5700699717657,0,2,87,1819318692,31,-5640719366178,127,7,1,941029553709,0,2] ++ [95,33317691147636,63,-6580839260541,191,7,1,606439564,0,1,63,2122538474,255,8,1,940726333927,0,2,191,-7520959154904,127,2425758256,511,9,1,0,0,1,255,8466537005343]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,511],19,511,-20202086438391,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2551883344777,-14257015473948,10984728803059,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,511]⟩] [⟨1,2724565246079,-14257015473948,13879550192186,[(0, -172681901302)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,511]⟩]) (HAppend.hAppend [⟨2,2425758254,0,8435271216536,[(0, 2549457586523)],[2,3,7,11,15,23,31,63,87,95,127,191,255,511]⟩] [⟨3,175107659556,0,8780635019140,[(2, -345363802604),(1, 5098915173046)],[3,7,11,15,23,31,63,87,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4927446150872,-14257015473948,25240834617663,[(1, -4405761809586)],[5,7,13,15,23,31,63,87,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2377988564349,0,17592461858094,[(5, 7648372759569),(3, -6608642714379)],[7,15,23,31,63,87,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2724262026297,-14257015473948,16428098119363,[(1, 606439564)],[9,11,13,15,31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,174804439774,0,8779725359794,[(9, 7648372759569),(3, 909659346)],[11,15,31,63,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4927142931090,-14257015473948,27789079325058,[(9, -6608642714379),(5, 909659346)],[13,15,31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2377685344567,0,17591248978966,[(13, 10197830346092),(11, -8811523619172),(7, 1212879128)],[15,31,63,95,127,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4760883043076,0,29507237471511,[(7, -9531577914908)],[23,31,63,87,95,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4760579823294,0,29505721372601,[(23, 1516098910),(15, -11914472393635)],[31,63,95,127,191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,909659346,0,947700388913,[(31, 28558020983688)],[63,127,191,255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨13,5701002937439,0,41788473229927,[(23, -4700599471815)],[87,95,127,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5700699717657,0,41786653911235,[(87, 1819318692),(31, -5640719366178)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,941029553709,0,8468962763599,[(95, 33317691147636),(63, -6580839260541)],[127,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,606439564,0,945577850439,[(63, 2122538474)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,940726333927,0,8466537005343,[(191, -7520959154904),(127, 2425758256)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨18,0,0,0,[(255, 8466537005343)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255]⟩
def initial : Sparse.Cells := [(18, 36, 11277240883597),(17, 36, -293518091308751),(16, 11, -40786475407842),(15, 25, -170061709153365),(14, 14, -523310330023262),(13, 3, -106319820799756),(12, 11, -40809823331056),(11, 11, -354948054151624),(10, 3, -92218022384311),(9, 8, -167418800914963),(8, 2, -80276456052337),(7, 3, -45997815642987),(6, 1, -34631177374077),(5, 3, -63623288639587),(4, 1, -39037545623227),(3, 2, -33273845821119),(2, 1, -17652628851868),(1, 1, -34631783813641),(0, 1, -34459101912339)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,38,[]⟩,⟨3,14,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,32,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,4,[]⟩,⟨31,5,[]⟩,⟨63,4,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R06562

namespace NOTTKernel.R06562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06562

namespace NOTTKernel.R06562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06562

namespace NOTTKernel.R06562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06562

namespace NOTTKernel.R06562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06562

namespace NOTTKernel.R06562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06562

namespace NOTTKernel.R06562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R06562

namespace NOTTKernel.R06562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,255],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06562
