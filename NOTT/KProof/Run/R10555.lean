import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,7,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012812454008,[],[[24171986733440000,7,4,5],[27396465428820000,7,5,6],[24020484674470000,7,6,7],[244110631632700000,6,7],[16015567510000000,1,0],[16015567510000000,1,1],[16015567510000000,1,2],[16015567510000000,1,3],[16015567510000000,1,4],[16015567510000000,1,5],[16015567510000000,1,6],[16015567510000000,1,7]]⟩
def wire : List Int := (([8,7,-21198036072760,26,0,0,0,2453918770331,0,0,1,1,0,2452317213580,0,1,0,1601556751,2,1,0,2452317213580,0,1,0,1601556751,3,2,1,2450715656829,0,2,2,3203113502,1,3203113502,5,2,1,3274767690832,0,1,1,-1644900954504,7,3,1,3954105282315] ++ ([0,2,5,-2038012774449,3,-4510168876458,15,4,1,4553298455824,0,1,7,-2396772694036,31,5,1,1533703495470,0,1,15,15097974801770,47,5,1,3548309881302,0,1,15,5024942872610,63,6,1,528714920948,0,2,47,18117569762124,31,6029931447132,71,4,1,3693072654416,0,1,7,1044130511596] ++ [79,5,1,4292265827925,0,2,71,-2995965867545,15,1305163139495,95,6,1,1272670867571,0,2,79,18117569762124,31,1566195767394,111,6,1,3287277253403,0,2,79,6029931447132,47,1566195767394,127,7,1,267682293049,0,3,111,21137164722478,95,7034920021654,63,1827228395293,133,3,1,3007085397783,0,1])) ++ ([5,803046879147,135,4,1,3686422989266,0,2,133,-2717350365932,7,1070729172196,143,5,1,4285616162775,0,2,135,-2995965867545,15,1338411465245,159,6,1,1266021202421,0,2,143,18117569762124,31,1606093758294,175,6,1,3280627588253,0,2,143,6029931447132,47,1606093758294,191,7,1,261032627899,0,3] ++ ([175,21137164722478,159,7034920021654,63,1873776051343,199,5,1,3425390361367,0,2,135,1305163139495,71,1338411465245,207,6,1,4024583534876,0,3,199,-3595159041054,143,1566195767394,79,1606093758294,223,7,1,1004988574522,0,3,207,21137164722478,159,1827228395293,95,1873776051343,239,7,1,3019594960354,0,3,207,7034920021654] ++ [175,1827228395293,111,1873776051343,255,8,1,0,0,4,239,24156759682832,223,8039908596176,191,2088261023192,127,2141458344392])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,133,135,143,159,175,191,199,207,223,239,255],26,255,-21198036072760,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2453918770331,0,18187806423196,[],[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,133,135,143,159,175,191,199,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2452317213580,0,18186204866445,[(0, 1601556751)],[1,3,5,7,15,31,47,63,71,79,95,111,127,133,135,143,159,175,191,199,207,223,239,255]⟩] [⟨2,2452317213580,0,18186204866445,[(0, 1601556751)],[2,3,7,15,31,47,63,71,79,95,111,127,135,143,159,175,191,199,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,2450715656829,0,18183001752943,[(2, 3203113502),(1, 3203113502)],[3,7,15,31,47,63,71,79,95,111,127,135,143,159,175,191,199,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3274767690832,0,20655157854952,[(1, -1644900954504)],[5,7,15,31,47,63,71,79,95,111,127,133,135,143,159,175,191,199,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3954105282315,0,22693170629401,[(5, -2038012774449),(3, -4510168876458)],[7,15,31,47,63,71,79,95,111,127,135,143,159,175,191,199,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,4553298455824,0,25089943323437,[(7, -2396772694036)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,1533703495470,0,9991968521667,[(15, 15097974801770)],[31,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,3548309881302,0,22079606836659,[(15, 5024942872610)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,528714920948,0,3962037074535,[(47, 18117569762124),(31, 6029931447132)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3693072654416,0,24297982260625,[(7, 1044130511596)],[71,79,95,111,127,199,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,4292265827925,0,27293948128170,[(71, -2995965867545),(15, 1305163139495)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,1272670867571,0,9176378366046,[(79, 18117569762124),(31, 1566195767394)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3287277253403,0,23278623066870,[(79, 6029931447132),(47, 1566195767394)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,267682293049,0,2141458344392,[(111, 21137164722478),(95, 7034920021654),(63, 1827228395293)],[127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨15,3007085397783,0,21527434573493,[(5, 803046879147)],[133,135,143,159,175,191,199,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,3686422989266,0,24244784939425,[(133, -2717350365932),(7, 1070729172196)],[135,143,159,175,191,199,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4285616162775,0,27240750806970,[(135, -2995965867545),(15, 1338411465245)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,1266021202421,0,9123181044846,[(143, 18117569762124),(31, 1606093758294)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,3280627588253,0,23225425745670,[(143, 6029931447132),(47, 1606093758294)],[175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,261032627899,0,2088261023192,[(175, 21137164722478),(159, 7034920021654),(63, 1873776051343)],[191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,3425390361367,0,25581914277600,[(135, 1305163139495),(71, 1338411465245)],[199,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,4024583534876,0,29177073318654,[(199, -3595159041054),(143, 1566195767394),(79, 1606093758294)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,1004988574522,0,8039908596176,[(207, 21137164722478),(159, 1827228395293),(95, 1873776051343)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,3019594960354,0,24156759682832,[(207, 7034920021654),(175, 1827228395293),(111, 1873776051343)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 24156759682832),(223, 8039908596176),(191, 2088261023192),(127, 2141458344392)],[255]⟩]))))))).toArray,[3,5,7,15,31,47,63,71,79,95,111,127,133,135,143,159,175,191,199,207,223,239]⟩
def initial : Sparse.Cells := [(25, 128, 285340873714498),(24, 39, -741330938300912),(23, 39, -241708554614576),(22, 20, -517290979464148),(21, 7, -161747470557991),(20, 26, -47642675508112),(19, 10, -210648533065411),(18, 10, -95815969072987),(17, 7, -189274696203047),(16, 4, -97829600243602),(15, 1, -22038288591366),(14, 24, -45336807611614),(13, 9, -189226094619450),(12, 9, -86481168942018),(11, 6, -161702632337254),(10, 3, -73153757268104),(9, 6, -34141677119092),(8, 3, -68401638267170),(7, 3, -38182542479690),(6, 3, -83476466885000),(5, 3, -76286148802892),(4, 1, -22841335470513),(3, 2, -42386462805014),(2, 1, -21196434516009),(1, 1, -21196434516009),(0, 1, -21198036072760)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,1,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10555

namespace NOTTKernel.R10555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10555

namespace NOTTKernel.R10555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10555

namespace NOTTKernel.R10555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10555

namespace NOTTKernel.R10555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10555

namespace NOTTKernel.R10555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10555

namespace NOTTKernel.R10555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,7,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10555
