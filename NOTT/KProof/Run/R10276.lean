import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031358703097,[],[[44988971486990000,7,5,6],[224094699392000000000,5,6,8],[50110285130150000,32,7,20000,171607,9245,3],[21374012246535000000,32,8,200,1849,9245,3],[34843003440000000,1,0],[34843003440000000,1,1],[34843003440000000,1,2],[34843003440000000,1,3],[34843003440000000,1,4],[34843003440000000,1,5],[34843003440000000,1,6],[34843003440000000,1,7],[34843003440000000,1,8]]⟩
def wire : List Int := (([9,7,-46820458120806,24,0,0,0,5308366855005,0,0,1,1,0,5304882554661,0,1,0,3484300344,2,1,0,5304882554661,0,1,0,3484300344,3,2,1,5301398254317,0,2,2,6968600688,1,6968600688,5,2,1,5301398254317,0,1,1,6968600688,7,3,1,5297913953973] ++ [0,2,5,10452901032,3,10452901032,15,4,1,6636725239331,0,1,7,-5355245141432,23,4,1,5294429653629,0,1,7,13937201376,31,5,1,6633240938987,0,2,23,-6694056426790,15,17421501720,47,5,1,1016142903979,0,1,15,28102911676760,63,6,1,1012658603635,0,2,47,20905802064]) ++ ([31,33723494012112,79,5,1,10683948688902,0,1,15,-20236117247855,95,6,1,10680464388558,0,2,79,20905802064,31,-24283340697426,111,6,1,5063366353550,0,2,79,33723494012112,47,-24283340697426,127,7,1,5059882053206,0,3,111,24390102408,95,39344076347464,63,-28330564146997,151,5,1,4288739650682,0,1] ++ ([23,5028450014735,159,6,1,5627550936040,0,2,151,-8032867712148,31,6034140017682,191,7,1,6968600688,0,2,159,39344076347464,63,7039830020629,223,7,1,9674774385611,0,2,159,-28330564146997,95,7039830020629,255,8,1,4054192050259,0,3,223,44964658682816,191,-32377787596568,127,8045520023576,351,7,1,6626272338299] ++ [0,1,95,28379344351813,383,8,1,1005690002947,0,2,351,44964658682816,127,32433536402072,479,8,1,5620582335352,0,2,351,8045520023576,223,32433536402072,511,9,1,0,0,3,479,50585241018168,383,9051210026523,255,36487728452331])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,351,383,479,511],24,511,-46820458120806,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5308366855005,0,33939249015848,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩] [⟨1,5304882554661,0,33935764715504,[(0, 3484300344)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,5304882554661,0,33935764715504,[(0, 3484300344)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend [⟨3,5301398254317,0,33928796114816,[(2, 6968600688),(1, 6968600688)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5301398254317,0,33928796114816,[(1, 6968600688)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5297913953973,0,33918343213784,[(5, 10452901032),(3, 10452901032)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,6636725239331,0,39273588355216,[(7, -5355245141432)],[15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5294429653629,0,38179208461714,[(7, 13937201376)],[23,31,63,95,127,151,159,191,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,6633240938987,0,44873264888504,[(23, -6694056426790),(15, 17421501720)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,1016142903979,0,11170676678456,[(15, 28102911676760)],[47,63,111,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,1012658603635,0,11149770876392,[(47, 20905802064),(31, 33723494012112)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,10683948688902,0,75232630543115,[(15, -20236117247855)],[79,95,111,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,10680464388558,0,80828822776059,[(79, 20905802064),(31, -24283340697426)],[95,127,223,255,351,383,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,5063366353550,0,41509136531003,[(79, 33723494012112),(47, -24283340697426)],[111,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,5059882053206,0,41484746428595,[(111, 24390102408),(95, 39344076347464),(63, -28330564146997)],[127,255,383,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,4288739650682,0,35421149491079,[(23, 5028450014735)],[151,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5627550936040,0,43454017203227,[(151, -8032867712148),(31, 6034140017682)],[159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,6968600688,0,4109940855763,[(159, 39344076347464),(63, 7039830020629)],[191,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,9674774385611,0,81452387135147,[(159, -28330564146997),(95, 7039830020629)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,4054192050259,0,36487728452331,[(223, 44964658682816),(191, -32377787596568),(127, 8045520023576)],[255,511]⟩] (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨20,6626272338299,0,54015868709339,[(95, 28379344351813)],[351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,1005690002947,0,9051210026523,[(351, 44964658682816),(127, 32433536402072)],[383,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨22,5620582335352,0,50585241018168,[(351, 8045520023576),(223, 32433536402072)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(479, 50585241018168),(383, 9051210026523),(255, 36487728452331)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(23, 120, 406455763878567),(22, 27, -1069328000188152),(21, 33, -269164635350001),(20, 9, -424247114243964),(19, 60, -2108806746088935),(18, 18, -1301294221393668),(17, 18, -199164361912446),(16, 9, -430016400846075),(15, 3, -125271495307893),(14, 24, -1028004322901109),(13, 6, -261007941530271),(12, 9, -679661213410281),(11, 3, -217172744124087),(10, 9, -186603118379208),(9, 3, -72155657350242),(8, 6, -316851142507830),(7, 3, -140356845352098),(6, 3, -156464392380522),(5, 3, -140398656956226),(4, 1, -46810005219774),(3, 2, -93620010439548),(2, 1, -46816973820462),(1, 1, -46816973820462),(0, 1, -46820458120806)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,27,[]⟩,⟨5,27,[]⟩,⟨7,19,[]⟩,⟨15,16,[]⟩]
def batchB004 : List Choice := [⟨23,8,[]⟩,⟨31,6,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10276

namespace NOTTKernel.R10276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10276

namespace NOTTKernel.R10276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10276

namespace NOTTKernel.R10276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10276

namespace NOTTKernel.R10276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10276

namespace NOTTKernel.R10276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10276

namespace NOTTKernel.R10276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10276

namespace NOTTKernel.R10276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10276
