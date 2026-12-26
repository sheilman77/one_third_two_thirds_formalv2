import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026536676480,[],[[31920682609810000,7,4,5],[34039658695090000,7,5,6],[17053000193150000000,1,7],[1701982934755000000000,5,6,7],[33170845600000000,1,0],[33170845600000000,1,1],[33170845600000000,1,2],[33170845600000000,1,3],[33170845600000000,1,4],[33170845600000000,1,5],[33170845600000000,1,6]]⟩
def wire : List Int := (([8,7,-13888596432934,16,0,0,0,1728519611233,0,0,1,1,0,1725202526673,0,1,0,3317084560,2,1,0,1725202526673,0,1,0,3317084560,3,2,1,1721885442113,0,2,2,6634169120,1,6634169120,5,2,1,1721885442113,0,1,1,6634169120,7,3,1,1718568357553] ++ [0,2,5,9951253680,3,9951253680,15,4,1,5056678490882,0,1,7,-13352440533316,31,5,1,1067904579075,0,1,15,19943869559035,47,5,1,3995408080928,0,1,15,5306352049770,63,6,1,6634169121,0,2,47,23932643470842,31,6367622459724,79,5,1,5053361406321,0,1,15,16585422805]) ++ ([95,6,1,1064587494514,0,2,79,23932643470842,31,19902507366,111,6,1,3992090996367,0,2,79,6367622459724,47,19902507366,127,7,1,3317084560,0,3,111,27921417382649,95,7428892869678,63,23219591927,223,7,1,1061270409954,0,1,95,23219591920,255,8,1,0,0,2,223,8490163279632] ++ [127,26536676480]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,223,255],16,255,-13888596432934,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1728519611233,0,13028710261210,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨1,1725202526673,0,13025393176650,[(0, 3317084560)],[1,3,5,7,15,31,47,63,79,95,111,127,223,255]⟩] [⟨2,1725202526673,0,13025393176650,[(0, 3317084560)],[2,3,7,15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1721885442113,0,13018759007530,[(2, 6634169120),(1, 6634169120)],[3,7,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1721885442113,0,13018759007530,[(1, 6634169120)],[5,7,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1718568357553,0,13008807753850,[(5, 9951253680),(3, 9951253680)],[7,15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5056678490882,0,26361248287166,[(7, -13352440533316)],[15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,1067904579075,0,6417378728131,[(15, 19943869559035)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,3995408080928,0,23982399739249,[(15, 5306352049770)],[47,63,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,6634169121,0,49756268407,[(47, 23932643470842),(31, 6367622459724)],[63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5053361406321,0,31388073017000,[(15, 16585422805)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,1064587494514,0,7455429546158,[(79, 23932643470842),(31, 19902507366)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3992090996367,0,27947954059129,[(79, 6367622459724),(47, 19902507366)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3317084560,0,26536676480,[(111, 27921417382649),(95, 7428892869678),(63, 23219591927)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨14,1061270409954,0,8490163279632,[(95, 23219591920)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,0,0,[(223, 8490163279632),(127, 26536676480)],[255]⟩])))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(15, 24, 75752765155512),(14, 6, -31448486321676),(13, 18, 55782611622756),(12, 6, -128195419434345),(11, 6, -31587803873196),(10, 3, -81613647108255),(9, 6, 3324655864773),(8, 3, -65744347227360),(7, 3, -21831794699565),(6, 3, -81663403376670),(5, 3, -41606081776722),(4, 1, -13878645179254),(3, 2, -27757290358508),(2, 1, -13885279348374),(1, 1, -13885279348374),(0, 1, -13888596432934)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10600

namespace NOTTKernel.R10600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10600

namespace NOTTKernel.R10600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10600

namespace NOTTKernel.R10600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10600

namespace NOTTKernel.R10600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10600

namespace NOTTKernel.R10600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10600

namespace NOTTKernel.R10600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10600
