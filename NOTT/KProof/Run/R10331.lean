import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004340609032,[],[[833687216186700000,0,5,6],[46367237435900000,4,4,5],[3443330467390000,7,5,6],[8556649931640000000,1,7],[5425761290000000,1,0],[5425761290000000,1,1],[5425761290000000,1,2],[5425761290000000,1,3],[5425761290000000,1,4],[5425761290000000,1,5],[5425761290000000,1,6]]⟩
def wire : List Int := (([8,7,-10516359301886,17,0,0,0,859463026065,0,0,1,1,0,858920449936,0,1,0,542576129,2,1,0,858920449936,0,1,0,542576129,3,2,1,858377873807,0,2,2,1085152258,1,1085152258,5,2,1,858377873807,0,1,1,1085152258,7,3,1,891590646532] ++ [0,2,5,-99638318175,3,-99638318175,15,4,1,1010387398024,0,1,7,-475187005968,23,4,1,393620347191,0,1,7,1991881197364,31,5,1,512417098683,0,2,23,-593983757460,15,2489851496705,47,5,1,1009844821895,0,1,15,2712880645,63,6,1,511874522554,0,2,47,2987821796046]) ++ ([31,3255456774,79,5,1,1354177868634,0,1,15,6617919808817,95,6,1,856207569293,0,2,79,2987821796046,31,6274129338207,111,6,1,1353635292505,0,2,79,3255456774,47,-2062742823660,127,7,1,855664993164,0,3,111,3485792095387,95,3798032903,63,-2406533294270,223,7,1,542576129,0,1] ++ [95,5989654952148,255,8,1,0,0,2,223,4340609032,127,6845319945312]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,223,255],17,255,-10516359301886,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,859463026065,0,5741928957932,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨1,858920449936,0,5741386381803,[(0, 542576129)],[1,3,5,7,15,23,31,47,63,79,95,111,127,223,255]⟩] [⟨2,858920449936,0,5741386381803,[(0, 542576129)],[2,3,7,15,23,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,858377873807,0,5740301229545,[(2, 1085152258),(1, 1085152258)],[3,7,15,23,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,858377873807,0,5740301229545,[(1, 1085152258)],[5,7,15,23,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,891590646532,0,5839939547720,[(5, -99638318175),(3, -99638318175)],[7,15,23,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,1010387398024,0,6931893604521,[(7, -475187005968)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,393620347191,0,3848058350356,[(7, 1991881197364)],[23,31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,512417098683,0,4442042107816,[(23, -593983757460),(15, 2489851496705)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1009844821895,0,7426608447088,[(15, 2712880645)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,511874522554,0,4438786651042,[(47, 2987821796046),(31, 3255456774)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1354177868634,0,8981817357226,[(15, 6617919808817)],[79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,856207569293,0,5993995561180,[(79, 2987821796046),(31, 6274129338207)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1353635292505,0,10331112040699,[(79, 3255456774),(47, -2062742823660)],[111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,855664993164,0,6845319945312,[(111, 3485792095387),(95, 3798032903),(63, -2406533294270)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨15,542576129,0,4340609032,[(95, 5989654952148)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(223, 4340609032),(127, 6845319945312)],[255]⟩])))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(16, 33, 46433394245241),(15, 9, 33651691162116),(14, 24, -151545041085651),(13, 6, -52853905418124),(12, 9, -20255203407216),(11, 3, -13414911266475),(10, 9, -77726067480330),(9, 3, -33260532050991),(8, 6, -53448533558121),(7, 3, -25867466082930),(6, 3, -33268670692926),(5, 3, -31843109675022),(4, 1, -10514731573499),(3, 2, -21029463146998),(2, 1, -10515816725757),(1, 1, -10515816725757),(0, 1, -10516359301886)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,68,[]⟩]
def batchB001 : List Choice := [⟨5,62,[]⟩,⟨7,28,[]⟩]
def batchB003 : List Choice := [⟨15,10,[]⟩,⟨23,10,[]⟩,⟨31,6,[]⟩,⟨47,2,[]⟩,⟨63,3,[1]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R10331

namespace NOTTKernel.R10331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10331

namespace NOTTKernel.R10331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10331

namespace NOTTKernel.R10331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10331

namespace NOTTKernel.R10331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10331

namespace NOTTKernel.R10331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10331

namespace NOTTKernel.R10331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10331

namespace NOTTKernel.R10331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R10331

namespace NOTTKernel.R10331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10331
