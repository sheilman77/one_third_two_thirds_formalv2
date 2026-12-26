import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10705
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,63,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047130853086,[],[[50000000000000000,8,5,6],[2045454545455000000000,5,6,8],[14772727272725000000,32,8,200,1849,9245,3],[52367614540000000,1,0],[52367614540000000,1,1],[52367614540000000,1,2],[52367614540000000,1,3],[52367614540000000,1,4],[52367614540000000,1,5],[52367614540000000,1,6],[52367614540000000,1,7],[52367614540000000,1,8]]⟩
def wire : List Int := ([9,7,-21799524962943,16,0,0,0,3001676307631,0,0,1,1,0,2996439546177,0,1,0,5236761454,2,1,0,2996439546177,0,1,0,5236761454,3,2,1,2991202784723,0,2,2,10473522908,1,10473522908,5,2,1,2991202784723,0,1,1,10473522908,7,3,1,2985966023269] ++ ([0,2,5,15710284362,3,15710284362,15,4,1,5026183807270,0,1,7,-8160871136004,31,5,1,5020947045816,0,1,15,26183807270,63,6,1,15710284362,0,1,31,30031420568724,79,5,1,5930037954906,0,1,15,-4519270738180,95,6,1,5924801193452,0,2,79,31420568724,31,-5423124885816] ++ [127,7,1,919564431998,0,2,95,35036657330178,63,-6326979033452,191,7,1,10473522908,0,1,63,36657330178,255,8,1,914327670544,0,2,191,-7230833181088,127,41894091632,383,8,1,5236761454,0,1,127,7314621364352,511,9,1,0,0,2,383,47130853086,255,8228949034896]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,191,255,383,511],16,511,-21799524962943,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3001676307631,0,22962926992700,[],[0,1,2,3,5,7,15,31,63,79,95,127,191,255,383,511]⟩] (HAppend.hAppend [⟨1,2996439546177,0,22957690231246,[(0, 5236761454)],[1,3,5,7,15,31,63,79,95,127,191,255,383,511]⟩] [⟨2,2996439546177,0,22957690231246,[(0, 5236761454)],[2,3,7,15,31,63,79,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2991202784723,0,22947216708338,[(2, 10473522908),(1, 10473522908)],[3,7,15,31,63,79,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2991202784723,0,22947216708338,[(1, 10473522908)],[5,7,15,31,63,79,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2985966023269,0,22931506423976,[(5, 15710284362),(3, 15710284362)],[7,15,31,63,79,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5026183807270,0,31092377559980,[(7, -8160871136004)],[15,31,63,79,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5020947045816,0,31066193752710,[(15, 26183807270)],[31,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,15710284362,0,1034773183986,[(31, 30031420568724)],[63,127,191,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,5930037954906,0,42429830116340,[(15, -4519270738180)],[79,95,127,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5924801193452,0,42398409547616,[(79, 31420568724),(31, -5423124885816)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,919564431998,0,7361752217438,[(95, 35036657330178),(63, -6326979033452)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,10473522908,0,998115853808,[(63, 36657330178)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,914327670544,0,8228949034896,[(191, -7230833181088),(127, 41894091632)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,5236761454,0,47130853086,[(127, 7314621364352)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(383, 47130853086),(255, 8228949034896)],[511]⟩])))))).toArray,[3,5,7,15,31,63,79,95,127,191,255,383]⟩
def initial : Sparse.Cells := [(15, 21, 108976897170327),(14, 9, 48228258771849),(13, 12, -38422927698048),(12, 3, 495858527847),(11, 9, -17603333507319),(10, 6, -209228226925344),(9, 3, -103344738805209),(8, 3, 385886537313),(7, 3, -89708375168859),(6, 3, -89786926590669),(5, 3, -65304313182657),(4, 1, -21783814678581),(3, 2, -43567629357162),(2, 1, -21794288201489),(1, 1, -21794288201489),(0, 1, -21799524962943)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10705

namespace NOTTKernel.R10705
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10705

namespace NOTTKernel.R10705
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10705

namespace NOTTKernel.R10705
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10705

namespace NOTTKernel.R10705
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10705

namespace NOTTKernel.R10705
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10705

namespace NOTTKernel.R10705
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,63,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10705
