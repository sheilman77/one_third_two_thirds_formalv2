import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,15,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨2151864000000000,21714263999999804376,[1,1,1,2,1,3,3,3,6,3,9,9,3,9,6,24,33,24,57],[[91195453905537627360000,8,6,7],[2002723693611899544000000000,5,7,8],[5733477655406424000000000,9,0,1],[35584108484709315960000000,32,8,200,1849,9245,3],[217359999999782640000000,1,0],[217359999999782640000000,1,1],[217359999999782640000000,1,2],[217359999999782640000000,1,3],[217359999999782640000000,1,4],[217359999999782640000000,1,5],[217359999999782640000000,1,6],[217359999999782640000000,1,7],[217359999999782640000000,1,8],[1,34,0,0,573347765540642400000000000],[1,34,2,1,3279549218892474528000000000]]⟩
def wire : List Int := (([9,7,-26225241911537,19,0,0,0,3398191380562,266442379974,0,1,1,0,3388090370461,0,1,0,10101010101,2,1,0,3388090370461,-1524050413452,1,0,10101010101,3,2,1,3377989360360,0,2,2,20202020202,1,20202020202,5,2,1,3377989360360,0,1,1,20202020202,7,3,1,3367888350259] ++ [0,2,5,30303030303,3,30303030303,15,4,1,4288479843779,0,1,7,-3682365974080,23,4,1,3357787340158,0,1,7,40404040404,31,5,1,4278378833678,0,2,23,-4602957467600,15,50505050505,47,5,1,4278378833678,0,1,15,50505050505,63,6,1,4268277823577,0,2,47,60606060606]) ++ ([31,60606060606,127,7,1,20202020202,0,1,63,29736530623625,143,5,1,6654968619710,0,1,15,-11832443879655,159,6,1,6644867609609,0,2,143,60606060606,31,-14198932655586,175,6,1,6644867609609,0,2,143,60606060606,47,-14198932655586,191,7,1,6634766599508,0,3,175,70707070707,159,70707070707] ++ [63,-16565421431517,255,8,1,2386690796133,0,2,191,33984606427000,127,-18931910207448,447,8,1,4248075803375,0,1,191,19093526369064,511,9,1,0,0,2,447,38232682230375,255,21480217165197]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,447,511],19,511,-26225241911537,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3398191380562,266442379974,27843496275390,[],[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,447,511]⟩] [⟨1,3388090370461,0,27833395265289,[(0, 10101010101)],[1,3,5,7,15,23,31,47,63,127,143,159,175,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,3388090370461,-1524050413452,27833395265289,[(0, 10101010101)],[2,3,7,15,23,31,47,63,127,143,159,175,191,255,447,511]⟩] [⟨3,3377989360360,0,27813193245087,[(2, 20202020202),(1, 20202020202)],[3,7,15,23,31,47,63,127,143,159,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3377989360360,0,27813193245087,[(1, 20202020202)],[5,7,15,23,31,47,63,127,143,159,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3367888350259,0,27782890214784,[(5, 30303030303),(3, 30303030303)],[7,15,23,31,47,63,127,143,159,175,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4288479843779,0,32395948692485,[(7, -3682365974080)],[15,31,47,63,127,143,159,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3357787340158,0,27742486174380,[(7, 40404040404)],[23,31,63,127,159,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4278378833678,0,32345443641980,[(23, -4602957467600),(15, 50505050505)],[31,63,127,159,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,4278378833678,0,32345443641980,[(15, 50505050505)],[47,63,127,175,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4268277823577,0,32284837581374,[(47, 60606060606),(31, 60606060606)],[63,127,191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,20202020202,0,2548306957749,[(63, 29736530623625)],[127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6654968619710,0,55596136723510,[(15, -11832443879655)],[143,159,175,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,6644867609609,0,55535530662904,[(143, 60606060606),(31, -14198932655586)],[159,191,255,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6644867609609,0,55535530662904,[(143, 60606060606),(47, -14198932655586)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,6634766599508,0,55464823592197,[(175, 70707070707),(159, 70707070707),(63, -16565421431517)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2386690796133,0,21480217165197,[(191, 33984606427000),(127, -18931910207448)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨17,4248075803375,0,38232682230375,[(191, 19093526369064)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 38232682230375),(255, 21480217165197)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,143,159,175,191,255,447]⟩
def initial : Sparse.Cells := [(18, 57, 593318694885543),(17, 24, -608662628147526),(16, 33, -424450216947432),(15, 24, -1066907261005062),(14, 6, -256842807222456),(13, 9, -391621173023595),(12, 3, -125038337113998),(11, 9, -2786318323338),(10, 9, -270415093935963),(9, 3, -89389490323518),(8, 6, -181571058157899),(7, 3, -78372695431581),(6, 3, -89541005475033),(5, 3, -78493907552793),(4, 1, -26194938881234),(3, 2, -52389877762468),(2, 1, -27739191314888),(1, 1, -26215140901436),(0, 1, -25958799531563)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10454

namespace NOTTKernel.R10454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10454

namespace NOTTKernel.R10454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10454

namespace NOTTKernel.R10454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10454

namespace NOTTKernel.R10454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10454

namespace NOTTKernel.R10454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10454

namespace NOTTKernel.R10454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,15,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10454
