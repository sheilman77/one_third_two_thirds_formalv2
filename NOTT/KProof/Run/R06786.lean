import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,3,5,37],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012784702077,[],[[14980407317780000,7,0,1],[23367020583420000,7,3,4],[308262860494000000,4,4,5],[113440732662000000000,5,2,5],[148459393613900000000,25,6,20,157],[18263860110000000,1,0],[18263860110000000,1,1],[18263860110000000,1,2],[18263860110000000,1,3],[18263860110000000,1,4],[18263860110000000,1,5],[18263860110000000,1,6]]⟩
def wire : List Int := (([7,1,-20900271985539,22,0,0,0,3354310598235,0,0,1,1,1,1595546189225,0,1,0,1758764409010,2,1,1,4850524944002,0,1,0,-1496214345767,3,2,1,3896963194033,0,2,2,1907123499938,1,-4602834009616,5,2,1,1591253700330,0,1,1,8584977790,7,3,1,3892670705138] ++ [0,2,5,-6904251014424,3,12877466685,11,3,1,977647453080,0,1,3,8757947222859,15,4,1,973354964185,0,2,11,17169955580,7,11677262963812,19,3,1,2924794898985,0,1,3,2916504885144,23,4,1,2920502410090,0,2,19,17169955580,7,3888673180192,27,4,1,5479158032,0,2]) ++ ([19,11677262963812,11,3888673180192,31,5,1,1186669137,0,3,27,21462444475,23,14596578704765,15,4860841475240,37,3,1,4561081289482,0,1,5,-8909482767456,39,4,1,6862498294290,0,2,37,-9205668019232,7,-11879310356608,47,5,1,3943182553337,0,2,39,14596578704765,15,-14849137945760,55,5,1,5890329999242] ++ ([0,2,39,4860841475240,23,-14849137945760,63,6,1,2971014258289,0,3,55,17515894445718,47,5833009770288,31,-17818965534912,101,4,1,1590067031193,0,1,37,11884057033156,103,5,1,3891484036001,0,2,101,-11507085024040,39,14855071291445,111,6,1,972168295048,0,2,103,17515894445718,47,17826085549734,119,6] ++ [1,2919315740953,0,2,103,5833009770288,55,17826085549734,127,7,1,0,0,3,119,20435210186671,111,6805178065336,63,20797099808023])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,101,103,111,119,127],22,127,-20900271985539,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3354310598235,0,12802147520031,[],[0,1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,101,103,111,119,127]⟩] [⟨1,1595546189225,0,11043383111021,[(0, 1758764409010)],[1,3,5,7,11,15,19,23,27,31,37,39,47,55,63,101,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,4850524944002,0,17553340620575,[(0, -1496214345767)],[2,3,7,11,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend [⟨3,3896963194033,0,15646217120637,[(2, 1907123499938),(1, -4602834009616)],[3,7,11,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1591253700330,0,12611987697739,[(1, 8584977790)],[5,7,15,23,31,37,39,47,55,63,101,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3892670705138,0,19516238712163,[(5, -6904251014424),(3, 12877466685)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,977647453080,0,6888269897778,[(3, 8757947222859)],[11,15,27,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,973354964185,0,7838975748351,[(11, 17169955580),(7, 11677262963812)],[15,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,2924794898985,0,14676859681398,[(3, 2916504885144)],[19,23,27,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2920502410090,0,17574712977876,[(19, 17169955580),(7, 3888673180192)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,5479158032,0,2999596717586,[(19, 11677262963812),(11, 3888673180192)],[27,31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,1186669137,0,2978134273111,[(27, 21462444475),(23, 14596578704765),(15, 4860841475240)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,4561081289482,0,24698044520170,[(5, -8909482767456)],[37,39,47,55,63,101,103,111,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,6862498294290,0,39176143802499,[(37, -9205668019232),(7, -11879310356608)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,3943182553337,0,24631263615070,[(39, 14596578704765),(15, -14849137945760)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,5890329999242,0,38261295736405,[(39, 4860841475240),(23, -14849137945760)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2971014258289,0,20797099808023,[(55, 17515894445718),(47, 5833009770288),(31, -17818965534912)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 37 (default : Site)) [⟨17,1590067031193,0,12813987487014,[(37, 11884057033156)],[101,103,111,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,3891484036001,0,24321072511054,[(101, -11507085024040),(39, 14855071291445)],[103,111,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,972168295048,0,6805178065336,[(103, 17515894445718),(47, 17826085549734)],[111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,2919315740953,0,20435210186671,[(103, 5833009770288),(55, 17826085549734)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,0,0,0,[(119, 20435210186671),(111, 6805178065336),(63, 20797099808023)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,101,103,111,119]⟩
def initial : Sparse.Cells := [(21, 60, 95420382311275),(20, 14, -216655366618002),(19, 14, -84249340296462),(18, 5, -111376275743856),(17, 1, -16158348333039),(16, 32, -650547540159095),(15, 9, -294878909673192),(14, 9, -220887306728802),(13, 4, -143131127552557),(12, 1, -28042405366195),(11, 14, -95455944212387),(10, 4, -33986632331012),(9, 5, -96945458292795),(8, 2, -38400694647225),(7, 5, -61896804266505),(6, 2, -26717809971795),(5, 3, -70245123097306),(4, 1, -19132922598739),(3, 2, -44233704417513),(2, 1, -22396486331306),(1, 1, -19141507576529),(0, 1, -20900271985539)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,36,[]⟩,⟨2,19,[]⟩,⟨3,18,[]⟩,⟨5,9,[]⟩,⟨7,6,[]⟩]
def batchB005 : List Choice := [⟨11,18,[]⟩,⟨15,4,[]⟩,⟨19,6,[]⟩,⟨23,2,[]⟩,⟨27,4,[]⟩,⟨31,1,[]⟩,⟨37,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨101,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R06786

namespace NOTTKernel.R06786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06786

namespace NOTTKernel.R06786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06786

namespace NOTTKernel.R06786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06786

namespace NOTTKernel.R06786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06786

namespace NOTTKernel.R06786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06786

namespace NOTTKernel.R06786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R06786

namespace NOTTKernel.R06786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,3,5,37],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06786
