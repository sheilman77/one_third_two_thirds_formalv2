import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,5,79],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10081647048809,[],[[245489137105700000,4,5,6],[2454891371057000000000,5,6,7],[2635325886830000,12,4,6],[122744568552850000000,25,7,20,173],[102058811010000000,1,0],[102058811010000000,1,1],[102058811010000000,1,2],[102058811010000000,1,3],[102058811010000000,1,4],[102058811010000000,1,5],[102058811010000000,1,6],[102058811010000000,1,7]]⟩
def wire : List Int := (([8,1,-17162389116368,26,0,0,0,2536538419863,0,0,1,1,1,2526332538762,0,1,0,10205881101,2,1,1,2526332538762,0,1,0,10205881101,3,2,1,2516126657661,0,2,2,20411762202,1,20411762202,5,2,1,5149734120531,0,1,1,-5246803163538,7,3,1,5139528239430] ++ ([0,2,5,30617643303,3,-7870204745307,11,3,1,2684636868373,0,1,3,-505530632136,15,4,1,5308038450142,0,2,11,-10493606327076,7,-674040842848,21,3,1,2504202352600,0,1,5,7936595303793,23,4,1,2493996471499,0,2,21,40823524404,7,10582127071724,31,5,1,2662506682211,0,2] ++ [23,-842551053560,15,13227658839655,43,4,1,40823524403,0,1,11,10575253375880,47,5,1,2664225106172,0,2,43,-13117007908845,15,13219066719850,63,6,1,18693338241,0,2,47,15873190607586,31,15862880063820,69,3,1,5141246663391,0,1,5,25462371420,71,4,1,5131040782290,0,2,69,40823524404])) ++ ([7,33949828560,79,5,1,5299550993002,0,2,71,-842551053560,15,42437285700,85,4,1,2495714895460,0,2,69,10582127071724,21,33949828560,87,5,1,2485509014359,0,3,85,51029405505,71,13227658839655,23,42437285700,95,6,1,2654019225071,0,3,87,-1011061264272,79,15873190607586,31,50924742840,111,6] ++ ([1,2655737649032,0,2,79,15862880063820,47,50924742840,127,7,1,10205881101,0,3,111,18518722375517,95,18506693407790,63,59412199980,207,6,1,5289345111901,0,1,79,61235286606,223,7,1,2643813343970,0,2,207,18518722375517,95,71441167707,239,7,1,2645531767931,0,2,207,18506693407790,111,71441167707] ++ [255,8,1,0,0,3,239,21164254143448,223,21150506751760,127,81647048808])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,207,223,239,255],26,255,-17162389116368,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2536538419863,0,12997582334576,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2526332538762,0,12987376453475,[(0, 10205881101)],[1,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,207,223,239,255]⟩] [⟨2,2526332538762,0,12987376453475,[(0, 10205881101)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,2516126657661,0,12966964691273,[(2, 20411762202),(1, 20411762202)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5149734120531,0,23138807087245,[(1, -5246803163538)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5139528239430,0,25743515330772,[(5, 30617643303),(3, -7870204745307)],[7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,2684636868373,0,13472495323409,[(3, -505530632136)],[11,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5308038450142,0,29231598152263,[(11, -10493606327076),(7, -674040842848)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2504202352600,0,15202211783452,[(5, 7936595303793)],[21,23,31,63,85,87,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2493996471499,0,15161388259048,[(21, 40823524404),(7, 10582127071724)],[23,31,63,87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2662506682211,0,16003939312608,[(23, -842551053560),(15, 13227658839655)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,40823524403,0,2897241947529,[(11, 10575253375880)],[43,47,63,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,2664225106172,0,16014249856374,[(43, -13117007908845),(15, 13219066719850)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,18693338241,0,141059248788,[(47, 15873190607586),(31, 15862880063820)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,5141246663391,0,28210435669555,[(5, 25462371420)],[69,71,79,85,87,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,5131040782290,0,30804938031981,[(69, 40823524404),(7, 33949828560)],[71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5299550993002,0,34461531064184,[(71, -842551053560),(15, 42437285700)],[79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,2495714895460,0,17628308597831,[(69, 10582127071724),(21, 33949828560)],[85,87,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,2485509014359,0,17577279192326,[(85, 51029405505),(71, 13227658839655),(23, 42437285700)],[87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2654019225071,0,18588340456598,[(87, -1011061264272),(79, 15873190607586),(31, 50924742840)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,2655737649032,0,18600369424325,[(79, 15862880063820),(47, 50924742840)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,10205881101,0,81647048808,[(111, 18518722375517),(95, 18506693407790),(63, 59412199980)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨22,5289345111901,0,39669229127277,[(79, 61235286606)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,2643813343970,0,21150506751760,[(207, 18518722375517),(95, 71441167707)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,2645531767931,0,21164254143448,[(207, 18506693407790),(111, 71441167707)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 21164254143448),(223, 21150506751760),(127, 81647048808)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(25, 122, 976576768890020),(24, 25, -250377130716552),(23, 37, -400032256811148),(22, 9, -227866333001177),(21, 60, 310412230087920),(20, 16, -190214097068797),(19, 28, -340834777885420),(18, 10, -122688074666912),(17, 2, -26219838222113),(16, 9, -228417450580631),(15, 4, -94603172209547),(14, 1, -22373524027385),(13, 16, 26023536416065),(12, 7, -104919040262426),(11, 2, -14124097458642),(10, 9, -122935678148991),(9, 4, -55047507547682),(8, 1, -14462391095012),(7, 5, -130656260585344),(6, 2, -35274604210402),(5, 3, -72372321192246),(4, 1, -22398986398805),(3, 2, -34263542946130),(2, 1, -17152183235267),(1, 1, -17152183235267),(0, 1, -17162389116368)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06988

namespace NOTTKernel.R06988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06988

namespace NOTTKernel.R06988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06988

namespace NOTTKernel.R06988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06988

namespace NOTTKernel.R06988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06988

namespace NOTTKernel.R06988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06988

namespace NOTTKernel.R06988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,5,79],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06988
