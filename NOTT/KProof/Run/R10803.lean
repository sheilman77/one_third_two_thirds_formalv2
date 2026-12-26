import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,0,1,3],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001458984266,[],[[379374148442300000,0,1,2],[356152797454600000,0,2,3],[235567454966600000,0,3,4],[558134478580000000,1,3],[2338261372140000000,1,4],[2917968530000000,1,0],[2917968530000000,1,1],[2917968530000000,1,2]]⟩
def wire : List Int := ([5,3,-5029777651162,14,0,0,0,290514975631,0,0,1,1,1,290223178778,0,1,0,291796853,3,2,1,289931381925,0,1,1,583593706,4,1,1,290223178778,0,1,0,3794033281276,5,2,1,289931381925,0,2,4,583593706,1,3794325078129,7,3,1,289639585072] ++ ([0,2,5,875390559,3,875390559,9,2,1,234409730920,0,1,1,3673154870262,11,3,1,234117934067,0,2,9,875390559,3,3728968318120,13,3,1,234117934067,0,2,9,3794616874982,5,167440343574,15,4,1,233826137214,0,3,13,1167187412,11,1167187412,7,223253791432,19,3] ++ [1,56105244711,0,1,3,3057152961308,23,4,1,55813447858,0,2,19,1167187412,7,3290979098522,27,4,1,291796853,0,2,19,3784781765978,11,935304548856,31,5,1,0,0,3,27,1458984265,23,279067239290,15,1169130686070]))
def view : Image := ⟨[0,1,3,4,5,7,9,11,13,15,19,23,27,31],14,31,-5029777651162,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,290514975631,0,1394135258620,[],[0,1,3,4,5,7,9,11,13,15,19,23,27,31]⟩] (HAppend.hAppend [⟨1,290223178778,0,1393843461767,[(0, 291796853)],[1,3,5,7,9,11,13,15,19,23,27,31]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨2,289931381925,0,1393259868061,[(1, 583593706)],[3,7,11,15,19,23,27,31]⟩] (HAppend.hAppend [⟨3,290223178778,0,1338321810762,[(0, 3794033281276)],[4,5,7,13,15,23,31]⟩] [⟨4,289931381925,0,1337738217056,[(4, 583593706),(1, 3794325078129)],[5,7,13,15,23,31]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,289639585072,0,1392384477502,[(5, 875390559),(3, 875390559)],[7,15,23,31]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,234409730920,0,937638923680,[(1, 3673154870262)],[9,11,13,15,27,31]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,234117934067,0,936763533121,[(9, 875390559),(3, 3728968318120)],[11,15,27,31]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,234117934067,0,1170297873482,[(9, 3794616874982),(5, 167440343574)],[13,15,31]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,233826137214,0,1169130686070,[(13, 1167187412),(11, 1167187412),(7, 223253791432)],[15,31]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,56105244711,0,280234426702,[(3, 3057152961308)],[19,23,27,31]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,55813447858,0,279067239290,[(19, 1167187412),(7, 3290979098522)],[23,31]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,291796853,0,1458984265,[(19, 3784781765978),(11, 935304548856)],[27,31]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,0,0,0,[(27, 1458984265),(23, 279067239290),(15, 1169130686070)],[31]⟩])))))).toArray,[1,3,4,5,7,9,11,13,15,19,23,27]⟩
def initial : Sparse.Cells := [(13, 15, 2734156129158),(12, 3, 1028252028424),(11, 4, 405757542397),(10, 1, -1971749299295),(9, 8, -9173544840178),(8, 3, 302845025723),(7, 2, -2655389535971),(6, 1, -1356330984047),(5, 3, -7496597641286),(4, 2, -2470321552360),(3, 1, -1235744369886),(2, 1, -5028902260603),(1, 1, -5029485854309),(0, 1, -5029777651162)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := (steps [(16,49,0,6844323408470802585099087519044507584798074802641306721041)])
def hB000P00000_2 : List Nat := [97,98,99,100,101,102,103,107,108,109,110,112,113,114,115,116,118,119,120,121,122,124,125,126,127,128,130,131,132,133,135,136,137,138,140,141,142,144]
def batchB000 : List Choice := [⟨1,145,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def hB001P00000_1 : List Nat := (steps [(16,67,0,61261736446003153237456280215034781455439492305246133350093894128548313115464401)])
def hB001P00000_2 : List Nat := (steps [(128,56,0,158228566396848131760487012175201991651097792009193188675251897729966030298001436751875292149989966416887716138467553)])
def batchB001 : List Choice := [⟨3,162,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨4,3,[]⟩,⟨5,2,[]⟩,⟨7,2,[]⟩,⟨9,2,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def hB009P00000_1 : List Nat := (steps [(4,87,0,8075284070278966568531397279778062651981375164732757)])
def hB009P00000_2 : List Nat := [97,98,99,100,102,103,104,105,106,107,108,110,111,112,113,114,115,117,118,119]
def batchB009 : List Choice := [⟨19,120,(HAppend.hAppend hB009P00000_1 hB009P00000_2)⟩]
def batchB010 : List Choice := [⟨23,0,[]⟩,⟨27,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB009 batchB010)))⟩
end NOTTKernel.R10803

namespace NOTTKernel.R10803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10803

namespace NOTTKernel.R10803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10803

namespace NOTTKernel.R10803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10803

namespace NOTTKernel.R10803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(70368744177664, 12, 159380658236401721987651454487655536075044124215660064605021610582334591374586156968320841047030897851079814180623512393914154283537317078801324742503067484931991810364207059074638897768443385788088090683919416318565439588433841629052767123572909786597726430067202199371959805550988400335010322195696502147431611248646793196364994199542418601785663716874398366704601432077)] 7 1402349024758959446017)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(281474976710656, 4, 23513348591554732221589666651501169390749306701480481084786739062622119572309506152744853687509426248875305089853195141792911373)] 2 47123)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 145 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 49 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10803

