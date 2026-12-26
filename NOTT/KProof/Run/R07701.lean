import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003695947272,[],[[152168100349600000,0,4,5],[345295945361100000,0,5,6],[430465136296500000,0,6,7],[1397223771830000,7,6,7],[29049290137250000000,25,7,20,173],[4619934090000000,1,0],[4619934090000000,1,1],[4619934090000000,1,2],[4619934090000000,1,3],[4619934090000000,1,4],[4619934090000000,1,5],[4619934090000000,1,6],[4619934090000000,1,7]]⟩
def wire : List Int := (([8,1,-8068032453995,25,0,0,0,584681750016,0,0,1,1,1,584219756607,0,1,0,461993409,2,1,1,584219756607,0,1,0,461993409,3,2,1,583757763198,0,2,2,923986818,1,923986818,5,2,1,583757763198,0,1,1,923986818,7,3,1,618023766638] ++ ([0,2,5,-102798010320,3,-102798010320,15,4,1,617561773229,0,1,7,1847973636,23,4,1,617561773229,0,1,7,1847973636,31,5,1,617099779820,0,2,23,2309967045,15,2309967045,47,5,1,617099779820,0,1,15,1523990970541,63,6,1,616637786411,0,2,47,2771960454] ++ [31,2771960454,79,5,1,442649405789,0,1,15,4327521290811,95,6,1,442187412380,0,2,79,2771960454,31,4502433658251,111,6,1,442187412380,0,2,79,1524452963950,47,1049474204640,127,7,1,441725418971,0,3,111,3233953863,95,3233953863,63,1224386572080,135,4,1,176298347667,0,1])) ++ ([7,6071553038849,143,5,1,175836354258,0,2,135,2309967045,15,6513278457820,151,5,1,175836354258,0,2,135,2309967045,23,6513278457820,159,6,1,175374360849,0,3,151,2771960454,143,2771960454,31,6955003876791,175,6,1,175374360849,0,2,143,1524452963950,47,6955003876791,191,7,1,174912367440] ++ ([0,3,175,3233953863,159,3233953863,63,7396729295762,207,6,1,923986818,0,2,143,4502433658251,79,2650352513826,223,7,1,461993409,0,3,207,3233953863,159,4677346025691,95,3092077932797,239,7,1,461993409,0,3,207,1524914957359,175,1224386572080,111,3092077932797,255,8,1,0,0,4] ++ [239,3695947272,223,3695947272,191,1399298939520,127,3533803351768])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255],25,255,-8068032453995,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,584681750016,0,4663707794890,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] [⟨1,584219756607,0,4663245801481,[(0, 461993409)],[1,3,5,7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,584219756607,0,4663245801481,[(0, 461993409)],[2,3,7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨3,583757763198,0,4662321814663,[(2, 923986818),(1, 923986818)],[3,7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,583757763198,0,4662321814663,[(1, 923986818)],[5,7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,618023766638,0,4765119824983,[(5, -102798010320),(3, -102798010320)],[7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,617561773229,0,4763271851347,[(7, 1847973636)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,617561773229,0,4763271851347,[(7, 1847973636)],[23,31,63,95,127,151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,617099779820,0,4760961884302,[(23, 2309967045),(15, 2309967045)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,617099779820,0,4145248084709,[(15, 1523990970541)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,616637786411,0,4758189923848,[(47, 2771960454),(31, 2771960454)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,442649405789,0,2657282414961,[(15, 4327521290811)],[79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,442187412380,0,3095773880069,[(79, 2771960454),(31, 4502433658251)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,442187412380,0,3095773880069,[(79, 1524452963950),(47, 1049474204640)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,441725418971,0,3533803351768,[(111, 3233953863),(95, 3233953863),(63, 1224386572080)],[127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,176298347667,0,1407614820882,[(7, 6071553038849)],[135,143,151,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,175836354258,0,1405304853837,[(135, 2309967045),(15, 6513278457820)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,175836354258,0,1405304853837,[(135, 2309967045),(23, 6513278457820)],[151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,175374360849,0,1402532893383,[(151, 2771960454),(143, 2771960454),(31, 6955003876791)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,175374360849,0,1228082519352,[(143, 1524452963950),(47, 6955003876791)],[175,191,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,174912367440,0,1399298939520,[(175, 3233953863),(159, 3233953863),(63, 7396729295762)],[191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,923986818,0,6929901135,[(143, 4502433658251),(79, 2650352513826)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,461993409,0,3695947272,[(207, 3233953863),(159, 4677346025691),(95, 3092077932797)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,461993409,0,3695947272,[(207, 1524914957359),(175, 1224386572080),(111, 3092077932797)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 3695947272),(223, 3695947272),(191, 1399298939520),(127, 3533803351768)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(24, 120, 78846372147945),(23, 24, 30593870030292),(22, 36, 61028913934260),(21, 9, 12195735239583),(20, 36, -33136323277272),(19, 9, -1168785798138),(18, 18, -29727829659204),(17, 6, -11249698592478),(16, 6, -11249698592478),(15, 3, -6293674335717),(14, 24, -115047887640807),(13, 6, -23729260772886),(12, 9, -33489027088497),(11, 3, -11520225658923),(10, 9, -68897588236089),(9, 3, -19930816619733),(8, 6, -48991719260442),(7, 3, -24502789531356),(6, 3, -24502789531356),(5, 3, -24508333452264),(4, 1, -8066646473768),(3, 2, -16133292947536),(2, 1, -8067570460586),(1, 1, -8067570460586),(0, 1, -8068032453995)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [90,94]
def batchB000 : List Choice := [⟨1,98,(HAppend.hAppend hB000P00000_1 [])⟩]
def batchB001 : List Choice := [⟨2,72,[64,68]⟩]
def batchB002 : List Choice := [⟨3,46,[38,42]⟩,⟨5,46,[38,42]⟩]
def batchB004 : List Choice := [⟨7,38,[30,34]⟩,⟨15,17,[11,15]⟩,⟨23,20,[12,14,17,18]⟩,⟨31,10,[8,9]⟩]
def batchB008 : List Choice := [⟨47,15,[7,8,11,13,14]⟩,⟨63,6,[4,5]⟩,⟨79,5,[1]⟩,⟨95,3,[2]⟩,⟨111,3,[2]⟩,⟨127,2,[1]⟩,⟨135,4,[]⟩,⟨143,2,[]⟩,⟨151,2,[]⟩,⟨159,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB008)))⟩
end NOTTKernel.R07701

namespace NOTTKernel.R07701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07701

namespace NOTTKernel.R07701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07701

namespace NOTTKernel.R07701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07701

namespace NOTTKernel.R07701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 23, 1583270231247512398882541040128444496503221799936325530341859456761461564411845706348929253964404595799099817593538907803304453315893225152820041558686105449064501401982813960543335897118286617009155961464899563232210640469362379813137735768556569437307596812873817915671744268559744434354784794241209209136939752854266396829374217789844927447758474488521627298761341159331029635569285697139518300859639883942734383907951463480910974976416852976097294279185933721430025494734089860274365148627126045351829674292133451322766971841156485799686679422476974317302097813213814071059687860104672794609471018428709154407626680633176631605371086138497992928983125391442858427384638040006260526597873990644443764407664843389387115763552076393780500253008678917668656111478346823714729459736)] 16 7065242960295884019350681826297042646207744687740929)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 23, 1583270231247512398882541040128444496503221799936325530341859456761461564411845706348929253964404595799099817593538907803304453315893225152820041558686105449064501401982813960543335897118286617009155961464899563232210640469362379813137735768556569437307596812873817915671744268559744434354784794241209209136939752854266396829374217789844927447758474488521627298761341159331029635569285697139518300859639883942734383907951463480910974976416852976097294279185933721430025494734089860274365148627126045351829674292133451322766971841156485799686679422476974317302097813213814071059687860104672794609471018428709154407626680633176631605371086138497992928983125391442858427384638040006260526597873990644443764407664843389387115763552076393780500253008678917668656111478346823714729459736)] 2 309391)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 98 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 2 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07701

namespace NOTTKernel.R07701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07701

namespace NOTTKernel.R07701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07701

namespace NOTTKernel.R07701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07701

namespace NOTTKernel.R07701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07701

namespace NOTTKernel.R07701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07701

namespace NOTTKernel.R07701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB008)))
end NOTTKernel.R07701

namespace NOTTKernel.R07701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07701
