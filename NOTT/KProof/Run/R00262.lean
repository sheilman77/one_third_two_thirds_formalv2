import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,2,5],0)
def packet : Insertion.Rows.Replay.Packet := ⟨51017894305140000000000,510245881808923858028976300,[1,1,1,2,1,3,1,3,6,1,4,10],[[27812300418002172419867100000000,0,0,1],[10763753791518639254491890000000,0,3,4],[461730500654271867887946000000,4,3,4],[3546867440931013284808965000000000,10,0],[16867217494386000000,24,4,1214711769170000,6827272709332647],[133877515047716057952600000000,1,0],[133877515047716057952600000000,1,1],[133877515047716057952600000000,1,2],[133877515047716057952600000000,1,3],[133877515047716057952600000000,1,4],[1,33,0,1,3546867440931013284808965000000000],[1,34,0,1,95765420905137358689842055000000000],[1,33,1,1,3546867440931013284808965000000000],[1,34,1,0,3546867440931013284808965000000000],[1,33,2,1,3546867440931013284808965000000000],[1,34,2,0,3546867440931013284808965000000000],[1,33,3,1,7093734881862026569617930000000000],[1,34,3,0,3546867440931013284808965000000000],[1,33,5,1,3546867440931013284808965000000000],[1,34,5,0,3546867440931013284808965000000000],[1,33,7,1,10640602322793039854426895000000000],[1,34,7,0,3546867440931013284808965000000000],[1,33,10,1,3546867440931013284808965000000000],[1,34,10,0,3546867440931013284808965000000000],[1,33,11,1,10640602322793039854426895000000000],[1,34,11,0,3546867440931013284808965000000000],[1,33,15,1,21281204645586079708853790000000000],[1,34,15,0,3546867440931013284808965000000000],[1,33,21,1,3546867440931013284808965000000000],[1,34,21,0,3546867440931013284808965000000000],[1,33,23,1,14187469763724053139235860000000000],[1,34,23,0,3546867440931013284808965000000000],[1,33,31,1,35468674409310132848089650000000000],[1,34,31,0,3546867440931013284808965000000000]]⟩
def wire : List Int := ([5,0,-4750912860208,12,0,0,1,402912480826,-1877094737238,0,1,1,1,402650067967,69522027305,1,0,262412859,2,1,1,409238732769,69522027305,1,0,5445153233207,3,2,1,408976319910,69522027305,2,2,524825718,1,-12652503886,5,2,1,408976319910,69522027305,1,1,-12652503886,7,3,1,415302571853] ++ ([69522027305,2,5,-18978755829,3,-18978755829,10,2,1,311884017720,69522027305,1,2,194709430098,11,3,1,311621604861,69522027305,2,10,787238577,3,292064145147,15,4,1,317947856804,69522027305,2,11,-25305007772,7,389418860196,21,3,1,91028463106,69522027305,1,5,3063643266797,23,4,1,97354715049,69522027305,2] ++ [21,-25305007772,7,3381591123601,31,5,1,0,69522027305,2,23,486773575245,15,1589739284020]))
def view : Image := ⟨[0,1,2,3,5,7,10,11,15,21,23,31],12,31,-4750912860208,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,402912480826,-1877094737238,1844108330368,[],[0,1,2,3,5,7,10,11,15,21,23,31]⟩] [⟨1,402650067967,69522027305,1843845917509,[(0, 262412859)],[1,3,5,7,11,15,21,23,31]⟩]) (HAppend.hAppend [⟨2,409238732769,69522027305,1759930944923,[(0, 5445153233207)],[2,3,7,10,11,15,23,31]⟩] [⟨3,408976319910,69522027305,1856498421395,[(2, 524825718),(1, -12652503886)],[3,7,11,15,23,31]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,408976319910,69522027305,1960179388387,[(1, -12652503886)],[5,7,15,21,23,31]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,415302571853,69522027305,1979158144216,[(5, -18978755829),(3, -18978755829)],[7,15,23,31]⟩] (List.replicate 2 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,311884017720,69522027305,1565221514825,[(2, 194709430098)],[10,11,15,31]⟩] [⟨7,311621604861,69522027305,1564434276248,[(10, 787238577),(3, 292064145147)],[11,15,31]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,317947856804,69522027305,1589739284020,[(11, -25305007772),(7, 389418860196)],[15,31]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,91028463106,69522027305,461468567473,[(5, 3063643266797)],[21,23,31]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨10,97354715049,69522027305,486773575245,[(21, -25305007772),(7, 3381591123601)],[23,31]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,0,69522027305,0,[(23, 486773575245),(15, 1589739284020)],[31]⟩])))))).toArray,[0,1,2,3,5,7,10,11,15,21,23]⟩
def initial : Sparse.Cells := [(11, 10, 1320674150985),(10, 4, -190880183427),(9, 1, -1630137657133),(8, 6, -9973975670688),(7, 3, -2386106338635),(6, 1, 958471830402),(5, 3, -8680210889325),(4, 1, -4693780923930),(3, 2, -3929493697908),(2, 1, 763762400304),(1, 1, -4681128420044),(0, 1, -6628007597446)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,95,[1,2,23,24,44,45,46,50,68,69,70,74,82,83,91,92,93,94]⟩]
def batchB001 : List Choice := [⟨1,20,[18,19]⟩,⟨2,0,[]⟩,⟨3,2,[]⟩,⟨5,10,[8,9]⟩,⟨7,2,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[1,2,3]⟩,⟨23,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R00262

namespace NOTTKernel.R00262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00262

namespace NOTTKernel.R00262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00262

namespace NOTTKernel.R00262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00262

namespace NOTTKernel.R00262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00262

namespace NOTTKernel.R00262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00262

namespace NOTTKernel.R00262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R00262

namespace NOTTKernel.R00262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,2,5],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00262
