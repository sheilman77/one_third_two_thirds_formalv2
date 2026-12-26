import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01093
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002496987113,[],[[650973741579400000,0,4,5],[177814216250700000,0,6,7],[85606021085000000,4,1,2],[42803010542500000000,25,7,20,173],[3121233890000000,1,0],[3121233890000000,1,1],[3121233890000000,1,2],[3121233890000000,1,3],[3121233890000000,1,4],[3121233890000000,1,5],[3121233890000000,1,6],[3121233890000000,1,7]]⟩
def wire : List Int := (([8,4,-9852296777611,22,0,0,0,920878381310,0,0,1,1,1,982887441271,0,1,0,-62009059961,2,1,1,2184863722,0,1,0,918693517588,3,2,1,64193923683,0,2,2,-124018119922,1,1837387035176,5,2,1,1776314345383,0,1,1,-1586853808224,7,3,1,857620827795] ++ [0,2,5,2756080552764,3,-2380280712336,9,2,1,982575317882,0,1,1,624246778,11,3,1,63881800294,0,2,9,2756080552764,3,936370167,13,3,1,1776002221994,0,2,9,-2380280712336,5,936370167,15,4,1,857308704406,0,3,13,3674774070352,11,-3173707616448,7,1248493556,23,4]) ++ ([1,857308704406,0,1,7,1248493556,31,5,1,856996581017,0,2,23,1560616945,15,1560616945,39,4,1,857308704406,0,1,7,6510985909350,47,5,1,856996581017,0,2,39,1560616945,15,6511298032739,55,5,1,856996581017,0,2,39,1560616945,23,1560616945,63,6,1,856684457628] ++ ([0,3,55,1872740334,47,1872740334,31,1872740334,79,5,1,856996581017,0,1,15,1560616945,95,6,1,856684457628,0,2,79,1872740334,31,1872740334,111,6,1,856684457628,0,2,79,6511610156128,47,1872740334,127,7,1,856372334239,0,3,111,2184863723,95,2184863723,63,2184863723] ++ [191,7,1,312123389,0,1,63,7772748502180,255,8,1,0,0,2,191,2496987112,127,6850978673912])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,191,255],22,255,-9852296777611,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,920878381310,0,4478501046299,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] [⟨1,982887441271,0,5521212683809,[(0, -62009059961)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,2184863722,0,3559807528711,[(0, 918693517588)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨3,64193923683,0,3683825648633,[(2, -124018119922),(1, 1837387035176)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1776314345383,0,9613925941234,[(1, -1586853808224)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,857620827795,0,6857845388470,[(5, 2756080552764),(3, -2380280712336)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,982575317882,0,6438969831230,[(1, 624246778)],[9,11,13,15,31,47,63,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,63881800294,0,3682889278466,[(9, 2756080552764),(3, 936370167)],[11,15,31,47,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1776002221994,0,10531370965266,[(9, -2380280712336),(5, 936370167)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,857308704406,0,6856596894914,[(13, 3674774070352),(11, -3173707616448),(7, 1248493556)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,857308704406,0,6856596894914,[(7, 1248493556)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,856996581017,0,6855036277969,[(23, 1560616945),(15, 1560616945)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,857308704406,0,6856596894914,[(7, 6510985909350)],[39,47,55,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,856996581017,0,6855036277969,[(39, 1560616945),(15, 6511298032739)],[47,63,111,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,856996581017,0,6855036277969,[(39, 1560616945),(23, 1560616945)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,856684457628,0,6853163537635,[(55, 1872740334),(47, 1872740334),(31, 1872740334)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,856996581017,0,6855036277969,[(15, 1560616945)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,856684457628,0,6853163537635,[(79, 1872740334),(31, 1872740334)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,856684457628,0,6853163537635,[(79, 6511610156128),(47, 1872740334)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,856372334239,0,6850978673912,[(111, 2184863723),(95, 2184863723),(63, 2184863723)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,312123389,0,2496987112,[(63, 7772748502180)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(191, 2496987112),(127, 6850978673912)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(21, 94, 22791997222356),(20, 28, 24538747034834),(19, 66, -453981257929806),(18, 19, -68671118504616),(17, 19, -192356129404702),(16, 8, -80879979051253),(15, 28, -193098211026206),(14, 6, -41734294489702),(13, 11, -39904620846061),(12, 3, -11107222971995),(11, 11, -111511732419795),(10, 3, -30636435219377),(9, 8, -80892463986813),(8, 2, -23794185578759),(7, 3, -24290268480037),(6, 1, -9913681590794),(5, 3, -30640180700045),(4, 1, -11501159645796),(3, 2, -17134540182341),(2, 1, -8933603260023),(1, 1, -9914305837572),(0, 1, -9852296777611)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,72,[]⟩]
def batchB001 : List Choice := [⟨2,101,[]⟩]
def batchB002 : List Choice := [⟨3,59,[]⟩,⟨5,31,[]⟩]
def batchB004 : List Choice := [⟨7,16,[]⟩,⟨9,28,[]⟩,⟨11,14,[]⟩,⟨13,14,[]⟩,⟨15,8,[]⟩,⟨23,6,[]⟩]
def batchB010 : List Choice := [⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB010)))⟩
end NOTTKernel.R01093

namespace NOTTKernel.R01093
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01093

namespace NOTTKernel.R01093
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01093

namespace NOTTKernel.R01093
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01093

namespace NOTTKernel.R01093
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01093

namespace NOTTKernel.R01093
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 17, 111178813693680118985219895805861212063455179242638546665831402414850607633730285697214994592158088915263457570167878950322312212197982157250781973024315370389338275418767798240097897624558172349275268495102400481192485061712847827295554082070389391612065855191863071553096061028693263274803418038321002793168073547210636881469666991379294938617280663851910738607542312003827934194910685940889916350263936456589717192709594975883241561386870360094448102115217647683926017780705513286046123331187686672941580566936617305949574209769646804748889300673339549935025726969656541794786335344842758365205)] 9 29413016363721667440684308482)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 17, 111178813693680118985219895805861212063455179242638546665831402414850607633730285697214994592158088915263457570167878950322312212197982157250781973024315370389338275418767798240097897624558172349275268495102400481192485061712847827295554082070389391612065855191863071553096061028693263274803418038321002793168073547210636881469666991379294938617280663851910738607542312003827934194910685940889916350263936456589717192709594975883241561386870360094448102115217647683926017780705513286046123331187686672941580566936617305949574209769646804748889300673339549935025726969656541794786335344842758365205)] 3 398620703)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 101 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 5 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01093

namespace NOTTKernel.R01093
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01093

namespace NOTTKernel.R01093
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01093

namespace NOTTKernel.R01093
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01093

namespace NOTTKernel.R01093
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01093

namespace NOTTKernel.R01093
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB010)))
end NOTTKernel.R01093

namespace NOTTKernel.R01093
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01093
