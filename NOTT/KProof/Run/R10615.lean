import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,15,143],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[412382647368000000,0,6,7],[23882432333360000,7,6,7],[1469043381580000000000,5,7,8],[549843529824000,28,5,7,3],[7345216907900000000,32,8,200,1849,9245,3],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,7,-13492178005759,24,0,0,0,1559952472488,0,0,1,1,0,1549851462387,0,1,0,10101010101,2,1,0,1549851462387,0,1,0,10101010101,3,2,1,1539750452286,0,2,2,20202020202,1,20202020202,5,2,1,1539750452286,0,1,1,20202020202,7,3,1,1529649442185] ++ [0,2,5,30303030303,3,30303030303,15,4,1,3582189669310,0,1,7,-8210160908500,31,5,1,3572088659209,0,1,15,50505050505,47,5,1,3022245129385,0,1,15,2799722699625,63,6,1,3012144119284,0,2,47,60606060606,31,3359667239550,95,6,1,580146560127,0,1,31,17951652594492]) ++ ([127,7,1,20202020202,0,2,95,3919611779475,63,20943594693574,143,5,1,3572088659209,0,1,15,4174331524185,159,6,1,3561987649108,0,2,143,60606060606,31,4184432534286,175,6,1,3012144119284,0,2,143,3359667239550,47,4184432534286,191,7,1,3002043109183,0,3,175,70707070707,159,3919611779475] ++ ([63,4194533544387,223,7,1,570045550026,0,2,159,20943594693574,95,70707070707,255,8,1,10101010101,0,3,223,4479556319400,191,23935536792656,127,80808080808,399,6,1,3561987649108,0,1,143,60606060606,415,7,1,3551886639007,0,2,399,70707070707,159,70707070707,431,7,1,3002043109183,0,2] ++ [399,3919611779475,175,70707070707,447,8,1,2991942099082,0,3,431,80808080808,415,4479556319400,191,80808080808,479,8,1,559944539925,0,2,415,23935536792656,223,80808080808,511,9,1,0,0,3,479,5039500859325,447,26927478891738,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511],24,511,-13492178005759,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1559952472488,0,13943931748295,[],[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] [⟨1,1549851462387,0,13933830738194,[(0, 10101010101)],[1,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend [⟨2,1549851462387,0,13933830738194,[(0, 10101010101)],[2,3,7,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨3,1539750452286,0,13913628717992,[(2, 20202020202),(1, 20202020202)],[3,7,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1539750452286,0,13913628717992,[(1, 20202020202)],[5,7,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1529649442185,0,13883325687689,[(5, 30303030303),(3, 30303030303)],[7,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,3582189669310,0,22093486596189,[(7, -8210160908500)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3572088659209,0,22042981545684,[(15, 50505050505)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,3022245129385,0,21175917925897,[(15, 2799722699625)],[47,63,127,175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,3012144119284,0,21115311865291,[(47, 60606060606),(31, 3359667239550)],[63,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,580146560127,0,4091328951192,[(31, 17951652594492)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨11,20202020202,0,171717171717,[(95, 3919611779475),(63, 20943594693574)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3572088659209,0,25574666164489,[(15, 4174331524185)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3561987649108,0,25514060103883,[(143, 60606060606),(31, 4184432534286)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,3012144119284,0,24097152954272,[(143, 3359667239550),(47, 4184432534286)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3002043109183,0,24026445883565,[(175, 70707070707),(159, 3919611779475),(63, 4194533544387)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,570045550026,0,4570465410309,[(159, 20943594693574),(95, 70707070707)],[223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,10101010101,0,90909090909,[(223, 4479556319400),(191, 23935536792656),(127, 80808080808)],[255,511]⟩] (List.replicate 143 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,3561987649108,0,29045744722688,[(143, 60606060606)],[399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,3551886639007,0,28975037651981,[(399, 70707070707),(159, 70707070707)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,3002043109183,0,27008286972546,[(399, 3919611779475),(175, 70707070707)],[431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,2991942099082,0,26927478891738,[(431, 80808080808),(415, 4479556319400),(191, 80808080808)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,559944539925,0,5039500859325,[(415, 23935536792656),(223, 80808080808)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(479, 5039500859325),(447, 26927478891738),(255, 90909090909)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(23, 90, 886676218370820),(22, 18, 70636502212206),(21, 36, -492526698245676),(20, 9, -126333243172899),(19, 9, -156024793783395),(18, 3, -52220385806586),(17, 36, 245193431561148),(16, 9, 10514192134425),(15, 18, -252666486345798),(14, 6, -86295935128980),(13, 6, -104440771613172),(12, 3, -52402203988404),(11, 9, 15462783902841),(10, 3, -10918725625968),(9, 6, -111038893971060),(8, 3, -56526030462084),(7, 3, -64773683409444),(6, 3, -64925198560959),(5, 3, -40294715835459),(4, 1, -13461874975456),(3, 2, -26923749950912),(2, 1, -13482076995658),(1, 1, -13482076995658),(0, 1, -13492178005759)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10615

namespace NOTTKernel.R10615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10615

namespace NOTTKernel.R10615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10615

namespace NOTTKernel.R10615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10615

namespace NOTTKernel.R10615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10615

namespace NOTTKernel.R10615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10615

namespace NOTTKernel.R10615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,15,143],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10615
