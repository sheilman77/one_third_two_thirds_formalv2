import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,31,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056725880544,[],[[50000000000000000,7,6,7],[1349528409091000000000,5,7,8],[18252357954545000000,32,8,200,1849,9245,3],[63028756160000000,1,0],[63028756160000000,1,1],[63028756160000000,1,2],[63028756160000000,1,3],[63028756160000000,1,4],[63028756160000000,1,5],[63028756160000000,1,6],[63028756160000000,1,7],[63028756160000000,1,8]]⟩
def wire : List Int := ([9,7,-32443636468271,16,0,0,0,3707197471453,0,0,1,1,0,3700894595837,0,1,0,6302875616,2,1,0,3700894595837,0,1,0,6302875616,3,2,1,3694591720221,0,2,2,12605751232,1,12605751232,5,2,1,3694591720221,0,1,1,12605751232,7,3,1,3688288844605] ++ ([0,2,5,18908626848,3,18908626848,15,4,1,3681985968989,0,1,7,25211502464,23,4,1,3681985968989,0,1,7,25211502464,31,5,1,6267961502464,0,2,23,-12929877667375,15,-12929877667375,47,5,1,3675683093373,0,1,15,31514378080,63,6,1,6261658626848,0,2,47,-15515853200850] ++ [31,37817253696,127,7,1,12605751232,0,1,63,43743370129312,159,6,1,8562601808666,0,1,31,-13767841837212,191,7,1,8556298933050,0,2,159,44120129312,63,-16062482143414,255,8,1,2307246057434,0,2,191,49992423004928,127,-18357122449616,511,9,1,0,0,1,255,20765214516906]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,511],16,511,-32443636468271,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3707197471453,0,30730152129992,[],[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,511]⟩] (HAppend.hAppend [⟨1,3700894595837,0,30723849254376,[(0, 6302875616)],[1,3,5,7,15,23,31,47,63,127,159,191,255,511]⟩] [⟨2,3700894595837,0,30723849254376,[(0, 6302875616)],[2,3,7,15,23,31,47,63,127,159,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3694591720221,0,30711243503144,[(2, 12605751232),(1, 12605751232)],[3,7,15,23,31,47,63,127,159,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3694591720221,0,30711243503144,[(1, 12605751232)],[5,7,15,23,31,47,63,127,159,191,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3688288844605,0,30692334876296,[(5, 18908626848),(3, 18908626848)],[7,15,23,31,47,63,127,159,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3681985968989,0,30667123373832,[(7, 25211502464)],[15,31,47,63,127,159,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3681985968989,0,33259401782923,[(7, 25211502464)],[23,31,63,127,159,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6267961502464,0,46189279450298,[(23, -12929877667375),(15, -12929877667375)],[31,63,127,159,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,3675683093373,0,30635608995752,[(15, 31514378080)],[47,63,127,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6261658626848,0,46151462196602,[(47, -15515853200850),(31, 37817253696)],[63,127,191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,12605751232,0,2408092067290,[(63, 43743370129312)],[127,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,8562601808666,0,70801757651146,[(31, -13767841837212)],[159,191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,8556298933050,0,70757637521834,[(159, 44120129312),(63, -16062482143414)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,2307246057434,0,20765214516906,[(191, 49992423004928),(127, -18357122449616)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨15,0,0,0,[(255, 20765214516906)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,127,159,191,255]⟩
def initial : Sparse.Cells := [(15, 24, 147498444063120),(14, 24, -350866704342624),(13, 15, -913998430174425),(12, 6, -354469963300188),(11, 9, -21540517195575),(10, 9, -415230848359383),(9, 3, -97047280002093),(8, 6, -271862912276916),(7, 3, -97141823136333),(6, 3, -97141823136333),(5, 3, -97217457643725),(4, 1, -32424727841423),(3, 2, -64849455682846),(2, 1, -32437333592655),(1, 1, -32437333592655),(0, 1, -32443636468271)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10468

namespace NOTTKernel.R10468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10468

namespace NOTTKernel.R10468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10468

namespace NOTTKernel.R10468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10468

namespace NOTTKernel.R10468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10468

namespace NOTTKernel.R10468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10468

namespace NOTTKernel.R10468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,31,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10468
