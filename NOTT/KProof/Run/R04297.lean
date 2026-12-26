import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,11,75],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050007442144,[],[[29029204718270000,7,4,5],[288842919723000000,4,5,6],[766260339855000000000,5,3,6],[21284197876420000000,1,7],[1320221133714000000000,5,6,7],[62509302680000000,1,0],[62509302680000000,1,1],[62509302680000000,1,2],[62509302680000000,1,3],[62509302680000000,1,4],[62509302680000000,1,5],[62509302680000000,1,6]]⟩
def wire : List Int := (([8,2,-18066126056043,30,0,0,0,2172176299516,0,0,1,1,0,2932185709103,0,1,0,-760009409587,2,1,1,2165925369248,0,1,0,6250930268,3,2,1,3857733307666,0,2,2,-3383615876836,1,-1851095197126,5,2,1,2925934778835,0,1,1,12501860536,7,3,1,3851482377398] ++ ([0,2,5,-2776642795689,3,18752790804,9,2,1,1393414099125,0,1,1,3077543219956,11,3,1,3849460476961,0,2,9,-7368139133508,3,24818492115,13,3,1,1387163168857,0,2,9,18752790804,5,4616314829934,15,4,1,3843209546693,0,3,13,-9824185511344,11,25003721072,7,33091322820,23,4] ++ [1,220790092031,0,1,7,14522769141468,31,5,1,212517261326,0,2,23,41364153525,15,18153461426835,35,3,1,3655696006437,0,1,3,606111903687,39,4,1,3649445076169,0,2,35,25003721072,7,808149204916,43,4,1,3647423175732,0,2,35,33091322820,11,808149204916,47,5,1,3641172245464])) ++ (([0,3,43,31254651340,39,41364153525,15,1010186506145,55,5,1,18752790802,0,2,39,18153461426835,23,1010186506145,63,6,1,10479960097,0,3,55,49636984230,47,21784153712202,31,1212223807374,75,4,1,4647179170792,0,1,11,-3190874775324,79,5,1,4640928240524,0,2,75,31254651340,15,-3988593469155] ++ [95,6,1,1010235955157,0,2,79,21784153712202,31,-4786312162986,107,5,1,4445141869563,0,2,75,1010186506145,43,-3988593469155,111,6,1,4438890939295,0,3,107,37505581608,79,1212223807374,47,-4786312162986,127,7,1,808198653928,0,3,111,25414845997569,95,1414261108603,63,-5584030856817,203,5,1,3838980516864]) ++ ([0,1,75,4040993269640,207,6,1,3832729586596,0,2,203,37505581608,79,4849191923568,223,7,1,202037301229,0,2,207,25414845997569,95,5657390577496,235,6,1,3636943215635,0,2,203,1212223807374,107,4849191923568,239,7,1,3630692285367,0,3,235,43756511876,207,1414261108603,111,5657390577496,255,8] ++ [1,0,0,3,239,29045538282936,223,1616298409832,127,6465589231424])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,203,207,223,235,239,255],30,255,-18066126056043,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2172176299516,0,12759344698645,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩] (HAppend.hAppend [⟨1,2932185709103,0,13519354108232,[(0, -760009409587)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩] [⟨2,2165925369248,0,13099287920418,[(0, 6250930268)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3857733307666,0,16482903797254,[(2, -3383615876836),(1, -1851095197126)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2925934778835,0,13687508210761,[(1, 12501860536)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3851482377398,0,16464151006450,[(5, -2776642795689),(3, 18752790804)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1393414099125,0,10441810888276,[(1, 3077543219956)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3849460476961,0,20272247329888,[(9, -7368139133508),(3, 24818492115)],[11,15,31,43,47,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1387163168857,0,10423058097472,[(9, 18752790804),(5, 4616314829934)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3843209546693,0,20247243608816,[(13, -9824185511344),(11, 25003721072),(7, 33091322820)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,220790092031,0,1941381864982,[(7, 14522769141468)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,212517261326,0,2093782181981,[(23, 41364153525),(15, 18153461426835)],[31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3655696006437,0,19109660506744,[(3, 606111903687)],[35,39,43,47,55,63,107,111,127,235,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,3649445076169,0,19084656785672,[(35, 25003721072),(7, 808149204916)],[39,47,55,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3647423175732,0,22696966738149,[(35, 33091322820),(11, 808149204916)],[43,47,63,107,111,127,235,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,3641172245464,0,22665712086809,[(43, 31254651340),(39, 41364153525),(15, 1010186506145)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,18752790802,0,931195358837,[(39, 18153461426835),(23, 1010186506145)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,10479960097,0,881558374607,[(55, 49636984230),(47, 21784153712202),(31, 1212223807374)],[63,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨18,4647179170792,0,29089097350870,[(11, -3190874775324)],[75,79,95,107,111,127,203,207,223,235,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4640928240524,0,29057842699530,[(75, 31254651340),(15, -3988593469155)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1010235955157,0,7273688987328,[(79, 21784153712202),(31, -4786312162986)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨21,4445141869563,0,31917940810601,[(75, 1010186506145),(43, -3988593469155)],[107,111,127,235,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,4438890939295,0,31880435228993,[(107, 37505581608),(79, 1212223807374),(47, -4786312162986)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,808198653928,0,6465589231424,[(111, 25414845997569),(95, 1414261108603),(63, -5584030856817)],[127,255]⟩] (List.replicate 75 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,3838980516864,0,27068649989009,[(75, 4040993269640)],[203,207,223,235,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨25,3832729586596,0,27031144407401,[(203, 37505581608),(79, 4849191923568)],[207,223,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,202037301229,0,1616298409832,[(207, 25414845997569),(95, 5657390577496)],[223,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨27,3636943215635,0,29089294794812,[(203, 1212223807374),(107, 4849191923568)],[235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,3630692285367,0,29045538282936,[(235, 43756511876),(207, 1414261108603),(111, 5657390577496)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 29045538282936),(223, 1616298409832),(127, 6465589231424)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,203,207,223,235,239]⟩
def initial : Sparse.Cells := [(29, 194, 941701418466952),(28, 62, -1208069973303267),(27, 11, -215485785638260),(26, 36, 35370953485341),(25, 14, -294021809524713),(24, 3, -62637460577371),(23, 96, -365306244227810),(22, 37, -928166806658724),(21, 8, -195278531871555),(20, 22, -150877673660824),(19, 11, -284837976851414),(18, 3, -74760440386291),(17, 37, -51115668505352),(16, 8, -28414853693171),(15, 18, -375531185535985),(14, 5, -103605683657924),(13, 5, -102107535285643),(12, 2, -40908497857993),(11, 11, -53015953850786),(10, 3, -20105185060138),(9, 8, -178262552665903),(8, 2, -29927158230030),(7, 3, -65187816060319),(6, 1, -15748592245674),(5, 3, -63673492484542),(4, 1, -18813633605094),(3, 2, -42120721665367),(2, 1, -18059875125775),(1, 1, -18826135465630),(0, 1, -18066126056043)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,24,[]⟩,⟨3,23,[]⟩,⟨5,24,[]⟩]
def batchB003 : List Choice := [⟨7,22,[]⟩,⟨9,7,[]⟩,⟨11,5,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨23,30,[1]⟩,⟨31,4,[]⟩,⟨35,5,[]⟩,⟨39,4,[]⟩,⟨43,0,[]⟩]
def batchB013 : List Choice := [⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨235,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB013))⟩
end NOTTKernel.R04297

namespace NOTTKernel.R04297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04297

namespace NOTTKernel.R04297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04297

namespace NOTTKernel.R04297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04297

namespace NOTTKernel.R04297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04297

namespace NOTTKernel.R04297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04297

namespace NOTTKernel.R04297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04297

namespace NOTTKernel.R04297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB013))
end NOTTKernel.R04297

namespace NOTTKernel.R04297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,11,75],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04297
