import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032441057344,[],[[23008235862100000,7,4,5],[28338858006760000,7,5,6],[23675123360380000,7,6,7],[124888913853800000000,25,7,20,173],[40551321680000000,1,0],[40551321680000000,1,1],[40551321680000000,1,2],[40551321680000000,1,3],[40551321680000000,1,4],[40551321680000000,1,5],[40551321680000000,1,6],[40551321680000000,1,7]]⟩
def wire : List Int := (([8,1,-18803368716187,24,0,0,0,2530219334417,0,0,1,1,1,2526164202249,0,1,0,4055132168,2,1,1,2526164202249,0,1,0,4055132168,3,2,1,2522109070081,0,2,2,8110264336,1,8110264336,5,2,1,3110554261204,0,1,1,-1168780117910,7,3,1,3106499129036] ++ [0,2,5,12165396504,3,-1753170176865,15,4,1,4378676014980,0,1,7,-5088707543776,31,5,1,1501927594250,0,1,15,14383742103650,47,5,1,3137196352588,0,1,15,6207398311960,63,6,1,260447931858,0,2,47,17260490524380,31,7448877974352,79,5,1,4252549156328,0,1,15,630634293260]) ++ ([95,6,1,1375800735598,0,2,79,17260490524380,31,756761151912,111,6,1,3011069493936,0,2,79,7448877974352,47,756761151912,127,7,1,134321073206,0,3,111,20137238945110,95,8690357636744,63,882888010564,133,3,1,2976233187998,0,1,5,402963219618,135,4,1,2972178055830,0,2,133,16220528672] ++ ([7,537284292824,143,5,1,4244354941774,0,2,135,-6360884429720,15,671605366030,159,6,1,1367606521044,0,2,143,17260490524380,31,805926439236,175,6,1,3002875279382,0,2,143,7448877974352,47,805926439236,191,7,1,126126858652,0,3,175,20137238945110,159,8690357636744,63,940247512442,207,6,1,4118228083122] ++ [0,2,143,756761151912,79,805926439236,223,7,1,1241479662392,0,3,207,20137238945110,159,882888010564,95,940247512442,239,7,1,2876748420730,0,3,207,8690357636744,175,882888010564,111,940247512442,255,8,1,0,0,4,239,23013987365840,223,9931837299136,191,1009014869216,127,1074568585648])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,133,135,143,159,175,191,207,223,239,255],24,255,-18803368716187,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2530219334417,0,16952170135523,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,133,135,143,159,175,191,207,223,239,255]⟩] [⟨1,2526164202249,0,16948115003355,[(0, 4055132168)],[1,3,5,7,15,31,47,63,79,95,111,127,133,135,143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2526164202249,0,16948115003355,[(0, 4055132168)],[2,3,7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨3,2522109070081,0,16940004739019,[(2, 8110264336),(1, 8110264336)],[3,7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3110554261204,0,18705340312388,[(1, -1168780117910)],[5,7,15,31,47,63,79,95,111,127,133,135,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3106499129036,0,18693174915884,[(5, 12165396504),(3, -1753170176865)],[7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4378676014980,0,23781882459660,[(7, -5088707543776)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1501927594250,0,9398140356010,[(15, 14383742103650)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,3137196352588,0,19209752906038,[(15, 6207398311960)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,260447931858,0,1949262381658,[(47, 17260490524380),(31, 7448877974352)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,4252549156328,0,27025416746772,[(15, 630634293260)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,1375800735598,0,9764926222392,[(79, 17260490524380),(31, 756761151912)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3011069493936,0,21211807530758,[(79, 7448877974352),(47, 756761151912)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,134321073206,0,1074568585648,[(111, 20137238945110),(95, 8690357636744),(63, 882888010564)],[127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,2976233187998,0,20615199129292,[(5, 402963219618)],[133,135,143,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,2972178055830,0,20598978600620,[(133, 16220528672),(7, 537284292824)],[135,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4244354941774,0,26959863030340,[(135, -6360884429720),(15, 671605366030)],[143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1367606521044,0,9699372505960,[(143, 17260490524380),(31, 805926439236)],[159,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,3002875279382,0,21146253814326,[(143, 7448877974352),(47, 805926439236)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,126126858652,0,1009014869216,[(175, 20137238945110),(159, 8690357636744),(63, 940247512442)],[191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,4118228083122,0,30069076244246,[(143, 756761151912),(79, 805926439236)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,1241479662392,0,9931837299136,[(207, 20137238945110),(159, 882888010564),(95, 940247512442)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,2876748420730,0,23013987365840,[(207, 8690357636744),(175, 882888010564),(111, 940247512442)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 23013987365840),(223, 9931837299136),(191, 1009014869216),(127, 1074568585648)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,79,95,111,127,133,135,143,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(23, 96, 304261234356888),(22, 26, -433391608490942),(21, 26, -171748607156862),(20, 10, -245425039593304),(19, 26, 6707841441538),(18, 10, -181849929780124),(17, 10, -88639610554858),(16, 7, -178721251924327),(15, 4, -78981732373688),(14, 1, -19565130482311),(13, 18, 525546132498),(12, 6, -107490580665246),(11, 6, -53526711640092),(10, 3, -74418895050069),(9, 6, -16720069116672),(8, 3, -57688602993969),(7, 3, -33159571618899),(6, 3, -76310797929849),(5, 3, -61044675298521),(4, 1, -19968093701929),(3, 2, -37582406639366),(2, 1, -18799313584019),(1, 1, -18799313584019),(0, 1, -18803368716187)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07908

namespace NOTTKernel.R07908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07908

namespace NOTTKernel.R07908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07908

namespace NOTTKernel.R07908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07908

namespace NOTTKernel.R07908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07908

namespace NOTTKernel.R07908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07908

namespace NOTTKernel.R07908
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07908
