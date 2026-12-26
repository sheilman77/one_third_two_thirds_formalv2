import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,43,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018891068751,[],[[376188905209800000,4,4,5],[137636037056700000,4,6,7],[48617505773350000000,32,8,100,997,9970,5],[20990076390000000,1,0],[20990076390000000,1,1],[20990076390000000,1,2],[20990076390000000,1,3],[20990076390000000,1,4],[20990076390000000,1,5],[20990076390000000,1,6],[20990076390000000,1,7],[20990076390000000,1,8]]⟩
def wire : List Int := (([9,7,-46593535262831,27,0,0,0,4880641646082,0,0,1,1,0,4878542638443,0,1,0,2099007639,2,1,0,4878542638443,0,1,0,2099007639,3,2,1,4876443630804,0,2,2,4198015278,1,4198015278,5,2,1,5150309153797,0,1,1,-543533030708,7,3,1,5148210146158] ++ ([0,2,5,6297022917,3,-815299546062,11,3,1,5148210146158,0,1,3,-815299546062,15,4,1,5520175696490,0,2,11,-1487862201328,7,-1487862201328,21,3,1,1112455571068,0,1,5,12113560748187,23,4,1,1110356563429,0,2,21,8396030556,7,16151414330916,31,5,1,1482322113761,0,2] ++ [23,-1859827751660,15,20189267913645,43,4,1,8734333702603,0,1,11,-14344494225780,47,5,1,9106299252935,0,2,43,-1859827751660,15,-17930617782225,63,6,1,5068445670206,0,2,47,24227121496374,31,-21516741338670,79,5,1,4041517283307,0,1,15,7393292065915,95,6,1,3663700578,0,2,79,24227121496374])) ++ ([31,8871950479098,111,6,1,7627640839752,0,2,79,-21516741338670,47,8871950479098,127,7,1,3589787257023,0,3,111,28264975079103,95,-25102864895115,63,10350608892281,171,5,1,10008396030554,0,1,43,-6370311639755,175,6,1,10380361580886,0,2,171,-2231793301992,47,-7644373967706,191,7,1,6342507998157,0,2] ++ ([175,28264975079103,63,-8918436295657,239,7,1,8901703167703,0,2,175,10350608892281,111,-8918436295657,255,8,1,4863849584974,0,3,239,32302828661832,191,11829267305464,127,-10192498623608,431,7,1,5516511995912,0,1,175,34046947094818,447,8,1,1478658413183,0,2,431,32302828661832,191,38910796679792,495,8,1,4037853582729] ++ [0,2,431,11829267305464,239,38910796679792,511,9,1,0,0,3,495,36340682244561,447,13307925718647,255,43774646264766])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,431,447,495,511],27,511,-46593535262831,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4880641646082,0,27071928229155,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend [⟨1,4878542638443,0,27069829221516,[(0, 2099007639)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,431,447,495,511]⟩] [⟨2,4878542638443,0,30831718273613,[(0, 2099007639)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,171,175,191,239,255,431,447,495,511]⟩])) (HAppend.hAppend [⟨3,4876443630804,0,30827520258335,[(2, 4198015278),(1, 4198015278)],[3,7,11,15,23,31,43,47,63,79,95,111,127,171,175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5150309153797,0,27613362252224,[(1, -543533030708)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5148210146158,0,31642819804397,[(5, 6297022917),(3, -815299546062)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,5148210146158,0,36052638937458,[(3, -815299546062)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5520175696490,0,37540501138786,[(11, -1487862201328),(7, -1487862201328)],[15,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1112455571068,0,15499801504037,[(5, 12113560748187)],[21,23,31,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1110356563429,0,15491405473481,[(21, 8396030556),(7, 16151414330916)],[23,31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1482322113761,0,17351233225141,[(23, -1859827751660),(15, 20189267913645)],[31,63,95,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,8734333702603,0,65667579847496,[(11, -14344494225780)],[43,47,63,111,127,171,175,191,239,255,431,447,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,9106299252935,0,67527407599156,[(43, -1859827751660),(15, -17930617782225)],[47,63,111,127,175,191,239,255,431,447,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,5068445670206,0,43300286102782,[(47, 24227121496374),(31, -21516741338670)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4041517283307,0,32706404242417,[(15, 7393292065915)],[79,95,111,127,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,3663700578,0,8479282746043,[(79, 24227121496374),(31, 8871950479098)],[95,127,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,7627640839752,0,61847122720261,[(79, -21516741338670),(47, 8871950479098)],[111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3589787257023,0,33582147641158,[(111, 28264975079103),(95, -25102864895115),(63, 10350608892281)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨18,10008396030554,0,77425908173305,[(43, -6370311639755)],[171,175,191,239,255,431,447,495,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,10380361580886,0,79657701475297,[(171, -2231793301992),(47, -7644373967706)],[175,191,239,255,431,447,495,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6342507998157,0,52218722398439,[(175, 28264975079103),(63, -8918436295657)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,8901703167703,0,75251478924353,[(175, 10350608892281),(111, -8918436295657)],[239,255,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,4863849584974,0,43774646264766,[(239, 32302828661832),(191, 11829267305464),(127, -10192498623608)],[255,511]⟩] (List.replicate 175 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,5516511995912,0,45610754380479,[(175, 34046947094818)],[431,447,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,1478658413183,0,13307925718647,[(431, 32302828661832),(191, 38910796679792)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,4037853582729,0,36340682244561,[(431, 11829267305464),(239, 38910796679792)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(495, 36340682244561),(447, 13307925718647),(255, 43774646264766)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,431,447,495]⟩
def initial : Sparse.Cells := [(26, 152, 438859611328910),(25, 30, -808097434979149),(24, 34, -393169362904981),(23, 9, -348831310679070),(22, 88, -3754732403857196),(21, 21, -1382856260324887),(20, 25, -1307833427177199),(19, 9, -655253834532432),(18, 2, -136234687303022),(17, 42, -1610048858698646),(16, 12, -713736670275100),(15, 14, -285392135491486),(14, 5, -207211674083952),(13, 16, -764269387626182),(12, 7, -461044942851484),(11, 2, -123494064023512),(10, 9, -279163623201286),(9, 4, -128492517349344),(8, 1, -35021408537713),(7, 5, -244178134413527),(6, 2, -94805075571952),(5, 3, -141933747834935),(4, 1, -47134969285900),(3, 2, -93174476479828),(2, 1, -46591436255192),(1, 1, -46591436255192),(0, 1, -46593535262831)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,51,[]⟩]
def batchB001 : List Choice := [⟨5,71,[]⟩]
def batchB002 : List Choice := [⟨7,35,[]⟩,⟨11,16,[]⟩,⟨15,14,[]⟩]
def batchB005 : List Choice := [⟨21,37,[]⟩,⟨23,19,[]⟩,⟨31,8,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R08726

namespace NOTTKernel.R08726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08726

namespace NOTTKernel.R08726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08726

namespace NOTTKernel.R08726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08726

namespace NOTTKernel.R08726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08726

namespace NOTTKernel.R08726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08726

namespace NOTTKernel.R08726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08726

namespace NOTTKernel.R08726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08726

namespace NOTTKernel.R08726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R08726

namespace NOTTKernel.R08726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,43,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08726