namespace NOTTKernel.R10803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10803

namespace NOTTKernel.R10803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(70368744177664, 8, 15067828281411597660076307891981705228503981401298676542808460406808328592954943477213097013954057047672489674040574415242790763147272767247647830764525163903974626260709576893762914618401566191988536513508113393908197850423349855789842496525369357)] 5 334380430014467)]
theorem rootB001 : Sparse.beginGate view 3 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 116 [(562949953421312, 2, 27939181772700870883553361626011941182217511139401746873195552781)] 1 23),(Sparse.frame 118 [(562949953421312, 4, 1631285653034406379377412703595032687158104901859342034408103201792961591207046330887959224318607376000035022992748166763981070349)] 1 23),(Sparse.frame 119 [(562949953421312, 4, 1702026747426503998004430881541743246344581988307495806161465203223594215250121440210387795974948016906819648443773155061785755661)] 1 23),(Sparse.frame 120 [(281474976710656, 4, 13849748764207825129933195794773294995613296718539914894516620469626648794998575647512351550899640838222042728292801691968987149)] 1 23),(Sparse.frame 121 [(281474976710656, 4, 14402413564146087775456775309981931832297141176868687379099249459588457853908402544087667776711105099413358615923078420707082253)] 1 23),(Sparse.frame 122 [(140737488355328, 4, 116836549719408987663909022345550995547367060209801890310760643557013560549927753206602746020085174064496144414337304598700045)] 1 23),(Sparse.frame 123 [(140737488355328, 4, 121154243468926664582061987308116920878705671698438019473920464949567453106467729515773439890050391783748283561375406364426253)] 1 23),(Sparse.frame 124 [(140737488355328, 4, 125471937218444341500214952270682633884885579699607312581166898954196570701382979729720565170253218620022342758973259435728909)] 1 23),(Sparse.frame 125 [(70368744177664, 4, 1013981491937203268893499357662090973374034932649220050700784625884647539821361394993603403682593322220216147447159416291341)] 1 23),(Sparse.frame 126 [(35184372088832, 4, 8185261518400860311066948476459484147767828441056029869444381609396377468925449070182849701312398425661049462612457447437)] 1 23)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  Sparse.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 162 :=
  Sparse.segment view sB001P00000_1 96 hB001P00000_2 [] 66 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10803

namespace NOTTKernel.R10803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10803

namespace NOTTKernel.R10803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10803

namespace NOTTKernel.R10803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB009P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(17592186044416, 4, 35148215903334930053458142942900433533306115832217320482974779480964748020344007858154495520043179065000015740161589261)] 1 19)]
theorem rootB009 : Sparse.beginGate view 19 = some sB009P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB009P00000_1 : Sparse.Jobs := [(Sparse.frame 119 [(35184372088832, 2, 1798336399754173739033174422765407985893563077143568581083149)] 1 23),(Sparse.frame 124 [(70368744177664, 4, 525270395733079217611253142973736538820842018892638752144525559873949157950894495423534607872754423313926062421143346999309)] 1 23),(Sparse.frame 125 [(35184372088832, 4, 4235440522985411274006157551886843531072499126720639193720220606301024137968821186345100197601318381378873678917078810637)] 1 23),(Sparse.frame 126 [(35184372088832, 4, 4367206079306141160424399890831036312670211121162667458729820706367512229500898795648480850881609186769519579869791531021)] 1 23)]
theorem passB009P00000_1 : Sparse.Segment view sB009P00000_0 0 hB009P00000_1 sB009P00000_1 96 :=
  Sparse.segment view sB009P00000_0 0 hB009P00000_1 sB009P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB009P00000_2 : Sparse.Segment view sB009P00000_1 96 hB009P00000_2 [] 120 :=
  Sparse.segment view sB009P00000_1 96 hB009P00000_2 [] 24 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10803

namespace NOTTKernel.R10803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 19 rootB009 (Sparse.join passB009P00000_1 passB009P00000_2)
end NOTTKernel.R10803

namespace NOTTKernel.R10803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10803

namespace NOTTKernel.R10803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB009 passB010)))
end NOTTKernel.R10803

namespace NOTTKernel.R10803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,0,1,3],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10803
