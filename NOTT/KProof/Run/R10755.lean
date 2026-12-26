import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,31,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043371520092,[],[[39501995847590000,7,6,7],[31604125008070000,7,7,8],[288938791443400000,6,8],[48190577880000000,1,0],[48190577880000000,1,1],[48190577880000000,1,2],[48190577880000000,1,3],[48190577880000000,1,4],[48190577880000000,1,5],[48190577880000000,1,6],[48190577880000000,1,7],[48190577880000000,1,8]]⟩
def wire : List Int := (([9,7,-27314981045137,22,0,0,0,2932759434524,0,0,1,1,0,2927940376736,0,1,0,4819057788,2,1,0,2927940376736,0,1,0,4819057788,3,2,1,3977354922066,0,2,2,-2098829090660,1,-2098829090660,5,2,1,2923121318948,0,1,1,9638115576,7,3,1,3972535864278] ++ [0,2,5,-3148243635990,3,14457173364,15,4,1,3967716806490,0,1,7,19276231152,31,5,1,4944719855494,0,1,15,-4885015245020,63,6,1,4939900797706,0,1,31,28914346728,127,7,1,3060048368,0,1,63,34557885245366,159,6,1,4944167354583,0,1,31,3315005466,191,7]) ++ ([1,4939348296795,0,2,159,33733404516,63,3867506377,255,8,1,2507547457,0,2,191,39494725994704,127,4420007288,259,3,1,3974847374609,0,1,3,7522642371,263,4,1,3970028316821,0,2,259,19276231152,7,10030189828,271,5,1,3965209259033,0,2,263,24095288940,15,12537737285,287,6] ++ ([1,4942212308037,0,2,271,-5862018294024,31,15045284742,319,7,1,4937393250249,0,2,287,33733404516,63,17552832199,383,8,1,552500911,0,2,319,39494725994704,127,20060379656,415,7,1,4941659807126,0,2,287,3867506377,159,17552832199,447,8,1,4936840749338,0,3,415,38552462304,319,4420007288] ++ [191,20060379656,511,9,1,0,0,3,447,44431566744042,383,4972508199,255,22567927113])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,159,191,255,259,263,271,287,319,383,415,447,511],22,511,-27314981045137,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2932759434524,0,26612307003455,[],[0,1,2,3,5,7,15,31,63,127,159,191,255,259,263,271,287,319,383,415,447,511]⟩] [⟨1,2927940376736,0,26607487945667,[(0, 4819057788)],[1,3,5,7,15,31,63,127,159,191,255,259,263,271,287,319,383,415,447,511]⟩]) (HAppend.hAppend [⟨2,2927940376736,0,27661721548785,[(0, 4819057788)],[2,3,7,15,31,63,127,159,191,255,259,263,271,287,319,383,415,447,511]⟩] (HAppend.hAppend [⟨3,3977354922066,0,29760550639445,[(2, -2098829090660),(1, -2098829090660)],[3,7,15,31,63,127,159,191,255,259,263,271,287,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2923121318948,0,26597849830091,[(1, 9638115576)],[5,7,15,31,63,127,159,191,255,263,271,287,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3972535864278,0,29746093466081,[(5, -3148243635990),(3, 14457173364)],[7,15,31,63,127,159,191,255,263,271,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3967716806490,0,29726817234929,[(7, 19276231152)],[15,31,63,127,159,191,255,271,287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4944719855494,0,34611832479949,[(15, -4885015245020)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,4939900797706,0,34582918133221,[(31, 28914346728)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3060048368,0,25032887855,[(63, 34557885245366)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,4944167354583,0,39551027326333,[(31, 3315005466)],[159,191,255,415,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,4939348296795,0,39517293921817,[(159, 33733404516),(63, 3867506377)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,2507547457,0,22567927113,[(191, 39494725994704),(127, 4420007288)],[255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,3974847374609,0,33714785133487,[(3, 7522642371)],[259,263,271,287,319,383,415,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,3970028316821,0,33695508902335,[(259, 19276231152),(7, 10030189828)],[263,271,287,319,383,415,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,3965209259033,0,33671413613395,[(263, 24095288940),(15, 12537737285)],[271,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4942212308037,0,39533431907419,[(271, -5862018294024),(31, 15045284742)],[287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,4937393250249,0,39499698502903,[(287, 33733404516),(63, 17552832199)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,552500911,0,4972508199,[(319, 39494725994704),(127, 20060379656)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4941659807126,0,44470119206346,[(287, 3867506377),(159, 17552832199)],[415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,4936840749338,0,44431566744042,[(415, 38552462304),(319, 4420007288),(191, 20060379656)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 44431566744042),(383, 4972508199),(255, 22567927113)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,127,159,191,255,259,263,271,287,319,383,415,447]⟩
def initial : Sparse.Cells := [(21, 60, 413160916206575),(20, 34, -1189153344683956),(19, 14, -491410015255721),(18, 17, 61906999130043),(17, 14, -491004692352406),(16, 11, -387680108980206),(15, 8, -236994046123583),(14, 5, -147972129156541),(13, 2, -58802936871276),(12, 9, 29446348479660),(11, 6, -207460613928053),(10, 3, -103825107342259),(9, 3, -74653582375),(8, 3, -103748309318473),(7, 3, -103835052358657),(6, 3, -89180006623597),(5, 3, -89237835317053),(4, 1, -27300523871773),(3, 2, -58817982156018),(2, 1, -27310161987349),(1, 1, -27310161987349),(0, 1, -27314981045137)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10755

namespace NOTTKernel.R10755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10755

namespace NOTTKernel.R10755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10755

namespace NOTTKernel.R10755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10755

namespace NOTTKernel.R10755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10755

namespace NOTTKernel.R10755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10755

namespace NOTTKernel.R10755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,31,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10755
