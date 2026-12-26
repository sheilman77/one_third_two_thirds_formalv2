import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006801643786,[],[[497503705889100000,0,1,2],[123814282613600000,0,3,4],[90330620627000000,4,1,2],[6639300616100000,4,3,4],[146229997536600000,4,4,5],[451514720906000000000,5,5,6],[903306206270000000,27,7958],[9716633980000000,1,0],[9716633980000000,1,1],[9716633980000000,1,2],[9716633980000000,1,3],[9716633980000000,1,4],[9716633980000000,1,5],[9716633980000000,1,6]]⟩
def wire : List Int := (([7,6,-8352501253696,20,0,0,0,975868541868,-5419837237620,0,1,1,0,1045490981136,-5419837237620,1,0,-69622439268,2,1,1,5829980384,0,1,0,970038561484,3,2,1,75452419652,0,2,2,-139244878536,1,1940077122968,5,2,1,1993353681248,-5419837237620,1,1,3079311658667,7,3,1,1581285278877] ++ [0,2,5,1236205207113,3,-4517498577675,9,2,1,973292900729,-5419837237620,1,1,144396160814,11,3,1,3254339245,0,2,9,2910115684452,3,216594241221,13,3,1,1921155600841,-5419837237620,2,9,2131448958555,5,216594241221,15,4,1,1509087198470,0,3,13,1648273609484,11,-6023331436900,7,288792321628,21,3]) ++ ([1,485186199590,-5419837237620,1,5,5762645271110,23,4,1,73117797219,0,2,21,1648273609484,7,7270812752768,29,4,1,412988119183,-5419837237620,2,21,288792321628,13,6032669926632,31,5,1,919716812,0,3,29,2060342011855,23,360990402035,15,7540837408290,39,4,1,2033128710827,0,1,7,-1807373727800,47,5] ++ [1,1960930630420,0,2,39,360990402035,15,-2259217159750,55,5,1,524961229169,0,2,39,8778980234426,23,-2259217159750,63,6,1,452763148762,0,3,55,433188482442,47,9049004889948,31,-2711060591700,119,6,1,72198080407,0,1,55,2716578892572,127,7,1,0,0,2,119,505386562849,63,3169342041334]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,119,127],20,127,-8352501253696,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,975868541868,-5419837237620,3023175345193,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,119,127]⟩] [⟨1,1045490981136,-5419837237620,4132458785213,[(0, -69622439268)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,119,127]⟩]) (HAppend.hAppend [⟨2,5829980384,0,2053136783709,[(0, 970038561484)],[2,3,7,11,15,23,31,39,47,55,63,119,127]⟩] [⟨3,75452419652,0,2192381662245,[(2, -139244878536),(1, 1940077122968)],[3,7,11,15,23,31,39,47,55,63,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1993353681248,-5419837237620,8230190732263,[(1, 3079311658667)],[5,7,13,15,21,23,29,31,39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1581285278877,0,8090084604437,[(5, 1236205207113),(3, -4517498577675)],[7,15,23,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,973292900729,-5419837237620,4885903105476,[(1, 144396160814)],[9,11,13,15,29,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3254339245,0,1975787421024,[(9, 2910115684452),(3, 216594241221)],[11,15,31,47,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1921155600841,-5419837237620,8551293388121,[(9, 2131448958555),(5, 216594241221)],[13,15,29,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,1509087198470,0,7999118857924,[(13, 1648273609484),(11, -6023331436900),(7, 288792321628)],[15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,485186199590,-5419837237620,2467545461153,[(5, 5762645271110)],[21,23,29,31,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,73117797219,0,819271851669,[(21, 1648273609484),(7, 7270812752768)],[23,31,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,412988119183,-5419837237620,2518623461489,[(21, 288792321628),(13, 6032669926632)],[29,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,919716812,0,458281449634,[(29, 2060342011855),(23, 360990402035),(15, 7540837408290)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,2033128710827,0,12000945689847,[(7, -1807373727800)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1960930630420,0,12218346931282,[(39, 360990402035),(15, -2259217159750)],[47,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,524961229169,0,3221965455421,[(39, 8778980234426),(23, -2259217159750)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,452763148762,0,3169342041334,[(55, 433188482442),(47, 9049004889948),(31, -2711060591700)],[63,127]⟩] (List.replicate 55 (default : Site))) (HAppend.hAppend [⟨18,72198080407,0,505386562849,[(55, 2716578892572)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,0,0,0,[(119, 505386562849),(63, 3169342041334)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,119]⟩
def initial : Sparse.Cells := [(19, 40, 26086962633052),(18, 7, 483831986927),(17, 33, -82522862657840),(16, 7, -18532220261077),(15, 11, -120821347501370),(14, 3, -32567479306678),(13, 15, -5074759186415),(12, 3, -14758042667826),(11, 4, -3264813018677),(10, 1, -5000004000807),(9, 8, -71263102122797),(8, 2, -22112170841911),(7, 3, -18938177506000),(6, 1, -13697564769770),(5, 3, -27145358123278),(4, 1, -10762649271917),(3, 2, -14003754140744),(2, 1, -7382462692212),(1, 1, -13841960930584),(0, 1, -13772338491316)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,68,[]⟩,⟨3,19,[]⟩]
def batchB002 : List Choice := [⟨5,12,[]⟩,⟨7,0,[]⟩,⟨9,17,[]⟩,⟨11,6,[]⟩,⟨13,4,[]⟩,⟨15,0,[]⟩,⟨21,14,[]⟩,⟨23,0,[]⟩,⟨29,4,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R03555

namespace NOTTKernel.R03555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03555

namespace NOTTKernel.R03555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03555

namespace NOTTKernel.R03555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03555

namespace NOTTKernel.R03555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03555

namespace NOTTKernel.R03555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03555

namespace NOTTKernel.R03555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R03555

namespace NOTTKernel.R03555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03555
