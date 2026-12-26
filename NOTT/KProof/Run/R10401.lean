import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨42120000000000,421280704427656320,[1,1,1,2,1,3,3,3,6,3,9,6,15,9,24,15,39],[[14467107486975624000000,0,3,4],[3400099807858884000000,0,7,8],[124375945352256000000,7,3,4],[2418363755346708000000,31],[62187972676128000000000,32,8,200,1849,9245,3],[89671586284800000000,1,0],[89671586284800000000,1,1],[89671586284800000000,1,2],[89671586284800000000,1,3],[89671586284800000000,1,4],[89671586284800000000,1,5],[89671586284800000000,1,6],[89671586284800000000,1,7],[89671586284800000000,1,8],[1,34,3,1,108826368990601860000000000],[1,34,5,1,217652737981203720000000000]]⟩
def wire : List Int := (([9,7,-3946372428206,17,0,0,0,297205578415,0,0,1,1,0,296992682911,0,1,0,212895504,2,1,0,296992682911,0,1,0,212895504,3,2,1,296779787407,-2583721960841,2,2,425791008,1,425791008,5,2,1,296779787407,-5167443921681,1,1,425791008,7,3,1,369961101821] ++ [0,2,5,-219543943242,3,-219543943242,15,4,1,1064477520,0,1,7,1475586497204,23,4,1,665037725197,0,1,7,2254429377098,31,5,1,296141100896,0,2,23,1844483121505,15,-1475383116880,47,5,1,851582016,0,1,15,1064477520,63,6,1,295928205392,0,2,47,-1770459740256]) ++ ([31,1277373024,95,6,1,295928205392,0,1,31,1277373024,127,7,1,295715309888,0,2,95,1490268528,63,1490268528,191,7,1,295715309888,0,1,63,1490268528,255,8,1,295502414384,0,2,191,1703164032,127,1703164032,383,8,1,212895504,0,1,127,3171260485029,511,9] ++ [1,0,0,2,383,1916059536,255,2659521729456]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,383,511],17,511,-3946372428206,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,297205578415,0,2150001139754,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,383,511]⟩] (HAppend.hAppend [⟨1,296992682911,0,2149788244250,[(0, 212895504)],[1,3,5,7,15,23,31,47,63,95,127,191,255,383,511]⟩] [⟨2,296992682911,0,2149788244250,[(0, 212895504)],[2,3,7,15,23,31,47,63,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,296779787407,-2583721960841,2149362453242,[(2, 425791008),(1, 425791008)],[3,7,15,23,31,47,63,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,296779787407,-5167443921681,2149362453242,[(1, 425791008)],[5,7,15,23,31,47,63,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,369961101821,0,2368906396484,[(5, -219543943242),(3, -219543943242)],[7,15,23,31,47,63,95,127,191,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,1064477520,0,893319899280,[(7, 1475586497204)],[15,31,47,63,95,127,191,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,665037725197,0,4508475656545,[(7, 2254429377098)],[23,31,63,95,127,191,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,296141100896,0,2663992535040,[(23, 1844483121505),(15, -1475383116880)],[31,63,95,127,191,255,383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,851582016,0,892255421760,[(15, 1064477520)],[47,63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,295928205392,0,2662715162016,[(47, -1770459740256),(31, 1277373024)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,295928205392,0,2662715162016,[(31, 1277373024)],[95,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,295715309888,0,2661224893488,[(95, 1490268528),(63, 1490268528)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,295715309888,0,2661224893488,[(63, 1490268528)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,295502414384,0,2659521729456,[(191, 1703164032),(127, 1703164032)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,212895504,0,1916059536,[(127, 3171260485029)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,0,0,[(383, 1916059536),(255, 2659521729456)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,95,127,191,255,383]⟩
def initial : Sparse.Cells := [(16, 39, 7960116857112),(15, 15, 8840693482569),(14, 24, -64737839025441),(13, 9, -26050501169343),(12, 15, -38728213792866),(11, 6, -12686654234691),(10, 9, -26063913586095),(9, 3, -8065880130636),(8, 6, -12694318472835),(7, 3, -5732544923514),(6, 3, -8069073563196),(5, 3, -12495833054808),(4, 1, -9113177663375),(3, 2, -13058911405070),(2, 1, -3946159532702),(1, 1, -3946159532702),(0, 1, -3946372428206)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,96,[]⟩]
def batchB001 : List Choice := [⟨5,108,[]⟩]
def batchB002 : List Choice := [⟨7,17,[]⟩,⟨15,20,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,6,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10401

namespace NOTTKernel.R10401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10401

namespace NOTTKernel.R10401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10401

namespace NOTTKernel.R10401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10401

namespace NOTTKernel.R10401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10401

namespace NOTTKernel.R10401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 13, 3811580854710599348999136391676824799742232056628059924866017292193502255939689479915791431862926354631629449031128601421021152726928946970368151433578878013625483347019794135808168757034076655143522956208414436732149502390643614924561079691493266253225110291508076872869901315162399505884314668396543779376378470567769156311023306270636213214444615014014737070557092004321182681142225925420638425632588635614571955578487325661978640)] 11 331130024682873948918815115737839621)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 13, 3811580854710599348999136391676824799742232056628059924866017292193502255939689479915791431862926354631629449031128601421021152726928946970368151433578878013625483347019794135808168757034076655143522956208414436732149502390643614924561079691493266253225110291508076872869901315162399505884314668396543779376378470567769156311023306270636213214444615014014737070557092004321182681142225925420638425632588635614571955578487325661978640)] 8 38548608390017639486912535)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 108 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 12 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10401

namespace NOTTKernel.R10401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10401

namespace NOTTKernel.R10401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10401

namespace NOTTKernel.R10401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10401

namespace NOTTKernel.R10401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10401
