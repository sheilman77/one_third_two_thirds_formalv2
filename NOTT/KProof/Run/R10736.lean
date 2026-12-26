import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,31,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050728459320,[],[[8531371749780000,7,6,7],[1966831922497000000000,5,7,8],[4146862825022000,28,5,7,3],[15165840387515000000,32,8,200,1849,9245,3],[56364954800000000,1,0],[56364954800000000,1,1],[56364954800000000,1,2],[56364954800000000,1,3],[56364954800000000,1,4],[56364954800000000,1,5],[56364954800000000,1,6],[56364954800000000,1,7],[56364954800000000,1,8]]⟩
def wire : List Int := (([9,7,-22421240226973,17,0,0,0,3083896536822,0,0,1,1,0,3078260041342,0,1,0,5636495480,2,1,0,3078260041342,0,1,0,5636495480,3,2,1,3072623545862,0,2,2,11272990960,1,11272990960,5,2,1,3072623545862,0,1,1,11272990960,7,3,1,3066987050382] ++ [0,2,5,16909486440,3,16909486440,15,4,1,3061350554902,0,1,7,22545981920,31,5,1,5234593226760,0,1,15,-10866213359290,63,6,1,1082093906258,0,1,31,24914995923012,95,6,1,4163772311462,0,1,31,6424925491788,127,7,1,11272990960,0,2,95,29067495243514,63,7495746407086]) ++ ([159,6,1,6295292886286,0,1,31,-6364197957156,191,7,1,2142793565784,0,2,159,29067495243514,63,-7424897616682,223,7,1,5224471970988,0,2,159,7495746407086,95,-7424897616682,255,8,1,1071972650486,0,3,223,33219994564016,191,8566567322384,127,-8485597276208,447,8,1,1070820915298,0,1,191,8575781203888] ++ [511,9,1,0,0,2,447,9637388237682,255,9647753854374]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,447,511],17,511,-22421240226973,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3083896536822,0,22763050503774,[],[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,3078260041342,0,22757414008294,[(0, 5636495480)],[1,3,5,7,15,31,63,95,127,159,191,223,255,447,511]⟩] [⟨2,3078260041342,0,22757414008294,[(0, 5636495480)],[2,3,7,15,31,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3072623545862,0,22746141017334,[(2, 11272990960),(1, 11272990960)],[3,7,15,31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3072623545862,0,22746141017334,[(1, 11272990960)],[5,7,15,31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3066987050382,0,22729231530894,[(5, 16909486440),(3, 16909486440)],[7,15,31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,3061350554902,0,22706685548974,[(7, 22545981920)],[15,31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5234593226760,0,33572898908264,[(15, -10866213359290)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,1082093906258,0,8657902985252,[(31, 24914995923012)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4163772311462,0,30229651821680,[(31, 6424925491788)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,11272990960,0,1162156578166,[(95, 29067495243514),(63, 7495746407086)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,6295292886286,0,47280664685084,[(31, -6364197957156)],[159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,2142793565784,0,18213169441570,[(159, 29067495243514),(63, -7424897616682)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,5224471970988,0,42867748418390,[(159, 7495746407086),(95, -7424897616682)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,1071972650486,0,9647753854374,[(223, 33219994564016),(191, 8566567322384),(127, -8485597276208)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨15,1070820915298,0,9637388237682,[(191, 8575781203888)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(447, 9637388237682),(255, 9647753854374)],[511]⟩])))))).toArray,[3,5,7,15,31,63,95,127,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(16, 24, 130462838261628),(15, 6, -27351657787386),(14, 18, -73669402755810),(13, 6, -198991802813670),(12, 6, -78806345010714),(11, 3, -118785859765857),(10, 6, 4322957407422),(9, 3, -80418489419025),(8, 3, -24948278125353),(7, 3, -99693265894389),(6, 3, -67094625816519),(5, 3, -67162263762279),(4, 1, -22404330740533),(3, 2, -44808661481066),(2, 1, -22415603731493),(1, 1, -22415603731493),(0, 1, -22421240226973)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10736

namespace NOTTKernel.R10736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10736

namespace NOTTKernel.R10736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10736

namespace NOTTKernel.R10736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10736

namespace NOTTKernel.R10736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10736

namespace NOTTKernel.R10736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10736

namespace NOTTKernel.R10736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,31,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10736
