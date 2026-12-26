import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1285200000000000,12853349115452017200,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,9,25,9,34],[[403464555521002080000000,0,5,6],[278655972955249680000000,15],[4578438955628664000000000,1,7],[1686394316628000000000,1,0],[1686394316628000000000,1,1],[1686394316628000000000,1,2],[1686394316628000000000,1,3],[1686394316628000000000,1,4],[1686394316628000000000,1,5],[1686394316628000000000,1,6],[1,33,5,0,8359679188657490400000000000],[1,34,5,1,8359679188657490400000000000],[1,33,7,0,8359679188657490400000000000],[1,34,7,1,2786559729552496800000000000],[1,33,15,0,8359679188657490400000000000],[1,34,15,1,1671935837731498080000000000],[1,33,21,0,8359679188657490400000000000],[1,34,21,1,8359679188657490400000000000],[1,33,23,0,16719358377314980800000000000],[1,34,23,1,4179839594328745200000000000],[1,33,31,0,25079037565972471200000000000],[1,34,31,1,2786559729552496800000000000],[1,33,47,0,8359679188657490400000000000],[1,34,47,1,1194239884093927200000000000],[1,33,63,0,33438716754629961600000000000],[1,34,63,1,2089919797164372600000000000],[1,33,95,0,25079037565972471200000000000],[1,34,95,1,2786559729552496800000000000],[1,33,127,0,58517754320602432800000000000],[1,34,127,1,2340710172824097312000000000],[1,33,223,0,25079037565972471200000000000],[1,34,223,1,2786559729552496800000000000],[1,33,255,0,83596791886574904000000000000],[1,34,255,1,2458729173134556000000000000]]⟩
def wire : List Int := (([8,7,-2223527972630,18,0,0,0,357161820405,0,0,1,1,0,357030603916,0,1,0,131216489,2,1,0,357030603916,0,1,0,131216489,3,2,1,356899387427,0,2,2,262432978,1,262432978,5,2,1,356899387427,-6504574532102,1,1,262432978,7,3,1,356768170938] ++ [-2168191510701,2,5,393649467,3,393649467,11,3,1,356768170938,0,1,3,393649467,15,4,1,356636954449,-1300914906421,2,11,524865956,7,524865956,21,3,1,356768170938,-6504574532102,1,5,393649467,23,4,1,356636954449,-3252287266051,2,21,524865956,7,524865956,31,5,1,356505737960,-2168191510701,2]) ++ ([23,656082445,15,656082445,43,4,1,356636954449,0,1,11,524865956,47,5,1,356505737960,-929224933158,2,43,656082445,15,656082445,63,6,1,356374521471,-1626143633026,2,47,787298934,31,787298934,95,6,1,356374521471,-2168191510701,1,31,3140100678338,127,7,1,356243304982,-1821280868989,2,95,918515423] ++ [63,918515423,223,7,1,131216489,-2168191510701,1,95,2493703134874,255,8,1,0,-1913110156501,2,223,1049731912,127,2849946439856]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,223,255],18,255,-2223527972630,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,357161820405,0,2853620501548,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,223,255]⟩] [⟨1,357030603916,0,2853489285059,[(0, 131216489)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,357030603916,0,2853489285059,[(0, 131216489)],[2,3,7,11,15,23,31,43,47,63,95,127,223,255]⟩] [⟨3,356899387427,0,2853226852081,[(2, 262432978),(1, 262432978)],[3,7,11,15,23,31,43,47,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,356899387427,-6504574532102,2853226852081,[(1, 262432978)],[5,7,15,21,23,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,356768170938,-2168191510701,2852833202614,[(5, 393649467),(3, 393649467)],[7,15,23,31,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,356768170938,0,2852833202614,[(3, 393649467)],[11,15,31,43,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,356636954449,-1300914906421,2852308336658,[(11, 524865956),(7, 524865956)],[15,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,356768170938,-6504574532102,2852833202614,[(5, 393649467)],[21,23,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,356636954449,-3252287266051,2852308336658,[(21, 524865956),(7, 524865956)],[23,31,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,356505737960,-2168191510701,2851652254213,[(23, 656082445),(15, 656082445)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,356636954449,0,2852308336658,[(11, 524865956)],[43,47,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,356505737960,-929224933158,2851652254213,[(43, 656082445),(15, 656082445)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,356374521471,-1626143633026,2850864955279,[(47, 787298934),(31, 787298934)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,356374521471,-2168191510701,2494752866786,[(31, 3140100678338)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,356243304982,-1821280868989,2849946439856,[(95, 918515423),(63, 918515423)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨16,131216489,-2168191510701,1049731912,[(95, 2493703134874)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,-1913110156501,0,[(223, 1049731912),(127, 2849946439856)],[255]⟩])))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,95,127,223]⟩
def initial : Sparse.Cells := [(17, 34, 9680032695013),(16, 9, 11196473194944),(15, 25, -72774549083539),(14, 9, -11246855018922),(13, 16, -61550656950192),(12, 7, -22055492609171),(11, 2, -4444431615480),(10, 9, -39507761123964),(9, 4, -21898012295164),(8, 1, -8727315205798),(7, 5, -17615653570805),(6, 2, -4445481347392),(5, 3, -13172796553191),(4, 1, -8727708855265),(3, 2, -4446268646326),(2, 1, -2223396756141),(1, 1, -2223396756141),(0, 1, -2223527972630)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,9,[]⟩]
def hB001P00000_1 : List Nat := [1,81,85]
def hB001P00000_2 : List Nat := [136,140]
def batchB001 : List Choice := [⟨5,144,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨7,21,[]⟩,⟨11,6,[]⟩,⟨15,4,[]⟩,⟨21,22,[]⟩,⟨23,8,[]⟩,⟨31,2,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R08955

namespace NOTTKernel.R08955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08955

namespace NOTTKernel.R08955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08955

namespace NOTTKernel.R08955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08955

namespace NOTTKernel.R08955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08955

namespace NOTTKernel.R08955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 12, 1393965077691319710974037512942641047095071509886614363162605910123175217339638159539428238976285959802254102280736403198052433913087859002442570890225182640588282604811655596523156571875637439186463561263062748443184656679189383907304439179482224545232677613954915657547752187565063845208834494354164670053807796149795134476557980895333270732523898108064883261190874753978572801515907660370951315473)] 10 80525223714185529425139972716549)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 10, 26814872824048239681098638685291824002023773938392712764864172087285114951126513292062004951206270746254346403044157939122761131064377434110768586193334316993886711480302292076141516779957634661376775104225490129103624467633064208189686594055827693576406701357300477242108213458615287384812952633229329)] 1 63),(Sparse.frame 126 [(2251799813685248, 10, 18485934516781816456562058188055494403520784423878036594247565402242108728765177778622379737235323524947561161100267765192736539504747033179207910952746327313949591264958632515094046939731752292768722804769370983889639228386068705574314674946048527479368201215928415083034036952855905572770977372049875880741560765573421222061463857725457)] 5 1108711577794575),(Sparse.frame 127 [(1125899906842624, 12, 1393965077691319710974037512942641047095071509886614363162605910123175217339638159539428238976285959802254102280736403198052433913087859002442570890225182640588282604811655596523156571875637439186463561263062748443184656679189383907304439179482224545232677613954915657547752187565063845208834494354164670053807796149795134476557980895333270732523898108064883261190874753978572801515907660370951315473)] 8 19198709419771559101376527)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 144 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 48 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08955

namespace NOTTKernel.R08955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R08955

namespace NOTTKernel.R08955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08955

namespace NOTTKernel.R08955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R08955

namespace NOTTKernel.R08955
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08955
