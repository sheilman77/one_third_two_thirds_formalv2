import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01096
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,111],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033604604784,[],[[48199396097210000,7,4,5],[259003019513950000000,25,7,20,173],[42005755980000000,1,0],[42005755980000000,1,1],[42005755980000000,1,2],[42005755980000000,1,3],[42005755980000000,1,4],[42005755980000000,1,5],[42005755980000000,1,6],[42005755980000000,1,7]]⟩
def wire : List Int := (([8,4,-43398682489003,22,0,0,0,5213664995062,0,0,1,1,1,5209464419464,0,1,0,4200575598,2,1,1,5209464419464,0,1,0,4200575598,3,2,1,5205263843866,0,2,2,8401151196,1,8401151196,5,2,1,5205263843866,0,1,1,8401151196,7,3,1,6399059258265] ++ [0,2,5,-3581386243197,3,-3581386243197,9,2,1,5205263843866,0,1,1,8401151196,11,3,1,5201063268268,0,2,9,12601726794,3,12601726794,13,3,1,5201063268268,0,2,9,12601726794,5,12601726794,15,4,1,6394858682667,0,3,13,-4775181657596,11,-4775181657596,7,16802302392,23,4]) ++ ([1,376923082950,0,1,7,24088544701260,31,5,1,372722507352,0,2,23,21002877990,15,30110680876575,39,4,1,11214798292388,0,1,7,-19262956136492,47,5,1,11210597716790,0,2,39,21002877990,15,-24078695170615,55,5,1,5192662117073,0,2,39,30110680876575,23,-24078695170615,63,6,1,5188461541475] ++ ([0,3,55,25203453588,47,36132817051890,31,-28894434204738,79,5,1,6390658107069,0,1,15,21002877990,95,6,1,368521931754,0,2,79,36132817051890,31,25203453588,111,6,1,11206397141192,0,2,79,-28894434204738,47,25203453588,127,7,1,5184260965877,0,3,111,42154953227205,95,-33710173238861,63,29404029186] ++ [239,7,1,6022136175315,0,1,111,36289826761139,255,8,1,0,0,2,239,48177089402520,127,41474087727016])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,239,255],22,255,-43398682489003,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5213664995062,0,28329881004590,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] [⟨1,5209464419464,0,28325680428992,[(0, 4200575598)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,5209464419464,0,28325680428992,[(0, 4200575598)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,5205263843866,0,28317279277796,[(2, 8401151196),(1, 8401151196)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5205263843866,0,28317279277796,[(1, 8401151196)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6399059258265,0,31898665520993,[(5, -3581386243197),(3, -3581386243197)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,5205263843866,0,33137218887516,[(1, 8401151196)],[9,11,13,15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5201063268268,0,33124617160722,[(9, 12601726794),(3, 12601726794)],[11,15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5201063268268,0,33124617160722,[(9, 12601726794),(5, 12601726794)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6394858682667,0,37899798818318,[(13, -4775181657596),(11, -4775181657596),(7, 16802302392)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,376923082950,0,7810120819733,[(7, 24088544701260)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,372722507352,0,7789117941743,[(23, 21002877990),(15, 30110680876575)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,11214798292388,0,71639376086365,[(7, -19262956136492)],[39,47,55,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,11210597716790,0,77636308808092,[(39, 21002877990),(15, -24078695170615)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,5192662117073,0,41528695209790,[(39, 30110680876575),(23, -24078695170615)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,5188461541475,0,41503491756202,[(55, 25203453588),(47, 36132817051890),(31, -28894434204738)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,6390658107069,0,43896731540045,[(15, 21002877990)],[79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,368521931754,0,7763914488155,[(79, 36132817051890),(31, 25203453588)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,11206397141192,0,83629040954221,[(79, -28894434204738),(47, 25203453588)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5184260965877,0,41474087727016,[(111, 42154953227205),(95, -33710173238861),(63, 29404029186)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨20,6022136175315,0,48177089402520,[(111, 36289826761139)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 48177089402520),(127, 41474087727016)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(21, 85, 280151585093301),(20, 19, -695651921467713),(19, 66, -2676850982069922),(18, 19, -1385158629929354),(17, 19, -301371108985554),(16, 8, -381427274550177),(15, 28, -1151595375750758),(14, 6, -249232079220252),(13, 11, -772853119730741),(12, 3, -198691269425694),(11, 11, -209283608839965),(10, 3, -68636766912438),(9, 8, -381595297574097),(8, 2, -86746958070830),(7, 3, -130120437106245),(6, 1, -43386080762209),(5, 3, -140902401016218),(4, 1, -43386080762209),(3, 2, -86772161524418),(2, 1, -43394481913405),(1, 1, -43394481913405),(0, 1, -43398682489003)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,52,[]⟩,⟨2,40,[]⟩]
def batchB002 : List Choice := [⟨3,28,[]⟩,⟨5,28,[]⟩,⟨7,20,[]⟩,⟨9,9,[]⟩]
def batchB006 : List Choice := [⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R01096

namespace NOTTKernel.R01096
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01096

namespace NOTTKernel.R01096
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01096

namespace NOTTKernel.R01096
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01096

namespace NOTTKernel.R01096
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01096

namespace NOTTKernel.R01096
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01096

namespace NOTTKernel.R01096
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01096

namespace NOTTKernel.R01096
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R01096

namespace NOTTKernel.R01096
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,111],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01096
