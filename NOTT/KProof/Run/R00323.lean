import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,3],0)
def packet : Insertion.Rows.Replay.Packet := ⟨102035788610280000000000,1020487075087135905154340400,[1,1,1,2,1,3,3,2,5,8],[[57293509876673151141579624000000,0,0,1],[22929151576130496255735288000000,0,3,4],[6503757863062463720316240000000000,10,0],[29658106822848000000,24,4,1214711769170000,6827272709332647],[258377968671810308680800000000,1,0],[258377968671810308680800000000,1,1],[258377968671810308680800000000,1,2],[258377968671810308680800000000,1,3],[258377968671810308680800000000,1,4],[1,33,0,1,6503757863062463720316240000000000],[1,34,0,1,175601462302686520448538480000000000],[1,33,1,1,6503757863062463720316240000000000],[1,34,1,0,6503757863062463720316240000000000],[1,33,2,1,6503757863062463720316240000000000],[1,34,2,0,6503757863062463720316240000000000],[1,33,3,1,13007515726124927440632480000000000],[1,34,3,0,6503757863062463720316240000000000],[1,33,5,1,6503757863062463720316240000000000],[1,34,5,0,6503757863062463720316240000000000],[1,33,7,1,19511273589187391160948720000000000],[1,34,7,0,6503757863062463720316240000000000],[1,33,15,1,19511273589187391160948720000000000],[1,34,15,0,6503757863062463720316240000000000],[1,33,19,1,13007515726124927440632480000000000],[1,34,19,0,6503757863062463720316240000000000],[1,33,23,1,32518789315312318601581200000000000],[1,34,23,0,6503757863062463720316240000000000],[1,33,31,1,52030062904499709762529920000000000],[1,34,31,0,6503757863062463720316240000000000]]⟩
def wire : List Int := ([5,0,-4613579960462,10,0,0,1,354338814702,-1720979125995,0,1,1,1,354085591816,63739967629,1,0,253222886,2,1,1,354085591816,63739967629,1,0,5615293852944,3,2,1,353832368930,63739967629,2,2,506445772,1,506445772,5,2,1,353832368930,63739967629,1,1,506445772,7,3,1,353579146044] ++ [63739967629,2,5,759668658,3,759668658,15,4,1,353325923158,63739967629,1,7,1012891544,19,3,1,506445772,63739967629,1,3,3307145345520,23,4,1,253222886,63739967629,2,19,1012891544,7,3660471268678,31,5,1,0,63739967629,2,23,1266114430,15,1766629615790])
def view : Image := ⟨[0,1,2,3,5,7,15,19,23,31],10,31,-4613579960462,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,354338814702,-1720979125995,1769161844650,[],[0,1,2,3,5,7,15,19,23,31]⟩] [⟨1,354085591816,63739967629,1768908621764,[(0, 253222886)],[1,3,5,7,15,19,23,31]⟩]) (HAppend.hAppend [⟨2,354085591816,63739967629,1768908621764,[(0, 5615293852944)],[2,3,7,15,19,23,31]⟩] [⟨3,353832368930,63739967629,1768402175992,[(2, 506445772),(1, 506445772)],[3,7,15,19,23,31]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,353832368930,63739967629,1768402175992,[(1, 506445772)],[5,7,15,23,31]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,353579146044,63739967629,1767642507334,[(5, 759668658),(3, 759668658)],[7,15,23,31]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,353325923158,63739967629,1766629615790,[(7, 1012891544)],[15,31]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,506445772,63739967629,2279005974,[(3, 3307145345520)],[19,23,31]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,253222886,63739967629,1266114430,[(19, 1012891544),(7, 3660471268678)],[23,31]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,0,63739967629,0,[(23, 1266114430),(15, 1766629615790)],[31]⟩]))))).toArray,[0,1,2,3,5,7,15,19,23]⟩
def initial : Sparse.Cells := [(9, 8, 3364025683036),(8, 5, 6084688925377),(7, 2, 3131170672748),(6, 3, -8026882661861),(5, 3, -8029921336493),(4, 1, -4549080324175),(3, 2, -3483120018292),(2, 1, 1065453860111),(1, 1, -4549586769947),(0, 1, -6334559086457)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,24,26,27,37,45,49,55,60,61,63,64,65,75,86,87,93]
def hB000P00000_2 : List Nat := [99,100,105,106,113,114,117,120,121,126,127]
def batchB000 : List Choice := [⟨0,128,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨1,44,[1,2,12,23,24,30,36,37,42,43]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,14,[1,7,12,13]⟩,⟨7,3,[2]⟩,⟨15,2,[1]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R00323

namespace NOTTKernel.R00323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00323

namespace NOTTKernel.R00323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00323

namespace NOTTKernel.R00323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00323

namespace NOTTKernel.R00323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 10, 1025257199048759255949227700029147900151814243325232819637017456712902903314420889056871162746074092436697712886091352795751850041232877234038658318961534625852897621585457914151826119498589915242471743965333544609723398427277547444086557214498633812109528265609024238570422631953130806460249256806842882609022959625)] 7 1107056933988414261248)]
theorem rootB000 : Sparse.beginGate view 0 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(281474976710656, 5, 1413856876495489064055330860322612408049373206110810915956334851485154377905585622808983296963123564616274640693650882690670864127625891224986398125820216262665)] 1 15),(Sparse.frame 125 [(562949953421312, 5, 8594830624811154987191662012707022758422752234931393211626488775099130974138091824689018329562366888658199478376272627298130277439661215463257842704689357445660681)] 2 30727),(Sparse.frame 126 [(281474976710656, 8, 32321573542674053963443424715409218882865747529027201500453838329684777450074332182784631568872036773594846395040372882319318963421270878622592229461084378391704359565079820812860438768448505094816359037201570913603041691502333944705121537611510565292318729)] 2 30727),(Sparse.frame 127 [(140737488355328, 10, 1025257199048759255949227700029147900151814243325232819637017456712902903314420889056871162746074092436697712886091352795751850041232877234038658318961534625852897621585457914151826119498589915242471743965333544609723398427277547444086557214498633812109528265609024238570422631953130806460249256806842882609022959625)] 5 263942941186050)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 128 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 32 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00323

namespace NOTTKernel.R00323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 0 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00323

namespace NOTTKernel.R00323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00323

namespace NOTTKernel.R00323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R00323

namespace NOTTKernel.R00323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,3],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00323
