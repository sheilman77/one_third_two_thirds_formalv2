import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,11,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031814887592,[],[[30810535051440000,7,4,5],[345947324742800000,4,5,6],[127135641843000000000,5,3,6],[33363144665340000000,1,7],[39768609490000000,1,0],[39768609490000000,1,1],[39768609490000000,1,2],[39768609490000000,1,3],[39768609490000000,1,4],[39768609490000000,1,5],[39768609490000000,1,6]]⟩
def wire : List Int := (([8,2,-29005273118434,28,0,0,0,3364152493174,0,0,1,1,0,3487311274068,0,1,0,-123158780894,2,1,1,3360175632225,0,1,0,3976860949,3,2,1,4500979914236,0,2,2,-2281608564022,1,-2027337280336,5,2,1,3483334413119,0,1,1,7953721898,7,3,1,4497003053287] ++ ([0,2,5,-3041005920504,3,11930582847,9,2,1,3229063129433,0,1,1,516496289270,11,3,1,4494581422014,0,2,9,-3796554877743,3,19195476666,13,3,1,3225086268484,0,2,9,11930582847,5,774744433905,15,4,1,4490604561065,0,3,13,-5062073170324,11,15907443796,7,25593968888,23,4] ++ [1,646176838491,0,1,7,15403304859184,31,5,1,639778346269,0,2,23,31992461110,15,19254131073980,35,3,1,3866733658591,0,1,3,1902738766935,39,4,1,3862756797642,0,2,35,15907443796,7,2536985022580,43,4,1,3860335166369,0,2,35,25593968888,11,2536985022580,47,5,1,3856358305420])) ++ ([0,3,43,19884304745,39,31992461110,15,3171231278225,55,5,1,11930582846,0,2,39,19254131073980,23,3171231278225,63,6,1,5532090624,0,3,55,38390953332,47,23104957288776,31,3805477533870,75,4,1,7825363797924,0,1,11,-13323129503640,79,5,1,7821386936975,0,2,75,19884304745,15,-16653911879550] ++ ([95,6,1,3970560722179,0,2,79,23104957288776,31,-19984694255460,107,5,1,7191117542279,0,2,75,3171231278225,43,-16653911879550,111,6,1,7187140681330,0,3,107,23861165694,79,3805477533870,47,-19984694255460,127,7,1,3336314466534,0,3,111,26955783503572,95,4439723789515,63,-23315476631370,207,6,1,4485072470441] ++ [0,1,79,20017886799204,223,7,1,634246255645,0,2,207,26955783503572,95,23354201265738,239,7,1,3850826214796,0,2,207,4439723789515,111,23354201265738,255,8,1,0,0,3,239,30806609718368,223,5073970045160,127,26690515732272])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,207,223,239,255],28,255,-29005273118434,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3364152493174,0,18831755212143,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3487311274068,0,18954913993037,[(0, -123158780894)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,207,223,239,255]⟩] [⟨2,3360175632225,0,19718288210468,[(0, 3976860949)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,4500979914236,0,21999896774490,[(2, -2281608564022),(1, -2027337280336)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3483334413119,0,18946960271139,[(1, 7953721898)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4497003053287,0,21987966191643,[(5, -3041005920504),(3, 11930582847)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3229063129433,0,21384505121275,[(1, 516496289270)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4494581422014,0,26450555152548,[(9, -3796554877743),(3, 19195476666)],[11,15,31,43,47,63,75,79,95,107,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3225086268484,0,21372574538428,[(9, 11930582847),(5, 774744433905)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4490604561065,0,26434647708752,[(13, -5062073170324),(11, 15907443796),(7, 25593968888)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,646176838491,0,6584661332459,[(7, 15403304859184)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,639778346269,0,7180516634772,[(23, 31992461110),(15, 19254131073980)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3866733658591,0,22683468572010,[(3, 1902738766935)],[35,39,43,47,55,63,107,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,3862756797642,0,22667561128214,[(35, 15907443796),(7, 2536985022580)],[39,47,55,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3860335166369,0,26499880694423,[(35, 25593968888),(11, 2536985022580)],[43,47,63,107,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,3856358305420,0,26479996389678,[(43, 19884304745),(39, 31992461110),(15, 3171231278225)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,11930582846,0,3413430054234,[(39, 19254131073980),(23, 3171231278225)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,5532090624,0,3375039100902,[(55, 38390953332),(47, 23104957288776),(31, 3805477533870)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨18,7825363797924,0,51553012904419,[(11, -13323129503640)],[75,79,95,107,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,7821386936975,0,51533128599674,[(75, 19884304745),(15, -16653911879550)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,3970560722179,0,28428171310898,[(79, 23104957288776),(31, -19984694255460)],[95,127,223,255]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,7191117542279,0,53670160401538,[(75, 3171231278225),(43, -16653911879550)],[107,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,7187140681330,0,53646299235844,[(107, 23861165694),(79, 3805477533870),(47, -19984694255460)],[111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,3336314466534,0,26690515732272,[(111, 26955783503572),(95, 4439723789515),(63, -23315476631370)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4485072470441,0,32029753548732,[(79, 20017886799204)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,634246255645,0,5073970045160,[(207, 26955783503572),(95, 23354201265738)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,3850826214796,0,30806609718368,[(207, 4439723789515),(111, 23354201265738)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 30806609718368),(223, 5073970045160),(127, 26690515732272)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(27, 177, 535505994788690),(26, 48, -1109456324451332),(25, 33, -134302624202040),(24, 11, -304083500719864),(23, 96, -2429182844827994),(22, 37, -1718315232248439),(21, 8, -354313854607060),(20, 22, -640525169867704),(19, 11, -524280255511108),(18, 3, -134778162046560),(17, 37, -302707720352655),(16, 8, -88148756596664),(15, 18, -522047767730113),(14, 5, -145779826997425),(13, 5, -145566723445380),(12, 2, -58633196467301),(11, 11, -150567807723072),(10, 3, -48366382355859),(9, 8, -256330451342383),(8, 2, -56945738770736),(7, 3, -94808773535640),(6, 1, -28611935610058),(5, 3, -94576296933411),(4, 1, -29120478177430),(3, 2, -62438674001171),(2, 1, -29001296257485),(1, 1, -29128431899328),(0, 1, -29005273118434)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,39,[]⟩,⟨3,34,[]⟩]
def batchB002 : List Choice := [⟨5,39,[]⟩,⟨7,30,[]⟩,⟨9,10,[]⟩,⟨11,8,[]⟩]
def batchB006 : List Choice := [⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨35,8,[]⟩,⟨39,6,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R04298

namespace NOTTKernel.R04298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04298

namespace NOTTKernel.R04298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04298

namespace NOTTKernel.R04298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04298

namespace NOTTKernel.R04298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04298

namespace NOTTKernel.R04298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04298

namespace NOTTKernel.R04298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04298

namespace NOTTKernel.R04298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R04298

namespace NOTTKernel.R04298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,11,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04298
