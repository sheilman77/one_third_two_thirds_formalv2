import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,47,447],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024568389920,[],[[18843625259100000,7,7,8],[31180943130820000000,1,9],[1884362525910000000000,5,8,9],[3115637474090000,28,6,8,5],[24568389920000000,1,0],[24568389920000000,1,1],[24568389920000000,1,2],[24568389920000000,1,3],[24568389920000000,1,4],[24568389920000000,1,5],[24568389920000000,1,6],[24568389920000000,1,7],[24568389920000000,1,8]]⟩
def wire : List Int := (([10,7,-30682806597889,24,0,0,0,3140205864009,0,0,1,1,0,3137749025017,0,1,0,2456838992,2,1,0,3137749025017,0,1,0,2456838992,3,2,1,3135292186025,0,2,2,4913677984,1,4913677984,5,2,1,3135292186025,0,1,1,4913677984,7,3,1,3132835347033] ++ [0,2,5,7370516976,3,7370516976,11,3,1,3132835347033,0,1,3,7370516976,15,4,1,3130378508041,0,2,11,9827355968,7,9827355968,21,3,1,3132835347033,0,1,5,7370516976,23,4,1,3130378508041,0,2,21,9827355968,7,9827355968,31,5,1,3127921669049,0,2]) ++ ([23,12284194960,15,12284194960,47,5,1,5480642500774,0,1,15,-11751319963665,63,6,1,5478185661782,0,2,47,14741033952,31,-14101583956398,95,6,1,9827355967,0,1,31,18708565878492,127,7,1,2360091348700,0,2,95,-16451847949131,63,21826660191574,191,7,1,3123007991066,0,1,63,16486243695012] ++ ([255,8,1,4913677984,0,2,191,24944754504656,127,18841421365728,303,6,1,6709460609962,0,1,47,-7372908655128,319,7,1,6707003770970,0,2,303,17197872944,63,-8601726764316,383,8,1,3588909457888,0,2,319,24944754504656,127,-9830544873504,447,8,1,4351826100254,0,2,319,18841421365728,191,-9830544873504] ++ [511,9,1,1233731787172,0,3,447,28062848817738,383,21196599036444,255,-11059362982692,959,9,1,3118094313082,0,1,447,11103586084548,1023,10,1,0,0,2,959,31180943130820,511,12337317871720])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,959,1023],24,1023,-30682806597889,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3140205864009,0,22412946768997,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,959,1023]⟩] [⟨1,3137749025017,0,22410489930005,[(0, 2456838992)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,959,1023]⟩]) (HAppend.hAppend [⟨2,3137749025017,0,22410489930005,[(0, 2456838992)],[2,3,7,11,15,23,31,47,63,95,127,191,255,303,319,383,447,511,959,1023]⟩] (HAppend.hAppend [⟨3,3135292186025,0,22405576252021,[(2, 4913677984),(1, 4913677984)],[3,7,11,15,23,31,47,63,95,127,191,255,303,319,383,447,511,959,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3135292186025,0,22405576252021,[(1, 4913677984)],[5,7,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3132835347033,0,22398205735045,[(5, 7370516976),(3, 7370516976)],[7,15,23,31,47,63,95,127,191,255,303,319,383,447,511,959,1023]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,3132835347033,0,22398205735045,[(3, 7370516976)],[11,15,31,47,63,95,127,191,255,303,319,383,447,511,959,1023]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3130378508041,0,22388378379077,[(11, 9827355968),(7, 9827355968)],[15,31,47,63,95,127,191,255,303,319,383,447,511,959,1023]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,3132835347033,0,22398205735045,[(5, 7370516976)],[21,23,31,63,95,127,191,255,319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3130378508041,0,22388378379077,[(21, 9827355968),(7, 9827355968)],[23,31,63,95,127,191,255,319,383,447,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3127921669049,0,22376094184117,[(23, 12284194960),(15, 12284194960)],[31,63,95,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,5480642500774,0,41960777480282,[(15, -11751319963665)],[47,63,127,191,255,303,319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5478185661782,0,41946036446330,[(47, 14741033952),(31, -14101583956398)],[63,127,191,255,319,383,447,511,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,9827355967,0,3667528305625,[(31, 18708565878492)],[95,127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,2360091348700,0,20119376254756,[(95, -16451847949131),(63, 21826660191574)],[127,255,383,511,1023]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3123007991066,0,26222709393684,[(63, 16486243695012)],[191,255,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,4913677984,0,1277954889028,[(191, 24944754504656),(127, 18841421365728)],[255,511,1023]⟩])) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,6709460609962,0,58495869285764,[(47, -7372908655128)],[303,319,383,447,511,959,1023]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,6707003770970,0,58478671412820,[(303, 17197872944),(63, -8601726764316)],[319,383,447,511,959,1023]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,3588909457888,0,33533916908164,[(319, 24944754504656),(127, -9830544873504)],[383,511,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,4351826100254,0,40400166689458,[(319, 18841421365728),(191, -9830544873504)],[447,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨21,1233731787172,0,12337317871720,[(447, 28062848817738),(383, 21196599036444),(255, -11059362982692)],[511,1023]⟩] (List.replicate 447 (default : Site)))) (HAppend.hAppend [⟨22,3118094313082,0,31180943130820,[(447, 11103586084548)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(959, 31180943130820),(511, 12337317871720)],[1023]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,959]⟩
def initial : Sparse.Cells := [(23, 145, 422645112646320),(22, 33, -781069244055632),(21, 112, -1207036368247748),(20, 33, -1147487584845716),(19, 42, -1300736452868584),(18, 19, -983952446882587),(17, 5, -248912334133810),(16, 37, -165947070689846),(15, 14, -383894515682905),(14, 23, -564631809483869),(13, 9, -107436493210653),(12, 14, -614701927413073),(11, 5, -212047790858170),(10, 9, -275813586117081),(9, 4, -122632952831876),(8, 1, -30668065563937),(7, 5, -153291191039845),(6, 2, -61336131127874),(5, 3, -92004196691811),(4, 1, -30675436080913),(3, 2, -61350872161826),(2, 1, -30680349758897),(1, 1, -30680349758897),(0, 1, -30682806597889)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,39,[]⟩,⟨5,39,[]⟩]
def batchB002 : List Choice := [⟨7,26,[]⟩,⟨11,21,[]⟩,⟨15,16,[]⟩,⟨21,20,[]⟩]
def batchB006 : List Choice := [⟨23,15,[]⟩,⟨31,11,[]⟩,⟨47,0,[]⟩,⟨63,4,[]⟩,⟨95,8,[]⟩,⟨127,2,[]⟩,⟨191,2,[]⟩,⟨255,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩,⟨511,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R09568

namespace NOTTKernel.R09568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09568

namespace NOTTKernel.R09568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09568

namespace NOTTKernel.R09568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09568

namespace NOTTKernel.R09568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09568

namespace NOTTKernel.R09568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09568

namespace NOTTKernel.R09568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09568

namespace NOTTKernel.R09568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R09568

namespace NOTTKernel.R09568
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,47,447],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09568
