import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,47,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005048364879,[],[[355839155689900000,0,7,8],[94475186599700000,2,4,5],[13780578591240000,7,6,7],[128454311998900000,4,7,8],[9447518659970000000,32,8,200,1849,9245,3],[5609294310000000,1,0],[5609294310000000,1,1],[5609294310000000,1,2],[5609294310000000,1,3],[5609294310000000,1,4],[5609294310000000,1,5],[5609294310000000,1,6],[5609294310000000,1,7],[5609294310000000,1,8]]⟩
def wire : List Int := (([9,7,-16473487424857,19,0,0,0,1894552096871,0,0,1,1,0,1893991167440,0,1,0,560929431,2,1,0,1893991167440,0,1,0,560929431,3,2,1,1893430238009,0,2,2,1121858862,1,1121858862,5,2,1,1893430238009,0,1,1,1121858862,7,3,1,1892869308578] ++ [0,2,5,1682788293,3,1682788293,15,4,1,1892308379147,0,1,7,2243717724,23,4,1,2804647153,0,1,7,7560258645700,31,5,1,2243717722,0,2,23,2804647155,15,9450323307125,47,5,1,4217282201731,0,1,15,-11624869112920,63,6,1,2420732279442,0,2,47,10779299533734]) ++ ([31,-14510931370320,127,7,1,699597210002,0,1,63,12047945486080,175,6,1,4216721272300,0,1,47,3365576586,191,7,1,2420171350011,0,2,175,12575849456023,63,3926506017,255,8,1,699036280571,0,2,191,13769080555520,127,4487435448,319,7,1,1721695998871,0,1,63,8451645520896,383,8] ++ [1,560929431,0,2,319,13769080555520,127,9150681801467,447,8,1,1721135069440,0,2,319,4487435448,191,5592290244568,511,9,1,0,0,3,447,15490215624960,383,5048364879,255,6291326525139]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,319,383,447,511],19,511,-16473487424857,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1894552096871,0,11399256945788,[],[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,319,383,447,511]⟩] [⟨1,1893991167440,0,11398696016357,[(0, 560929431)],[1,3,5,7,15,23,31,47,63,127,175,191,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,1893991167440,0,11398696016357,[(0, 560929431)],[2,3,7,15,23,31,47,63,127,175,191,255,319,383,447,511]⟩] [⟨3,1893430238009,0,11397574157495,[(2, 1121858862),(1, 1121858862)],[3,7,15,23,31,47,63,127,175,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1893430238009,0,11397574157495,[(1, 1121858862)],[5,7,15,23,31,47,63,127,175,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1892869308578,0,11395891369202,[(5, 1682788293),(3, 1682788293)],[7,15,23,31,47,63,127,175,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,1892308379147,0,13283151383472,[(7, 2243717724)],[15,31,47,63,127,175,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,2804647153,0,3835632723502,[(7, 7560258645700)],[23,31,63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,2243717722,0,3832828076347,[(23, 2804647155),(15, 9450323307125)],[31,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,4217282201731,0,29123058980401,[(15, -11624869112920)],[47,63,127,175,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2420732279442,0,18343759446667,[(47, 10779299533734),(31, -14510931370320)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,699597210002,0,6295813960587,[(63, 12047945486080)],[127,255,383,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4216721272300,0,32636256536682,[(47, 3365576586)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,2420171350011,0,20060407080659,[(175, 12575849456023),(63, 3926506017)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,699036280571,0,6291326525139,[(191, 13769080555520),(127, 4487435448)],[255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,1721695998871,0,13774128920399,[(63, 8451645520896)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,560929431,0,5048364879,[(319, 13769080555520),(127, 9150681801467)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,1721135069440,0,15490215624960,[(319, 4487435448),(191, 5592290244568)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 15490215624960),(383, 5048364879),(255, 6291326525139)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,175,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(18, 60, 51501833414832),(17, 21, -276852121511775),(16, 18, 17214637300401),(15, 9, -110714961799569),(14, 21, -146363938093695),(13, 12, -233285029566054),(12, 3, -84268145000643),(11, 9, -78348262112913),(10, 9, -186779771487633),(9, 3, -84278241730401),(8, 6, -47773840136514),(7, 3, -26729589607713),(6, 3, -49403634391641),(5, 3, -49410365544813),(4, 1, -16471804636564),(3, 2, -32943609273128),(2, 1, -16472926495426),(1, 1, -16472926495426),(0, 1, -16473487424857)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,23,[]⟩,⟨5,23,[]⟩,⟨7,15,[]⟩,⟨15,5,[]⟩,⟨23,13,[]⟩,⟨31,5,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩]
def batchB008 : List Choice := [⟨127,2,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R10476

namespace NOTTKernel.R10476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10476

namespace NOTTKernel.R10476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10476

namespace NOTTKernel.R10476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10476

namespace NOTTKernel.R10476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10476

namespace NOTTKernel.R10476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10476

namespace NOTTKernel.R10476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R10476

namespace NOTTKernel.R10476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,47,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10476
