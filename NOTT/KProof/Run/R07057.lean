import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000526357104,[],[[884910135983100000,0,0,1],[22655984348200000,0,4,5],[62488805928200000,0,6,7],[14972536870250000000,25,7,20,173],[657946380000000,1,0],[657946380000000,1,1],[657946380000000,1,2],[657946380000000,1,3],[657946380000000,1,4],[657946380000000,1,5],[657946380000000,1,6],[657946380000000,1,7]]⟩
def wire : List Int := (([8,1,-5830406630112,19,0,0,0,299977094509,0,0,1,1,1,299911299871,0,1,0,65794638,2,1,1,299911299871,0,1,0,8849167154469,3,2,1,299845505233,0,2,2,131589276,1,131589276,5,2,1,299845505233,0,1,1,131589276,7,3,1,299779710595] ++ [0,2,5,197383914,3,197383914,11,3,1,299779710595,0,1,3,197383914,15,4,1,299713915957,0,2,11,263178552,7,263178552,21,3,1,299779710595,0,1,5,197383914,23,4,1,299713915957,0,2,21,263178552,7,263178552,31,5,1,299648121319,0,2]) ++ ([23,328973190,15,328973190,43,4,1,299713915957,0,1,11,226823022034,47,5,1,299648121319,0,2,43,328973190,15,226888816672,63,6,1,299582326681,0,2,47,394767828,31,394767828,95,6,1,299582326681,0,1,31,394767828,127,7,1,299516532043,0,2,95,460562466] ++ [63,460562466,175,6,1,131589276,0,1,47,2421987251540,191,7,1,65794638,0,2,175,460562466,63,2721503783583,255,8,1,0,0,2,191,526357104,127,2396132256344]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,175,191,255],19,255,-5830406630112,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,299977094509,0,2397974506208,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,175,191,255]⟩] [⟨1,299911299871,0,2397908711570,[(0, 65794638)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,299911299871,0,2397908711570,[(0, 8849167154469)],[2,3,7,11,15,23,31,43,47,63,95,127,175,191,255]⟩] [⟨3,299845505233,0,2397777122294,[(2, 131589276),(1, 131589276)],[3,7,11,15,23,31,43,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,299845505233,0,2397777122294,[(1, 131589276)],[5,7,15,21,23,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,299779710595,0,2397579738380,[(5, 197383914),(3, 197383914)],[7,15,23,31,47,63,95,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,299779710595,0,2397579738380,[(3, 197383914)],[11,15,31,43,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,299713915957,0,2397316559828,[(11, 263178552),(7, 263178552)],[15,31,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,299779710595,0,2397579738380,[(5, 197383914)],[21,23,31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,299713915957,0,2397316559828,[(21, 263178552),(7, 263178552)],[23,31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,299648121319,0,2396987586638,[(23, 328973190),(15, 328973190)],[31,63,95,127,191,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,299713915957,0,2397316559828,[(11, 226823022034)],[43,47,63,127,175,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,299648121319,0,2396987586638,[(43, 328973190),(15, 226888816672)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,299582326681,0,2396592818810,[(47, 394767828),(31, 394767828)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,299582326681,0,2396592818810,[(31, 394767828)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,299516532043,0,2396132256344,[(95, 460562466),(63, 460562466)],[127,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,131589276,0,986919570,[(47, 2421987251540)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,65794638,0,526357104,[(175, 460562466),(63, 2721503783583)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(191, 526357104),(127, 2396132256344)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,175,191]⟩
def initial : Sparse.Cells := [(18, 48, 4673742484024),(17, 23, 9244608225379),(16, 7, 4281195770853),(15, 25, -64486278363347),(14, 9, -25913920404933),(13, 16, -38583872020064),(12, 7, -12672714989927),(11, 2, -2357276320669),(10, 9, -25917473315385),(9, 4, -14469893375097),(8, 1, -5830011862284),(7, 5, -11450540698998),(6, 2, -2810922364737),(5, 3, -8640934227021),(4, 1, -5830209246198),(3, 2, -2811317132565),(2, 1, 3018760524357),(1, 1, -5830340835474),(0, 1, -5830406630112)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,116,[]⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,54,[]⟩,⟨7,5,[]⟩,⟨11,0,[]⟩,⟨15,3,[]⟩,⟨21,15,[]⟩,⟨23,5,[]⟩,⟨31,2,[]⟩]
def batchB010 : List Choice := [⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB010))⟩
end NOTTKernel.R07057

namespace NOTTKernel.R07057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07057

namespace NOTTKernel.R07057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07057

namespace NOTTKernel.R07057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07057

namespace NOTTKernel.R07057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 17, 108615271883525890171780184560531600214722448576303574647916804056362364221611560757321577417223695642310689097696761703249665334497261099389827221287542454334748184428206030765367850456481190997134910665935718223873089823854828379101699225976748256604651008852059270852688178894988092908433605388129973491141717276012743501173773681967538917628901132690681517801935749581197350952323488601139173599142196290183795443999760139981828964956941679657752858837102688912201450056058050630497946996596262040967435904795091334210452893682627638308433118847709122081286709266)] 14 1416614716848178617024584073423739260051134465)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 17, 108615271883525890171780184560531600214722448576303574647916804056362364221611560757321577417223695642310689097696761703249665334497261099389827221287542454334748184428206030765367850456481190997134910665935718223873089823854828379101699225976748256604651008852059270852688178894988092908433605388129973491141717276012743501173773681967538917628901132690681517801935749581197350952323488601139173599142196290183795443999760139981828964956941679657752858837102688912201450056058050630497946996596262040967435904795091334210452893682627638308433118847709122081286709266)] 9 39318956891692364214579537935)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 116 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 20 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07057

namespace NOTTKernel.R07057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07057

namespace NOTTKernel.R07057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07057

namespace NOTTKernel.R07057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07057

namespace NOTTKernel.R07057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB010))
end NOTTKernel.R07057

namespace NOTTKernel.R07057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07057
