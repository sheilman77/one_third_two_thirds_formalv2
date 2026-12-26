import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,21,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018000235683,[],[[28187927788410000,7,5,6],[344629254998600000,4,6,7],[37349146711730000000,32,8,100,997,9970,5],[20000261870000000,1,0],[20000261870000000,1,1],[20000261870000000,1,2],[20000261870000000,1,3],[20000261870000000,1,4],[20000261870000000,1,5],[20000261870000000,1,6],[20000261870000000,1,7],[20000261870000000,1,8]]⟩
def wire : List Int := (([9,7,-35072236793597,27,0,0,0,3752914906853,0,0,1,1,0,3750914880666,0,1,0,2000026187,2,1,0,3750914880666,0,1,0,2000026187,3,2,1,3748914854479,0,2,2,4000052374,1,4000052374,5,2,1,3748914854479,0,1,1,4000052374,7,3,1,3746914828292] ++ ([0,2,5,6000078561,3,6000078561,11,3,1,3746914828292,0,1,3,6000078561,15,4,1,4696415844925,0,2,11,-3798004066532,7,-3798004066532,21,3,1,3997804925931,0,1,5,-746670214356,23,4,1,3995804899744,0,2,21,8000104748,7,-995560285808,31,5,1,4945305916377,0,2] ++ [23,-4747505083165,15,-1244450357260,47,5,1,1175012094717,0,1,15,17607018751040,63,6,1,1423902166169,0,2,47,-1493340428712,31,21128422501248,79,5,1,3816025949955,0,1,15,4401949474850,95,6,1,4064916021407,0,2,79,-1493340428712,31,5282339369820,111,6,1,294622199747,0,2,79,21128422501248])) ++ ([47,5282339369820,127,7,1,543512271199,0,3,111,-1742230500164,95,24649826251456,63,6162729264790,149,4,1,7191207352092,0,1,21,-12773609704644,151,5,1,7189207325905,0,2,149,10000130935,23,-15967012130805,159,6,1,8138708342538,0,2,151,-5697006099798,31,-19160414556966,191,7,1,4617304592330,0,2] ++ ([159,24649826251456,63,-22353816983127,223,7,1,7258318447568,0,2,159,6162729264790,95,-22353816983127,255,8,1,3736914697360,0,3,223,28171230001664,191,7043119159760,127,-25547219409288,415,7,1,4401793645178,0,1,159,26158402881520,447,8,1,880389894970,0,2,415,28171230001664,191,29895317578880,479,8,1,3521403750208] ++ [0,2,415,7043119159760,223,29895317578880,511,9,1,0,0,3,479,31692633751872,447,7923509054730,255,33632232276240])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,415,447,479,511],27,511,-35072236793597,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3752914906853,0,25446136578238,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3750914880666,0,25444136552051,[(0, 2000026187)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,415,447,479,511]⟩] [⟨2,3750914880666,0,25444136552051,[(0, 2000026187)],[2,3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3748914854479,0,25440136499677,[(2, 4000052374),(1, 4000052374)],[3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3748914854479,0,25440136499677,[(1, 4000052374)],[5,7,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3746914828292,0,25434136421116,[(5, 6000078561),(3, 6000078561)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3746914828292,0,25434136421116,[(3, 6000078561)],[11,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4696415844925,0,29232140487648,[(11, -3798004066532),(7, -3798004066532)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3997804925931,0,30636659654573,[(5, -746670214356)],[21,23,31,63,95,127,149,151,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3995804899744,0,30628659549825,[(21, 8000104748),(7, -995560285808)],[23,31,63,95,127,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4945305916377,0,35376164632990,[(23, -4747505083165),(15, -1244450357260)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,1175012094717,0,11625121736608,[(15, 17607018751040)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1423902166169,0,14247742131742,[(47, -1493340428712),(31, 21128422501248)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,3816025949955,0,27471204868036,[(15, 4401949474850)],[79,95,111,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4064916021407,0,32734839118408,[(79, -1493340428712),(31, 5282339369820)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,294622199747,0,6342782366788,[(79, 21128422501248),(47, 5282339369820)],[111,127,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,543512271199,0,8085012866952,[(111, -1742230500164),(95, 24649826251456),(63, 6162729264790)],[127,255,511]⟩] (List.replicate 21 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,7191207352092,0,56566135969051,[(21, -12773609704644)],[149,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,7189207325905,0,56556135838116,[(149, 10000130935),(23, -15967012130805)],[151,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,8138708342538,0,62253141937914,[(151, -5697006099798),(31, -19160414556966)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4617304592330,0,37818826633610,[(159, 24649826251456),(63, -22353816983127)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,7258318447568,0,61587951330752,[(159, 6162729264790),(95, -22353816983127)],[223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,3736914697360,0,33632232276240,[(223, 28171230001664),(191, 7043119159760),(127, -25547219409288)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4401793645178,0,36094739056394,[(159, 26158402881520)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,880389894970,0,7923509054730,[(415, 28171230001664),(191, 29895317578880)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,3521403750208,0,31692633751872,[(415, 7043119159760),(223, 29895317578880)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(479, 31692633751872),(447, 7923509054730),(255, 33632232276240)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(26, 178, 345391379723620),(25, 42, -1062110699161583),(24, 42, -298857694997801),(23, 14, -454603757013706),(22, 94, -3118948057960840),(21, 28, -1543179502593157),(20, 28, -1075720050216031),(19, 14, -820821397354986),(18, 5, -256416862617814),(17, 1, -48586516634036),(16, 38, -515255944118580),(15, 10, -146483756545280),(14, 14, -495682877181453),(13, 5, -172281456140785),(12, 14, -287042782617651),(11, 5, -106256109759835),(10, 9, -363475773225488),(9, 4, -143972297591493),(8, 1, -35812906929392),(7, 5, -194291203515035),(6, 2, -70120473272950),(5, 3, -105180709909425),(4, 1, -35066236715036),(3, 2, -70132473430072),(2, 1, -35070236767410),(1, 1, -35070236767410),(0, 1, -35072236793597)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,39,[]⟩,⟨5,33,[]⟩]
def batchB002 : List Choice := [⟨7,25,[]⟩,⟨11,24,[]⟩,⟨15,18,[]⟩,⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨47,14,[]⟩,⟨63,4,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R09260

namespace NOTTKernel.R09260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09260

namespace NOTTKernel.R09260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09260

namespace NOTTKernel.R09260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09260

namespace NOTTKernel.R09260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09260

namespace NOTTKernel.R09260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09260

namespace NOTTKernel.R09260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09260

namespace NOTTKernel.R09260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB008))
end NOTTKernel.R09260

namespace NOTTKernel.R09260
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,21,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09260
