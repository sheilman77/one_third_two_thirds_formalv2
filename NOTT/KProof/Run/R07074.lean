import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,63,255],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017162526807,[],[[250000000000000000,2,6,7],[250000000000000000000,26,8,20,177],[19069474230000000,1,0],[19069474230000000,1,1],[19069474230000000,1,2],[19069474230000000,1,3],[19069474230000000,1,4],[19069474230000000,1,5],[19069474230000000,1,6],[19069474230000000,1,7],[19069474230000000,1,8]]⟩
def wire : List Int := (([9,1,-41035903680510,19,0,0,0,5017162526807,0,0,1,1,1,5015255579384,0,1,0,1906947423,2,1,1,5015255579384,0,1,0,1906947423,3,2,1,5013348631961,0,2,2,3813894846,1,3813894846,5,2,1,5013348631961,0,1,1,3813894846,7,3,1,5011441684538] ++ [0,2,5,5720842269,3,5720842269,11,3,1,5011441684538,0,1,3,5720842269,15,4,1,5009534737115,0,2,11,7627789692,7,7627789692,21,3,1,5011441684538,0,1,5,5720842269,23,4,1,5009534737115,0,2,21,7627789692,7,7627789692,31,5,1,5007627789692,0,2]) ++ ([23,9534737115,15,9534737115,43,4,1,5009534737115,0,1,11,7627789692,47,5,1,5007627789692,0,2,43,9534737115,15,9534737115,63,6,1,5005720842269,0,2,47,11441684538,31,11441684538,95,6,1,5720842269,0,1,31,30011441684538,127,7,1,3813894846,0,2,95,13348631961] ++ [63,35013348631961,191,7,1,10003813894846,0,1,63,-34986651368039,255,8,1,5001906947423,0,2,191,40015255579384,127,-39984744420616,511,9,1,0,0,1,255,45017162526807]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,511],19,511,-41035903680510,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5017162526807,0,35085812634035,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,511]⟩] [⟨1,5015255579384,0,35083905686612,[(0, 1906947423)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,511]⟩]) (HAppend.hAppend [⟨2,5015255579384,0,35083905686612,[(0, 1906947423)],[2,3,7,11,15,23,31,43,47,63,95,127,191,255,511]⟩] [⟨3,5013348631961,0,35080091791766,[(2, 3813894846),(1, 3813894846)],[3,7,11,15,23,31,43,47,63,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5013348631961,0,35080091791766,[(1, 3813894846)],[5,7,15,21,23,31,47,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5011441684538,0,35074370949497,[(5, 5720842269),(3, 5720842269)],[7,15,23,31,47,63,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5011441684538,0,35074370949497,[(3, 5720842269)],[11,15,31,43,47,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5009534737115,0,35066743159805,[(11, 7627789692),(7, 7627789692)],[15,31,47,63,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5011441684538,0,35074370949497,[(5, 5720842269)],[21,23,31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5009534737115,0,35066743159805,[(21, 7627789692),(7, 7627789692)],[23,31,63,95,127,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,5007627789692,0,35057208422690,[(23, 9534737115),(15, 9534737115)],[31,63,95,127,191,255,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,5009534737115,0,40066743159805,[(11, 7627789692)],[43,47,63,127,191,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5007627789692,0,40057208422690,[(43, 9534737115),(15, 9534737115)],[47,63,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,5005720842269,0,40045766738152,[(47, 11441684538),(31, 11441684538)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5720842269,0,5045766738152,[(31, 30011441684538)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,3813894846,0,5032418106191,[(95, 13348631961),(63, 35013348631961)],[127,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,10003813894846,0,85032418106191,[(63, -34986651368039)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,5001906947423,0,45017162526807,[(191, 40015255579384),(127, -39984744420616)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨18,0,0,0,[(255, 45017162526807)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255]⟩
def initial : Sparse.Cells := [(18, 41, 76046267094525),(17, 41, -1769657396504562),(16, 16, -1215720146442656),(15, 25, -194562728816650),(14, 9, -98962720061643),(13, 16, -655933724554032),(12, 7, -287051096284155),(11, 2, -82033668412560),(10, 9, -369065695222485),(9, 4, -164067336825120),(8, 1, -41024461995972),(7, 5, -205084171031400),(6, 2, -82048923991944),(5, 3, -123073385987916),(4, 1, -41030182838241),(3, 2, -82060365676482),(2, 1, -41033996733087),(1, 1, -41033996733087),(0, 1, -41035903680510)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,7,[]⟩,⟨11,6,[]⟩,⟨15,5,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩]
def batchB013 : List Choice := [⟨95,4,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB013)⟩
end NOTTKernel.R07074

namespace NOTTKernel.R07074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07074

namespace NOTTKernel.R07074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07074

namespace NOTTKernel.R07074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07074

namespace NOTTKernel.R07074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07074

namespace NOTTKernel.R07074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07074

namespace NOTTKernel.R07074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB013)
end NOTTKernel.R07074

namespace NOTTKernel.R07074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,63,255],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07074
