import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022745082552,[],[[25277174852360000,7,5,6],[2258965652594000000000,5,6,7],[2472282514764000,12,4,6],[137051717370300000000,25,7,20,173],[28431353190000000,1,0],[28431353190000000,1,1],[28431353190000000,1,2],[28431353190000000,1,3],[28431353190000000,1,4],[28431353190000000,1,5],[28431353190000000,1,6],[28431353190000000,1,7]]⟩
def wire : List Int := (([8,1,-19627447498987,17,0,0,0,2763779429957,0,0,1,1,1,2760936294638,0,1,0,2843135319,2,1,1,2760936294638,0,1,0,2843135319,3,2,1,2758093159319,0,2,2,5686270638,1,5686270638,5,2,1,2758093159319,0,1,1,5686270638,7,3,1,2755250024000] ++ [0,2,5,8529405957,3,8529405957,15,4,1,5639636722231,0,1,7,-11537546792924,23,4,1,280124373917,0,1,7,9900502600332,31,5,1,3164511072148,0,2,23,-14421933491155,15,12375628250415,47,5,1,2480811920721,0,1,15,15794124007550,63,6,1,5686270638,0,2,47,14850753900498]) ++ ([31,18952948809060,79,5,1,6118862281724,0,1,15,-2396127797465,95,6,1,3643736631641,0,2,79,14850753900498,31,-2875353356958,111,6,1,2960037480214,0,2,79,18952948809060,47,-2875353356958,127,7,1,484911830131,0,3,111,17325879550581,95,22111773610570,63,-3354578916451,239,7,1,2475125650083,0,1] ++ [111,3394382810917,255,8,1,0,0,2,239,19801005200664,127,3879294641048]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,239,255],17,255,-19627447498987,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2763779429957,0,14973292454748,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨1,2760936294638,0,14970449319429,[(0, 2843135319)],[1,3,5,7,15,23,31,47,63,79,95,111,127,239,255]⟩] [⟨2,2760936294638,0,14970449319429,[(0, 2843135319)],[2,3,7,15,23,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2758093159319,0,14964763048791,[(2, 5686270638),(1, 5686270638)],[3,7,15,23,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2758093159319,0,14964763048791,[(1, 5686270638)],[5,7,15,23,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2755250024000,0,14956233642834,[(5, 8529405957),(3, 8529405957)],[7,15,23,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5639636722231,0,31169593632645,[(7, -11537546792924)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,280124373917,0,5055731042502,[(7, 9900502600332)],[23,31,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,3164511072148,0,19477664533657,[(23, -14421933491155),(15, 12375628250415)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2480811920721,0,15375469625095,[(15, 15794124007550)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5686270638,0,524715724597,[(47, 14850753900498),(31, 18952948809060)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6118862281724,0,40158123000689,[(15, -2396127797465)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3643736631641,0,25991068251618,[(79, 14850753900498),(31, -2875353356958)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,2960037480214,0,21205174191629,[(79, 18952948809060),(47, -2875353356958)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,484911830131,0,3879294641048,[(111, 17325879550581),(95, 22111773610570),(63, -3354578916451)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨15,2475125650083,0,19801005200664,[(111, 3394382810917)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,0,0,0,[(239, 19801005200664),(127, 3879294641048)],[255]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(16, 30, 89575464239358),(15, 6, -78094541027919),(14, 24, -44239097321859),(13, 6, -98460837893421),(12, 9, -202044428695074),(11, 3, -100632189832386),(10, 9, -16503860283921),(9, 3, -46061434417341),(8, 6, -128712380422434),(7, 3, -29129658260223),(6, 3, -93443806439991),(5, 3, -58831166061219),(4, 1, -19618918093030),(3, 2, -39237836186060),(2, 1, -19624604363668),(1, 1, -19624604363668),(0, 1, -19627447498987)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,5,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨15,0,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07776

namespace NOTTKernel.R07776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07776

namespace NOTTKernel.R07776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07776

namespace NOTTKernel.R07776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07776

namespace NOTTKernel.R07776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07776

namespace NOTTKernel.R07776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07776

namespace NOTTKernel.R07776
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07776
