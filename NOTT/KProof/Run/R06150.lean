import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,191],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070878193326,[],[[50000000000000000,7,6,7],[1550203682814000000000,5,7,8],[3449796317186000000,27,9418],[78753548140000000,1,0],[78753548140000000,1,1],[78753548140000000,1,2],[78753548140000000,1,3],[78753548140000000,1,4],[78753548140000000,1,5],[78753548140000000,1,6],[78753548140000000,1,7],[78753548140000000,1,8]]⟩
def wire : List Int := (([9,6,-31275217034882,26,0,0,0,3520674510512,-20698777903116,0,1,1,0,3512799155698,-20698777903116,1,0,7875354814,2,1,1,3512799155698,0,1,0,7875354814,3,2,1,3504923800884,0,2,2,15750709628,1,15750709628,5,2,1,3504923800884,-20698777903116,1,1,15750709628,7,3,1,3497048446070] ++ ([0,2,5,23626064442,3,23626064442,9,2,1,3504923800884,-20698777903116,1,1,15750709628,11,3,1,3497048446070,0,2,9,23626064442,3,23626064442,13,3,1,3497048446070,-20698777903116,2,9,23626064442,5,23626064442,15,4,1,3489173091256,0,3,13,31501419256,11,31501419256,7,31501419256,23,4] ++ [1,6282126774070,0,1,7,-11140313312000,31,5,1,6274251419256,0,2,23,39376774070,15,-13925391640000,39,4,1,3489173091256,0,1,7,31501419256,47,5,1,3481297736442,0,2,39,39376774070,15,39376774070,55,5,1,6274251419256,0,2,39,-13925391640000,23,39376774070,63,6,1,6266376064442])) ++ ([0,3,55,47252128884,47,-16710469968000,31,47252128884,95,6,1,23626064442,0,1,31,37503752128884,127,7,1,15750709628,0,2,95,55127483698,63,43754377483698,151,5,1,8173844053628,0,1,23,-9458586397790,159,6,1,8165968698814,0,2,151,47252128884,31,-11350303677348,183,6,1,8165968698814] ++ ([0,2,151,47252128884,55,-11350303677348,191,7,1,8158093344000,0,3,183,55127483698,159,55127483698,63,-13242020956906,223,7,1,1915343344000,0,2,159,43754377483698,95,-13242020956906,255,8,1,1907467989186,0,3,223,63002838512,191,50005002838512,127,-15133738236464,447,8,1,6250625354814,0,1,191,15259743913488] ++ [511,9,1,0,0,2,447,56255628193326,255,17167211902674])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511],26,511,-31275217034882,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3520674510512,-20698777903116,25745715186932,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,3512799155698,-20698777903116,25737839832118,[(0, 7875354814)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] [⟨2,3512799155698,0,25737839832118,[(0, 7875354814)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,3504923800884,0,25722089122490,[(2, 15750709628),(1, 15750709628)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3504923800884,-20698777903116,25722089122490,[(1, 15750709628)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3497048446070,0,25698463058048,[(5, 23626064442),(3, 23626064442)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3504923800884,-20698777903116,25722089122490,[(1, 15750709628)],[9,11,13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3497048446070,0,25698463058048,[(9, 23626064442),(3, 23626064442)],[11,15,31,47,63,95,127,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3497048446070,-20698777903116,25698463058048,[(9, 23626064442),(5, 23626064442)],[13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3489173091256,0,25666961638792,[(13, 31501419256),(11, 31501419256),(7, 31501419256)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6282126774070,0,39631730052862,[(7, -11140313312000)],[23,31,55,63,95,127,151,159,183,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6274251419256,0,39592353278792,[(23, 39376774070),(15, -13925391640000)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,3489173091256,0,29116757955978,[(7, 31501419256)],[39,47,55,63,127,183,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3481297736442,0,29077381181908,[(39, 39376774070),(15, 39376774070)],[47,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,6274251419256,0,45835103278792,[(39, -13925391640000),(23, 39376774070)],[55,63,127,183,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,6266376064442,0,45787851149908,[(55, 47252128884),(47, -16710469968000),(31, 47252128884)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,23626064442,0,2088601149908,[(31, 37503752128884)],[95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,15750709628,0,2033473666210,[(95, 55127483698),(63, 43754377483698)],[127,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,8173844053628,0,61031844353768,[(23, -9458586397790)],[151,159,183,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,8165968698814,0,60984592224884,[(151, 47252128884),(31, -11350303677348)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,8165968698814,0,67227342224884,[(151, 47252128884),(55, -11350303677348)],[183,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,8158093344000,0,67172214741186,[(183, 55127483698),(159, 55127483698),(63, -13242020956906)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,1915343344000,0,17230214741186,[(159, 43754377483698),(95, -13242020956906)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1907467989186,0,17167211902674,[(223, 63002838512),(191, 50005002838512),(127, -15133738236464)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨24,6250625354814,0,56255628193326,[(191, 15259743913488)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 56255628193326),(255, 17167211902674)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,447]⟩
def initial : Sparse.Cells := [(25, 166, 1281689958369566),(24, 51, -2121262019928590),(23, 115, -1440314428368980),(22, 25, -376674940939450),(21, 51, -2899508959516478),(20, 9, -485792929236810),(19, 14, -768153723257260),(18, 3, -155480593847364),(17, 39, -125744952417868),(16, 11, -75420271927996),(15, 28, -1276053652354094),(14, 6, -262352269712010),(13, 11, -342727953839392),(12, 3, -93589390460226),(11, 11, -487961545345720),(10, 3, -127104834653994),(9, 8, -249571707893936),(8, 2, -103853485618228),(7, 3, -93683894717994),(6, 1, -51950368873556),(5, 3, -93683894717994),(4, 1, -51950368873556),(3, 2, -62503181940880),(2, 1, -31267341680068),(1, 1, -51966119583184),(0, 1, -51973994937998)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,26,[]⟩,⟨7,7,[]⟩,⟨9,29,[]⟩,⟨11,6,[]⟩]
def batchB006 : List Choice := [⟨13,9,[]⟩,⟨15,5,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R06150

namespace NOTTKernel.R06150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06150

namespace NOTTKernel.R06150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06150

namespace NOTTKernel.R06150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06150

namespace NOTTKernel.R06150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06150

namespace NOTTKernel.R06150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06150

namespace NOTTKernel.R06150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R06150

namespace NOTTKernel.R06150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,191],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06150
