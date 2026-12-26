import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046228464456,[],[[30612500185500000,7,4,5],[25732201052080000,7,5,6],[21827649381210000,7,6,7],[109138246906050000000,25,7,20,173],[57785580570000000,1,0],[57785580570000000,1,1],[57785580570000000,1,2],[57785580570000000,1,3],[57785580570000000,1,4],[57785580570000000,1,5],[57785580570000000,1,6],[57785580570000000,1,7]]⟩
def wire : List Int := (([8,1,-16092833729030,25,0,0,0,2228993402574,0,0,1,1,1,2223214844517,0,1,0,5778558057,2,1,1,2765741069887,0,1,0,-536747667313,3,2,1,2759962511830,0,2,2,11557116114,1,-1073495334626,5,2,1,2217436286460,0,1,1,11557116114,7,3,1,2754183953773] ++ ([0,2,5,-1610243001939,3,17335674171,15,4,1,4148852944977,0,1,7,-5578675964816,31,5,1,320950676260,0,1,15,19139511343585,47,5,1,3991530443113,0,1,15,786612509320,63,6,1,163628174396,0,2,47,22967413612302,31,943935011184,79,5,1,3991003328638,0,1,15,789248081695] ++ [95,6,1,163101059921,0,2,79,22967413612302,31,947097698034,111,6,1,3833680826774,0,2,79,943935011184,47,947097698034,127,7,1,5778558057,0,3,111,26795315881019,95,1101257513048,63,1104947314373,130,2,1,2759962511830,0,1,2,11557116114,131,3,1,2754183953773,0,2,130,17335674171])) ++ ([3,17335674171,135,4,1,2748405395716,0,2,131,23114232228,7,23114232228,143,5,1,4143074386920,0,2,135,-6973344956020,15,28892790285,159,6,1,315172118203,0,2,143,22967413612302,31,34671348342,175,6,1,3985751885056,0,2,143,943935011184,47,34671348342,191,7,1,157849616339,0,3] ++ ([175,26795315881019,159,1101257513048,63,40449906399,207,6,1,3985224770581,0,2,143,947097698034,79,34671348342,223,7,1,157322501864,0,3,207,26795315881019,159,1104947314373,95,40449906399,239,7,1,3827902268717,0,3,207,1101257513048,175,1104947314373,111,40449906399,255,8,1,0,0,4,239,30623218149736] ++ [223,1258580014912,191,1262796930712,127,46228464456])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,130,131,135,143,159,175,191,207,223,239,255],25,255,-16092833729030,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2228993402574,0,14062511726539,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,130,131,135,143,159,175,191,207,223,239,255]⟩] [⟨1,2223214844517,0,14056733168482,[(0, 5778558057)],[1,3,5,7,15,31,47,63,79,95,111,127,131,135,143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2765741069887,0,15684311844592,[(0, -536747667313)],[2,3,7,15,31,47,63,79,95,111,127,130,131,135,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨3,2759962511830,0,15672754728478,[(2, 11557116114),(1, -1073495334626)],[3,7,15,31,47,63,79,95,111,127,131,135,143,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2217436286460,0,14045176052368,[(1, 11557116114)],[5,7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2754183953773,0,15655419054307,[(5, -1610243001939),(3, 17335674171)],[7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4148852944977,0,21234095019123,[(7, -5578675964816)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,320950676260,0,2094583675538,[(15, 19139511343585)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,3991530443113,0,24118589391131,[(15, 786612509320)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,163628174396,0,1151175778829,[(47, 22967413612302),(31, 943935011184)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,3991003328638,0,24114899589806,[(15, 789248081695)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,163101059921,0,1147485977504,[(79, 22967413612302),(31, 947097698034)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3833680826774,0,26841544345475,[(79, 943935011184),(47, 947097698034)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,5778558057,0,46228464456,[(111, 26795315881019),(95, 1101257513048),(63, 1104947314373)],[127,255]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨14,2759962511830,0,18398045891966,[(2, 11557116114)],[130,131,135,143,159,175,191,207,223,239,255]⟩] [⟨15,2754183953773,0,18380710217795,[(130, 17335674171),(3, 17335674171)],[131,135,143,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,2748405395716,0,18357595985567,[(131, 23114232228),(7, 23114232228)],[135,143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,4143074386920,0,25330940941587,[(135, -6973344956020),(15, 28892790285)],[143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,315172118203,0,2363527329285,[(143, 22967413612302),(31, 34671348342)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,3985751885056,0,28058112811731,[(143, 943935011184),(47, 34671348342)],[175,191,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,157849616339,0,1262796930712,[(175, 26795315881019),(159, 1101257513048),(63, 40449906399)],[191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,3985224770581,0,28053895895931,[(143, 947097698034),(79, 34671348342)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,157322501864,0,1258580014912,[(207, 26795315881019),(159, 1104947314373),(95, 40449906399)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,3827902268717,0,30623218149736,[(207, 1101257513048),(175, 1104947314373),(111, 40449906399)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 30623218149736),(223, 1258580014912),(191, 1262796930712),(127, 46228464456)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,79,95,111,127,130,131,135,143,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(24, 108, 488888061140028),(23, 30, -636699177837638),(22, 30, 46028658797020),(21, 12, -268724649714772),(20, 30, 45930615504670),(19, 12, -268761020613547),(18, 12, -15491016700690),(17, 9, -211554614898457),(16, 6, -101635551144460),(15, 3, -50344592043544),(14, 1, -16618024280229),(13, 18, 38457999454968),(12, 6, -125930664876765),(11, 6, -4801532570616),(10, 3, -65797928143647),(9, 6, -4818927348291),(8, 3, -65805834860772),(7, 3, -10747138357977),(6, 3, -68165672388732),(5, 3, -51429644494284),(4, 1, -16075498054859),(3, 2, -33778574785828),(2, 1, -16629581396343),(1, 1, -16087055170973),(0, 1, -16092833729030)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,9,[1,2]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07906

namespace NOTTKernel.R07906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07906

namespace NOTTKernel.R07906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07906

namespace NOTTKernel.R07906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07906

namespace NOTTKernel.R07906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07906

namespace NOTTKernel.R07906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07906

namespace NOTTKernel.R07906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07906
