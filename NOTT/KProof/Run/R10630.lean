import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040908863970,[],[[37978677112180000,7,6,7],[1092479555506000000000,5,7,8],[1202132288782000,28,5,7,3],[19537602222470000000,32,8,200,1849,9245,3],[45454293300000000,1,0],[45454293300000000,1,1],[45454293300000000,1,2],[45454293300000000,1,3],[45454293300000000,1,4],[45454293300000000,1,5],[45454293300000000,1,6],[45454293300000000,1,7],[45454293300000000,1,8]]⟩
def wire : List Int := (([9,7,-33479517544973,20,0,0,0,3948429308463,0,0,1,1,0,3943883879133,0,1,0,4545429330,2,1,0,3943883879133,0,1,0,4545429330,3,2,1,3939338449803,0,2,2,9090858660,1,9090858660,5,2,1,3939338449803,0,1,1,9090858660,7,3,1,3934793020473] ++ [0,2,5,13636287990,3,13636287990,15,4,1,3930247591143,0,1,7,18181717320,31,5,1,5962141736943,0,1,15,-10159470729000,47,5,1,2723569873031,0,1,15,6033388590560,63,6,1,4755464018831,0,2,47,-12191364874800,31,7240066308672,95,6,1,1215768576772,0,1,31,28478238961026]) ++ ([127,7,1,9090858660,0,2,95,8446744026784,63,33224612121197,159,6,1,8772637196601,0,1,31,-16862972757948,191,7,1,7565959478489,0,2,159,8446744026784,63,-19673468217606,223,7,1,4026264036430,0,2,159,33224612121197,95,-19673468217606,255,8,1,2819586318318,0,3,223,9653421744896,191,37970985281368] ++ [127,-22483963677264,415,7,1,5953050878283,0,1,159,19737104228226,447,8,1,4746373160171,0,2,415,9653421744896,191,22556690546544,479,8,1,1206677718112,0,2,415,37970985281368,223,22556690546544,511,9,1,0,0,3,479,10860099463008,447,42717358441539,255,25376276864862]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,415,447,479,511],20,511,-33479517544973,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3948429308463,0,29703279739708,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] [⟨1,3943883879133,0,29698734310378,[(0, 4545429330)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,3943883879133,0,29698734310378,[(0, 4545429330)],[2,3,7,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] [⟨3,3939338449803,0,29689643451718,[(2, 9090858660),(1, 9090858660)],[3,7,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3939338449803,0,29689643451718,[(1, 9090858660)],[5,7,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3934793020473,0,29676007163728,[(5, 13636287990),(3, 13636287990)],[7,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3930247591143,0,29657825446408,[(7, 18181717320)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5962141736943,0,39817296175408,[(15, -10159470729000)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2723569873031,0,23925560433995,[(15, 6033388590560)],[47,63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,4755464018831,0,36116925308795,[(47, -12191364874800),(31, 7240066308672)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1215768576772,0,11339057214382,[(31, 28478238961026)],[95,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,9090858660,0,2892313187598,[(95, 8446744026784),(63, 33224612121197)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,8772637196601,0,66641402130749,[(31, -16862972757948)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,7565959478489,0,63347262146230,[(159, 8446744026784),(63, -19673468217606)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,4026264036430,0,33416790009552,[(159, 33224612121197),(95, -19673468217606)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2819586318318,0,25376276864862,[(223, 9653421744896),(191, 37970985281368),(127, -22483963677264)],[255,511]⟩] (List.replicate 159 (default : Site))) (HAppend.hAppend [⟨16,5953050878283,0,48831084744376,[(159, 19737104228226)],[415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4746373160171,0,42717358441539,[(415, 9653421744896),(191, 22556690546544)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,1206677718112,0,10860099463008,[(415, 37970985281368),(223, 22556690546544)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(479, 10860099463008),(447, 42717358441539),(255, 25376276864862)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(19, 45, 229159043210133),(18, 9, -58967081971848),(17, 12, -392094346442490),(16, 3, -122158207531185),(15, 24, -539159369597757),(14, 6, -186061973564031),(13, 9, -501906619064889),(12, 3, -181369520215863),(11, 9, -48494501875149),(10, 3, -45345885058941),(9, 6, -227836521623742),(8, 3, -82202023983339),(7, 3, -130780601942019),(6, 3, -100302189755019),(5, 3, -100356734906979),(4, 1, -33465881256983),(3, 2, -66931762513966),(2, 1, -33474972115643),(1, 1, -33474972115643),(0, 1, -33479517544973)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨15,4,[]⟩,⟨31,2,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10630

namespace NOTTKernel.R10630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10630

namespace NOTTKernel.R10630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10630

namespace NOTTKernel.R10630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10630

namespace NOTTKernel.R10630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10630

namespace NOTTKernel.R10630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10630

namespace NOTTKernel.R10630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10630
