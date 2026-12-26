import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017818256192,[],[[101589131959900000,2,1,2],[21286492052290000,7,5,6],[1952326041203000000000,5,6,7],[1855459475172000,12,4,6],[101589131959900000000,25,7,20,173],[22272820240000000,1,0],[22272820240000000,1,1],[22272820240000000,1,2],[22272820240000000,1,3],[22272820240000000,1,4],[22272820240000000,1,5],[22272820240000000,1,6],[22272820240000000,1,7]]⟩
def wire : List Int := (([8,1,-13087791006681,17,0,0,0,2049600895389,0,0,1,1,1,2047373613365,0,1,0,2227282024,2,1,1,15590974167,0,1,0,2034009921222,3,2,1,13363692143,0,2,2,4454564048,1,4068019842444,5,2,1,4076928970539,0,1,1,-4059110714348,7,3,1,2042919049317] ++ [0,2,5,6102029763666,3,-6088666071522,15,4,1,4522093568456,0,1,7,-9916698076556,21,3,1,2219242213343,0,1,5,5573060271588,23,4,1,185232292121,0,2,21,8136039684888,7,7430747028784,31,5,1,2664406811260,0,2,23,-12395872595695,15,9288433785980,47,5,1,1862141321244,0,1]) ++ ([15,13299761236060,63,6,1,4454564048,0,2,47,11146120543176,31,15959713483272,79,5,1,4599322884427,0,1,15,-386146579855,95,6,1,2741636127231,0,2,79,11146120543176,31,-463375895826,111,6,1,1939370637215,0,2,79,15959713483272,47,-463375895826,127,7,1,81683880019,0,3,111,13003807300372] ++ [95,18619665730484,63,-540605211797,255,8,1,0,0,1,127,653471040152]))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,255],17,255,-13087791006681,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2049600895389,0,7057252158464,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨1,2047373613365,0,9086807515638,[(0, 2227282024)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,255]⟩] [⟨2,15590974167,0,5023242237242,[(0, 2034009921222)],[2,3,7,15,23,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,13363692143,0,5018787673194,[(2, 4454564048),(1, 4068019842444)],[3,7,15,23,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4076928970539,0,17209483508382,[(1, -4059110714348)],[5,7,15,21,23,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2042919049317,0,11107453744716,[(5, 6102029763666),(3, -6088666071522)],[7,15,23,31,47,63,79,95,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,4522093568456,0,24558747607591,[(7, -9916698076556)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2219242213343,0,11812746400820,[(5, 5573060271588)],[21,23,31,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,185232292121,0,3676706715932,[(21, 8136039684888),(7, 7430747028784)],[23,31,63,95,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2664406811260,0,16072579311627,[(23, -12395872595695),(15, 9288433785980)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1862141321244,0,11258986371531,[(15, 13299761236060)],[47,63,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,4454564048,0,112865828355,[(47, 11146120543176),(31, 15959713483272)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4599322884427,0,29616991823796,[(15, -386146579855)],[79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,2741636127231,0,19273136770636,[(79, 11146120543176),(31, -463375895826)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1939370637215,0,13657278340524,[(79, 15959713483272),(47, -463375895826)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,81683880019,0,653471040152,[(111, 13003807300372),(95, 18619665730484),(63, -540605211797)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,0,0,[(127, 653471040152)],[255]⟩])))))).toArray,[1,2,3,5,7,15,21,23,31,47,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(16, 26, 44607095107702),(15, 26, 27616848063750),(14, 6, -60844026172397),(13, 10, -163185961927193),(12, 3, -74195381191240),(11, 10, -7166612825762),(10, 3, -33137657743495),(9, 7, -119185311094699),(8, 4, -24430180618184),(7, 1, -11571614167417),(6, 3, -73036941451675),(5, 3, -43286847222007),(4, 1, -17144674439005),(3, 2, -20066870403624),(2, 1, -11053781085459),(1, 1, -13085563724657),(0, 1, -13087791006681)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,9,[]⟩,⟨2,20,[]⟩,⟨3,8,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,6,[1,2,3]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07614

namespace NOTTKernel.R07614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07614

namespace NOTTKernel.R07614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07614

namespace NOTTKernel.R07614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07614

namespace NOTTKernel.R07614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07614

namespace NOTTKernel.R07614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07614

namespace NOTTKernel.R07614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07614
