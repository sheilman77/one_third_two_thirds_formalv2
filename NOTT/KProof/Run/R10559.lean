import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,7,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002321705704,[],[[277446695801900000,0,4,5],[404582174546400000,0,5,6],[286231404229000000,0,6,7],[3176874674400000000,1,7],[2902132130000000,1,0],[2902132130000000,1,1],[2902132130000000,1,2],[2902132130000000,1,3],[2902132130000000,1,4],[2902132130000000,1,5],[2902132130000000,1,6]]⟩
def wire : List Int := (([8,7,-6215528041257,19,0,0,0,319718959931,0,0,1,1,0,319428746718,0,1,0,290213213,2,1,0,319428746718,0,1,0,290213213,3,2,1,319138533505,0,2,2,580426426,1,580426426,5,2,1,319138533505,0,1,1,580426426,7,3,1,318848320292] ++ [0,2,5,870639639,3,870639639,15,4,1,318558107079,0,1,7,1160852852,31,5,1,318267893866,0,1,15,1451066065,47,5,1,318267893866,0,1,15,2775918024084,63,6,1,317977680653,0,2,47,1741279278,31,1741279278,71,4,1,318558107079,0,1,7,4046982598316]) ++ ([79,5,1,318267893866,0,2,71,1451066065,15,4047272811529,95,6,1,317977680653,0,2,79,1741279278,31,4047563024742,111,6,1,317977680653,0,2,79,2776208237297,47,1741279278,127,7,1,317687467440,0,3,111,2031492491,95,2031492491,63,2031492491,175,6,1,580426426,0,1] ++ [47,4768438846930,191,7,1,290213213,0,2,175,2031492491,63,5086126314370,239,7,1,290213213,0,2,175,2031492491,111,2223812272080,255,8,1,0,0,3,239,2321705704,191,2321705704,127,2541499739520]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,175,191,239,255],19,255,-6215528041257,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,319718959931,0,2549625709484,[],[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,175,191,239,255]⟩] [⟨1,319428746718,0,2549335496271,[(0, 290213213)],[1,3,5,7,15,31,47,63,71,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,319428746718,0,2549335496271,[(0, 290213213)],[2,3,7,15,31,47,63,71,79,95,111,127,175,191,239,255]⟩] [⟨3,319138533505,0,2548755069845,[(2, 580426426),(1, 580426426)],[3,7,15,31,47,63,71,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,319138533505,0,2548755069845,[(1, 580426426)],[5,7,15,31,47,63,71,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,318848320292,0,2547884430206,[(5, 870639639),(3, 870639639)],[7,15,31,47,63,71,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,318558107079,0,2546723577354,[(7, 1160852852)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,318267893866,0,2545272511289,[(15, 1451066065)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,318267893866,0,2227875257062,[(15, 2775918024084)],[47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,317977680653,0,2543531232011,[(47, 1741279278),(31, 1741279278)],[63,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,318558107079,0,2546723577354,[(7, 4046982598316)],[71,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,318267893866,0,2545272511289,[(71, 1451066065),(15, 4047272811529)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,317977680653,0,2543531232011,[(79, 1741279278),(31, 4047563024742)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,317977680653,0,2226133977784,[(79, 2776208237297),(47, 1741279278)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,317687467440,0,2541499739520,[(111, 2031492491),(95, 2031492491),(63, 2031492491)],[127,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨15,580426426,0,4353198195,[(47, 4768438846930)],[175,191,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,290213213,0,2321705704,[(175, 2031492491),(63, 5086126314370)],[191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨17,290213213,0,2321705704,[(175, 2031492491),(111, 2223812272080)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(239, 2321705704),(191, 2321705704),(127, 2541499739520)],[255]⟩]))))))).toArray,[3,5,7,15,31,47,63,71,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(18, 45, 29008703108880),(17, 12, 17375828832753),(16, 9, 5584844740707),(15, 3, 3995192885661),(14, 24, -54996720032844),(13, 9, -6639768979101),(12, 9, -19472506364880),(11, 6, -12992118585588),(10, 3, -6500412490989),(9, 6, -28933200508647),(8, 3, -10310123655129),(7, 3, -18633524529186),(6, 3, -18637877727381),(5, 3, -18641360285937),(4, 1, -6214657401618),(3, 2, -12429314803236),(2, 1, -6215237828044),(1, 1, -6215237828044),(0, 1, -6215528041257)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,55,[]⟩]
def batchB001 : List Choice := [⟨5,55,[]⟩,⟨7,31,[]⟩]
def batchB003 : List Choice := [⟨15,14,[]⟩,⟨31,6,[4]⟩,⟨47,2,[]⟩,⟨63,3,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R10559

namespace NOTTKernel.R10559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10559

namespace NOTTKernel.R10559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10559

namespace NOTTKernel.R10559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10559

namespace NOTTKernel.R10559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10559

namespace NOTTKernel.R10559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10559

namespace NOTTKernel.R10559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10559

namespace NOTTKernel.R10559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R10559

namespace NOTTKernel.R10559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,7,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10559
