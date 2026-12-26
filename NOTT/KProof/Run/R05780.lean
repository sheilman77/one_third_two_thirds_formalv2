import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,31,223],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004547883716,[],[[603341074258500000,0,5,6],[70671936003200000,4,6,7],[1302582541124000,12,4,7],[1957287356258000000,27,9418],[5053204130000000,1,0],[5053204130000000,1,1],[5053204130000000,1,2],[5053204130000000,1,3],[5053204130000000,1,4],[5053204130000000,1,5],[5053204130000000,1,6],[5053204130000000,1,7],[5053204130000000,1,8]]⟩
def wire : List Int := (([9,6,-17263448472370,26,0,0,0,1961835239973,-11743724137548,0,1,1,0,1961329919560,-11743724137548,1,0,505320413,2,1,1,1961329919560,0,1,0,505320413,3,2,1,1960824599147,0,2,2,1010640826,1,1010640826,5,2,1,1960824599147,-11743724137548,1,1,1010640826,7,3,1,1960319278734] ++ ([0,2,5,1515961239,3,1515961239,9,2,1,1960824599147,-11743724137548,1,1,1010640826,11,3,1,1960319278734,0,2,9,1515961239,3,1515961239,13,3,1,1960319278734,-11743724137548,2,9,1515961239,5,1515961239,15,4,1,2011263127732,0,3,13,-203775395992,11,-203775395992,7,-203775395992,23,4] ++ [1,657231417197,0,1,7,5212351446148,31,5,1,759624435606,0,2,23,-511965092045,15,6258193460630,39,4,1,1959813958321,0,1,7,2021281652,47,5,1,2010757807319,0,2,39,-254719244990,15,2526602065,55,5,1,656726096784,0,2,39,6515439307685,23,2526602065,63,6,1,759119115193])) ++ ([0,3,55,-614358110454,47,7509832152756,31,3031922478,79,5,1,1252589277877,0,1,15,9826779991860,95,6,1,950585751,0,2,79,7509832152756,31,10585453841715,111,6,1,1252083957464,0,2,79,3031922478,47,4552043099130,127,7,1,445265338,0,3,111,8761470844882,95,3537242891,63,5310716948985] ++ ([159,6,1,2716971846939,0,1,31,-11744084467998,191,7,1,2716466526526,0,2,159,3537242891,63,-13701431879331,223,7,1,1958297997084,0,2,159,11344127691570,95,-13701431879331,255,8,1,1957792676671,0,3,223,4042563304,191,6069390798840,127,-15658779290664,479,8,1,505320413,0,1,223,15662341413368] ++ [511,9,1,0,0,2,479,4547883717,255,17620134090039])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,479,511],26,511,-17263448472370,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1961835239973,-11743724137548,11875623608597,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,1961329919560,-11743724137548,11875118288184,[(0, 505320413)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,479,511]⟩] [⟨2,1961329919560,0,11875118288184,[(0, 505320413)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,1960824599147,0,11874107647358,[(2, 1010640826),(1, 1010640826)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1960824599147,-11743724137548,11874107647358,[(1, 1010640826)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1960319278734,0,11872591686119,[(5, 1515961239),(3, 1515961239)],[7,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1960824599147,-11743724137548,13331037696715,[(1, 1010640826)],[9,11,13,15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1960319278734,0,13329521735476,[(9, 1515961239),(3, 1515961239)],[11,15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1960319278734,-11743724137548,13329521735476,[(9, 1515961239),(5, 1515961239)],[13,15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2011263127732,0,13533297131468,[(13, -203775395992),(11, -203775395992),(7, -203775395992)],[15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,657231417197,0,6660240239971,[(7, 5212351446148)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,759624435606,0,7275103670838,[(23, -511965092045),(15, 6258193460630)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,1959813958321,0,13173152945591,[(7, 2021281652)],[39,47,55,63,111,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2010757807319,0,14781903901116,[(39, -254719244990),(15, 2526602065)],[47,63,111,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,656726096784,0,6657713637906,[(39, 6515439307685),(23, 2526602065)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,759119115193,0,7272071748360,[(55, -614358110454),(47, 7509832152756),(31, 3031922478)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1252589277877,0,9474724195022,[(15, 9826779991860)],[79,95,111,127,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,950585751,0,1964892042266,[(79, 7509832152756),(31, 10585453841715)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,1252083957464,0,10722825644257,[(79, 3031922478),(47, 4552043099130)],[111,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,445265338,0,1961354799375,[(111, 8761470844882),(95, 3537242891),(63, 5310716948985)],[127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,2716971846939,0,23693062131770,[(31, -11744084467998)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,2716466526526,0,23689524888879,[(159, 3537242891),(63, -13701431879331)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,1958297997084,0,15666889297085,[(159, 11344127691570),(95, -13701431879331)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1957792676671,0,17620134090039,[(223, 4042563304),(191, 6069390798840),(127, -15658779290664)],[255,511]⟩] (List.replicate 223 (default : Site)))) (HAppend.hAppend [⟨24,505320413,0,4547883717,[(223, 15662341413368)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 4547883717),(255, 17620134090039)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(25, 165, 86181135898302),(24, 30, 65906709062966),(23, 135, -2358580111831439),(22, 30, -403963533338074),(21, 39, -949085062548337),(20, 11, -256513007617377),(19, 66, -208879600815084),(18, 19, -203235232452180),(17, 19, -11908724620678),(16, 8, -61099295632192),(15, 28, -308970871981493),(14, 6, -68365483386702),(13, 11, -192232666290242),(12, 3, -51775185804720),(11, 11, -127328078469399),(10, 3, -36144195311232),(9, 8, -139713535567072),(8, 2, -58008281374880),(7, 3, -51781249649676),(6, 1, -29005656648679),(5, 3, -51781249649676),(4, 1, -29005656648679),(3, 2, -34523865022262),(2, 1, -17262943151957),(1, 1, -29006667289505),(0, 1, -29007172609918)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,60,[]⟩]
def batchB001 : List Choice := [⟨3,48,[]⟩]
def batchB002 : List Choice := [⟨5,172,[]⟩]
def batchB003 : List Choice := [⟨7,36,[]⟩]
def batchB004 : List Choice := [⟨9,85,[]⟩,⟨11,7,[]⟩]
def batchB006 : List Choice := [⟨13,26,[]⟩,⟨15,10,[]⟩,⟨23,26,[]⟩,⟨31,10,[]⟩,⟨39,11,[]⟩,⟨47,6,[]⟩]
def batchB012 : List Choice := [⟨55,8,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,2,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB006 batchB012)))⟩
end NOTTKernel.R05780

namespace NOTTKernel.R05780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05780

namespace NOTTKernel.R05780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05780

namespace NOTTKernel.R05780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05780

namespace NOTTKernel.R05780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05780

namespace NOTTKernel.R05780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05780

namespace NOTTKernel.R05780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 20, 466717440146371759367796825862401393848006851617162707464155859026983009436572371227472037422155706146145346439595284736758759222158628318775100093338531012421691300475670684853569183208375446333968002794051533335044927701036583632504591237941595687157775014072301425167032524945530602207788788035089733350635610269943778521159330080115019212720899328707679872435973768760952997007078810803222260581829769311134841808508131704340320206291989821212991639731184615746780919499679709829969900356040322557739246239709908060527888126110916319851378818907347135479084471105053998056082783876467511058531570481938818000966482686971689523749806791181872896773626236658211816777545915689367816629538463837964435048150899816568134840345)] 14 1416701914246253166311395808402523359616710661)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(72057594037927936, 18, 657881146894063083793914081384186918122727369273816605008041938677422117422627756619514097391765065022247356360374525176968204997617215361045810230439100546244736801200967037726360139499983295535831321025392424130009212839923980090025224986805743263517038226378588271301839244274834686517264805117488608519740289255691122057504481315956119726546906238860682315097333302727802897834490277373940606630198391450900497195203840612461569387898920174765232224304391981542814179325284100920455593427368808490702523560688508553855021802012752556754149803994726246048582038139662723121770670395117292607206083557648033262170163902969544888797387679323233553360024881184793)] 1 127),(Sparse.frame 127 [(36028797018963968, 20, 466717440146371759367796825862401393848006851617162707464155859026983009436572371227472037422155706146145346439595284736758759222158628318775100093338531012421691300475670684853569183208375446333968002794051533335044927701036583632504591237941595687157775014072301425167032524945530602207788788035089733350635610269943778521159330080115019212720899328707679872435973768760952997007078810803222260581829769311134841808508131704340320206291989821212991639731184615746780919499679709829969900356040322557739246239709908060527888126110916319851378818907347135479084471105053998056082783876467511058531570481938818000966482686971689523749806791181872896773626236658211816777545915689367816629538463837964435048150899816568134840345)] 12 337768057405055324151848747349387016205)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 172 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 76 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05780

namespace NOTTKernel.R05780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R05780

namespace NOTTKernel.R05780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05780

namespace NOTTKernel.R05780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05780

namespace NOTTKernel.R05780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05780

namespace NOTTKernel.R05780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05780

namespace NOTTKernel.R05780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB006 passB012)))
end NOTTKernel.R05780

namespace NOTTKernel.R05780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,31,223],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05780
