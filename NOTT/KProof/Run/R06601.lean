import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,63,23],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001606481551,[],[[880672170890100000,0,1,2],[5665988046160000,7,6,7],[626679486482000000,27,8688],[2008101940000000,1,0],[2008101940000000,1,1],[2008101940000000,1,2],[2008101940000000,1,3],[2008101940000000,1,4],[2008101940000000,1,5],[2008101940000000,1,6],[2008101940000000,1,7]]⟩
def wire : List Int := (([8,6,-8086023481953,18,0,0,0,628285968033,-3760076918892,0,1,1,0,628085157839,-3760076918892,1,0,200810194,2,1,1,628085157839,0,1,0,200810194,3,2,1,627884347645,0,2,2,401620388,1,401620388,5,2,1,627884347645,-3760076918892,1,1,8807123329289,7,3,1,627683537451] ++ [0,2,5,602430582,3,602430582,9,2,1,627884347645,-3760076918892,1,1,401620388,11,3,1,627683537451,0,2,9,602430582,3,602430582,13,3,1,627683537451,-3760076918892,2,9,8807324139483,5,602430582,15,4,1,627482727257,0,3,13,803240776,11,803240776,7,803240776,23,4]) ++ ([1,768310860145,0,1,7,-562509290776,31,5,1,768110049951,0,2,23,1004050970,15,-703136613470,63,6,1,767909239757,0,1,31,1204861164,127,7,1,60281492060,0,1,63,4953394233879,151,5,1,708029368085,0,1,23,301407460300,159,6,1,707828557891,0,2,151,1204861164] ++ [31,361688952360,191,7,1,707627747697,0,2,159,1405671358,63,421970444420,255,8,1,0,0,2,191,5661021981576,127,482251936480]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,127,151,159,191,255],18,255,-8086023481953,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,628285968033,-3760076918892,4735722519993,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,127,151,159,191,255]⟩] [⟨1,628085157839,-3760076918892,4735521709799,[(0, 200810194)],[1,3,5,7,9,11,13,15,23,31,63,127,151,159,191,255]⟩]) (HAppend.hAppend [⟨2,628085157839,0,4735521709799,[(0, 200810194)],[2,3,7,11,15,23,31,63,127,151,159,191,255]⟩] [⟨3,627884347645,0,4735120089411,[(2, 401620388),(1, 401620388)],[3,7,11,15,23,31,63,127,151,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,627884347645,-3760076918892,4735120089411,[(1, 8807123329289)],[5,7,13,15,23,31,63,127,151,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,627683537451,0,4734517658829,[(5, 602430582),(3, 602430582)],[7,15,23,31,63,127,151,159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,627884347645,-3760076918892,4735120089411,[(1, 401620388)],[9,11,13,15,31,63,127,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,627683537451,0,4734517658829,[(9, 602430582),(3, 602430582)],[11,15,31,63,127,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,627683537451,-3760076918892,4734517658829,[(9, 8807324139483),(5, 602430582)],[13,15,31,63,127,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,627482727257,0,4733714418053,[(13, 803240776),(11, 803240776),(7, 803240776)],[15,31,63,127,159,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,768310860145,0,5437855082493,[(7, -562509290776)],[23,31,63,127,151,159,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,768110049951,0,5436851031523,[(23, 1004050970),(15, -703136613470)],[31,63,127,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,767909239757,0,5435646170359,[(31, 1204861164)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,60281492060,0,482251936480,[(63, 4953394233879)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨14,708029368085,0,5663632514098,[(23, 301407460300)],[151,159,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,707828557891,0,5662427652934,[(151, 1204861164),(31, 361688952360)],[159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,707627747697,0,5661021981576,[(159, 1405671358),(63, 421970444420)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(191, 5661021981576),(127, 482251936480)],[255]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,127,151,159,191]⟩
def initial : Sparse.Cells := [(17, 36, 10728769979012),(16, 25, -129592840213096),(15, 14, -73258147279487),(14, 3, -16231039644894),(13, 11, -6508710648572),(12, 11, -60996047221241),(11, 11, -61009300694045),(10, 3, -17135262025794),(9, 8, -38251957913401),(8, 2, -6076347661560),(7, 3, -24254455862367),(6, 1, -11845497970263),(5, 3, -15447734153466),(4, 1, -3038776261362),(3, 2, -16170842102742),(2, 1, -8085822671759),(1, 1, -11845899590651),(0, 1, -11846100400845)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,28,[26,27]⟩,⟨3,12,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,8,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06601

namespace NOTTKernel.R06601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06601

namespace NOTTKernel.R06601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06601

namespace NOTTKernel.R06601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06601

namespace NOTTKernel.R06601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06601

namespace NOTTKernel.R06601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06601

namespace NOTTKernel.R06601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,63,23],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06601
