import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,15,143],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[15362573687000000,0,6,7],[9048894800140000,8,3,4],[44707423915580000,7,6,7],[2235371195779000000000,5,7,8],[11176855978895000000,32,8,200,1849,9245,3],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,7,-19204590821004,25,0,0,0,2326280286687,0,0,1,1,0,2316179276586,0,1,0,10101010101,2,1,0,2316179276586,0,1,0,10101010101,3,2,1,2306078266485,0,2,2,20202020202,1,20202020202,5,2,1,2306078266485,0,1,1,20202020202,7,3,1,2295977256384] ++ [0,2,5,30303030303,3,30303030303,15,4,1,4727560983470,0,1,7,-9726334908344,23,4,1,3190765726297,0,1,7,-3579153879652,31,5,1,5622349453383,0,2,23,-12157918635430,15,-4473942349565,47,5,1,4717459973369,0,1,15,50505050505,63,6,1,5612248443282,0,2,47,-5368730819478]) ++ ([31,60606060606,95,6,1,30303030303,0,1,31,33552278538480,127,7,1,20202020202,0,2,95,70707070707,63,39144324961560,143,5,1,4717459973369,0,1,15,204130787375,159,6,1,5612248443282,0,2,143,-5368730819478,31,214231797476,175,6,1,4707358963268,0,2,143,60606060606,47,214231797476] ++ ([191,7,1,5602147433181,0,3,175,-6263519289391,159,70707070707,63,224332807577,223,7,1,20202020202,0,2,159,39144324961560,95,70707070707,255,8,1,10101010101,0,3,223,80808080808,191,44736371384640,127,80808080808,399,6,1,4707358963268,0,1,143,60606060606,415,7,1,5602147433181,0,2] ++ [399,-6263519289391,159,70707070707,431,7,1,4697257953167,0,2,399,70707070707,175,70707070707,447,8,1,5592046423080,0,3,431,-7158307759304,415,80808080808,191,80808080808,479,8,1,10101010101,0,2,415,44736371384640,223,80808080808,511,9,1,0,0,3,479,90909090909,447,50328417807720,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511],25,511,-19204590821004,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2326280286687,0,18118236326428,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] [⟨1,2316179276586,0,18108135316327,[(0, 10101010101)],[1,3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend [⟨2,2316179276586,0,18108135316327,[(0, 10101010101)],[2,3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨3,2306078266485,0,18087933296125,[(2, 20202020202),(1, 20202020202)],[3,7,15,23,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2306078266485,0,18087933296125,[(1, 20202020202)],[5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2295977256384,0,18057630265822,[(5, 30303030303),(3, 30303030303)],[7,15,23,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4727560983470,0,29320760431339,[(7, -9726334908344)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3190765726297,0,21636784145474,[(7, -3579153879652)],[23,31,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5622349453383,0,33794702780904,[(23, -12157918635430),(15, -4473942349565)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,4717459973369,0,33947311313799,[(15, 50505050505)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,5612248443282,0,39316042133277,[(47, -5368730819478),(31, 60606060606)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,30303030303,0,242424242424,[(31, 33552278538480)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨12,20202020202,0,171717171717,[(95, 70707070707),(63, 39144324961560)],[127,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4717459973369,0,33947311313799,[(15, 204130787375)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,5612248443282,0,39316042133277,[(143, -5368730819478),(31, 214231797476)],[159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,4707358963268,0,38563761186158,[(143, 60606060606),(47, 214231797476)],[175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,5602147433181,0,44827280475549,[(175, -6263519289391),(159, 70707070707),(63, 224332807577)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨17,20202020202,0,171717171717,[(159, 39144324961560),(95, 70707070707)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,10101010101,0,90909090909,[(223, 80808080808),(191, 44736371384640),(127, 80808080808)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 143 (default : Site)) (HAppend.hAppend [⟨19,4707358963268,0,38563761186158,[(143, 60606060606)],[399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,5602147433181,0,44827280475549,[(399, -6263519289391),(159, 70707070707)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,4697257953167,0,43170110048416,[(399, 70707070707),(175, 70707070707)],[431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,5592046423080,0,50328417807720,[(431, -7158307759304),(415, 80808080808),(191, 80808080808)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,10101010101,0,90909090909,[(415, 44736371384640),(223, 80808080808)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(479, 90909090909),(447, 50328417807720),(255, 90909090909)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(24, 126, 1241375028214950),(23, 27, 172447863163428),(22, 45, -1546728367354533),(21, 9, -256813881750486),(20, 12, -409466268893133),(19, 3, -85816748462283),(18, 54, 343513094695026),(17, 15, 43865554228761),(16, 24, -818932537786266),(15, 6, -171633496924566),(14, 9, -305495326199040),(13, 3, -85998566644101),(12, 15, 42482922596931),(11, 6, -3362286650481),(10, 9, -306877957830870),(9, 3, -86459443854711),(8, 6, -204675957881361),(7, 3, -68169415920150),(6, 3, -86610959006226),(5, 3, -57431954281194),(4, 1, -19174287790701),(3, 2, -38348575581402),(2, 1, -19194489810903),(1, 1, -19194489810903),(0, 1, -19204590821004)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,6,[1,2]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10371

namespace NOTTKernel.R10371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10371

namespace NOTTKernel.R10371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10371

namespace NOTTKernel.R10371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10371

namespace NOTTKernel.R10371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10371

namespace NOTTKernel.R10371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10371

namespace NOTTKernel.R10371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,15,143],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10371
