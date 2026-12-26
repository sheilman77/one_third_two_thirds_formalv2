import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,23],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001485056629,[],[[197317606095800000,0,1,2],[338813502549300000,0,2,3],[444632144320300000,0,3,4],[1925796212930000000,1,6],[2121509470000000,1,0],[2121509470000000,1,1],[2121509470000000,1,2],[2121509470000000,1,3],[2121509470000000,1,4],[2121509470000000,1,5]]⟩
def wire : List Int := (([7,2,-4888958940772,25,0,0,0,193852526975,0,0,1,1,0,193640376028,0,1,0,212150947,2,1,1,193640376028,0,1,0,212150947,3,2,1,193428225081,0,2,2,424301894,1,424301894,5,2,1,193428225081,0,1,1,1973600362852,7,3,1,193216074134] ++ ([0,2,5,636452841,3,636452841,9,2,1,193428225081,0,1,1,3388559327387,11,3,1,193216074134,0,2,9,636452841,3,3388771478334,13,3,1,193216074134,0,2,9,1973812513799,5,636452841,15,4,1,193003923187,0,3,13,848603788,11,848603788,7,848603788,18,2] ++ [1,193428225081,0,1,2,4446745745097,19,3,1,193216074134,0,2,18,636452841,3,4446957896044,23,4,1,193003923187,0,2,19,848603788,7,4447170046991,27,4,1,193003923187,0,2,19,3388983629281,11,848603788,31,5,1,192791772240,0,3,27,1060754735,23,1060754735,15,1060754735])) ++ ([37,3,1,193216074134,0,1,5,636452841,39,4,1,193003923187,0,2,37,848603788,7,848603788,45,4,1,193003923187,0,2,37,848603788,13,848603788,47,5,1,192791772240,0,3,45,1060754735,39,1060754735,15,1060754735,55,5,1,192791772240,0,2,39,4447382197938] ++ ([23,1060754735,63,6,1,192579621293,0,3,55,1272905682,47,1272905682,31,1272905682,87,5,1,424301894,0,1,23,962898106465,95,6,1,212150947,0,2,87,1272905682,31,1155477727758,119,6,1,212150947,0,2,87,1272905682,55,1155477727758,127,7,1,0,0,3] ++ [119,1485056629,95,1485056629,63,1348057349051])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,87,95,119,127],25,127,-4888958940772,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,193852526975,0,1160145048592,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,87,95,119,127]⟩] [⟨1,193640376028,0,1159932897645,[(0, 212150947)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,193640376028,0,1159932897645,[(0, 212150947)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend [⟨3,193428225081,0,1159508595751,[(2, 424301894),(1, 424301894)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,193428225081,0,1159508595751,[(1, 1973600362852)],[5,7,13,15,23,31,37,39,45,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,193216074134,0,1158872142910,[(5, 636452841),(3, 636452841)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,193428225081,0,1159508595751,[(1, 3388559327387)],[9,11,13,15,27,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,193216074134,0,1158872142910,[(9, 636452841),(3, 3388771478334)],[11,15,27,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,193216074134,0,1158872142910,[(9, 1973812513799),(5, 636452841)],[13,15,31,45,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,193003923187,0,1158023539122,[(13, 848603788),(11, 848603788),(7, 848603788)],[15,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,193428225081,0,967141125405,[(2, 4446745745097)],[18,19,23,27,31,55,63,87,95,119,127]⟩] [⟨11,193216074134,0,966504672564,[(18, 636452841),(3, 4446957896044)],[19,23,27,31,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,193003923187,0,965656068776,[(19, 848603788),(7, 4447170046991)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,193003923187,0,1158023539122,[(19, 3388983629281),(11, 848603788)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,192791772240,0,1156962784387,[(27, 1060754735),(23, 1060754735),(15, 1060754735)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,193216074134,0,1351239613256,[(5, 636452841)],[37,39,45,47,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,193003923187,0,1350391009468,[(37, 848603788),(7, 848603788)],[39,47,55,63,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨17,193003923187,0,1350391009468,[(37, 848603788),(13, 848603788)],[45,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,192791772240,0,1349330254733,[(45, 1060754735),(39, 1060754735),(15, 1060754735)],[47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,192791772240,0,1156962784387,[(39, 4447382197938),(23, 1060754735)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,192579621293,0,1348057349051,[(55, 1272905682),(47, 1272905682),(31, 1272905682)],[63,127]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,424301894,0,2757962311,[(23, 962898106465)],[87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,212150947,0,1485056629,[(87, 1272905682),(31, 1155477727758)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨23,212150947,0,1485056629,[(87, 1272905682),(55, 1155477727758)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,0,0,0,[(119, 1485056629),(95, 1485056629),(63, 1348057349051)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(24, 87, 36316991162225),(23, 16, 18194859332060),(22, 26, 12300074716655),(21, 6, 5107468771154),(20, 45, -54902895972203),(19, 10, 1524975849234),(18, 15, -40560566533376),(17, 3, -5352849085539),(16, 4, -15600997603292),(15, 1, -2914509974132),(14, 20, -15924586043751),(13, 6, 4346749894755),(12, 6, -669919867636),(11, 3, -1324093775661),(10, 1, -442001044728),(9, 8, -19622631165570),(8, 2, -2440884922771),(7, 3, -4498653028791),(6, 1, -1500187462438),(5, 3, -12689882044312),(4, 1, -2915146426973),(3, 2, -9776644975862),(2, 1, -4888746789825),(1, 1, -4888746789825),(0, 1, -4888958940772)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [102,114,123,129,138]
def batchB000 : List Choice := [⟨2,141,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,64,[25,37,46,52,61]⟩]
def batchB002 : List Choice := [⟨5,96,[40,41,42,48,55,56,66,67,68,85,93]⟩]
def batchB003 : List Choice := [⟨7,36,[17,18,19,27,33]⟩,⟨9,6,[]⟩,⟨11,5,[]⟩,⟨13,11,[]⟩,⟨15,10,[1,7]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]
def batchB013 : List Choice := [⟨37,20,[9,17]⟩,⟨39,7,[4]⟩,⟨45,15,[1,2,6,10,11]⟩,⟨47,6,[1,2]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB013)))⟩
end NOTTKernel.R01961

namespace NOTTKernel.R01961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01961

namespace NOTTKernel.R01961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01961

namespace NOTTKernel.R01961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01961

namespace NOTTKernel.R01961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 239390542556118793151832892966106782229737409944579301848509625264581055363594434103339083298057200415793635969680764099687068075284612553251027367920439289908459105670208727852018135800261459397800055052014515814574014605339681089828556040833963828103135546115762962806706276710903566531430486677497599869605754620650197967765589938108575441967376211476058546942325220787904673487708440793602622230913794027868068061502332757552098891238824249147765616062721767845375015295402423195879531999966060164543664831951984718438581129965507296056201279516415531945002581864099806870390711237622736164483096)] 7 3469393272918444611586)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 6, 1934843859028131601827259325177808925936217269037716975482195191733412956712362980786724137453665037678360731765632974583518156353425013471320195067272945130349490814339096120859227260371948529838448664)] 2 96295),(Sparse.frame 126 [(2251799813685248, 16, 9426999383889904089583967303587553767051736850425208297019539497956098782437037573280623305292199229228026026121888699853370675545435840249829474710538629585067984133584122453359658479480472231958638370925637827205008334399580781383315724966443660634482184148949564305502841675645686223071497633857008915143977738572058840406866622444743142246580303993173483699395193212380697995349023203040758353148340579719664783373227610566454071547262227451038316232917207308686490518419012789829041871635190548038281280477189779437381772666203110522904)] 1 47),(Sparse.frame 127 [(1125899906842624, 18, 239390542556118793151832892966106782229737409944579301848509625264581055363594434103339083298057200415793635969680764099687068075284612553251027367920439289908459105670208727852018135800261459397800055052014515814574014605339681089828556040833963828103135546115762962806706276710903566531430486677497599869605754620650197967765589938108575441967376211476058546942325220787904673487708440793602622230913794027868068061502332757552098891238824249147765616062721767845375015295402423195879531999966060164543664831951984718438581129965507296056201279516415531945002581864099806870390711237622736164483096)] 5 827167814473735)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 141 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 45 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01961

namespace NOTTKernel.R01961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R01961

namespace NOTTKernel.R01961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01961

namespace NOTTKernel.R01961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01961

namespace NOTTKernel.R01961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01961

namespace NOTTKernel.R01961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01961

namespace NOTTKernel.R01961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB013)))
end NOTTKernel.R01961

namespace NOTTKernel.R01961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,23],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01961
