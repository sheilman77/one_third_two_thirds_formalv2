import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07184
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,47,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005200568694,[],[[681519819297000000,0,6,7],[14440412314160000,7,7,8],[17407605756140000000,25,8,100,943],[5778409660000000,1,0],[5778409660000000,1,1],[5778409660000000,1,2],[5778409660000000,1,3],[5778409660000000,1,4],[5778409660000000,1,5],[5778409660000000,1,6],[5778409660000000,1,7],[5778409660000000,1,8]]⟩
def wire : List Int := ((([9,1,-17940803367183,35,0,0,0,1745961144307,0,0,1,1,1,1745383303341,0,1,0,577840966,2,1,1,1745383303341,0,1,0,577840966,3,2,1,1744805462375,0,2,2,1155681932,1,1155681932,5,2,1,2103721910444,0,1,1,-716677214206,7,3,1,2103144069478] ++ [0,2,5,1733522898,3,-1075015821309,11,3,1,1744227621409,0,1,3,1733522898,15,4,1,2102566228512,0,2,11,-1433354428412,7,2311363864,21,3,1,2103144069478,0,1,5,1733522898,23,4,1,2102566228512,0,2,21,2311363864,7,2311363864,31,5,1,2101988387546,0,2]) ++ ([23,2889204830,15,2889204830,47,5,1,2101988387546,0,1,15,2889204830,63,6,1,2101410546580,0,2,47,3467045796,31,3467045796,85,4,1,2102566228512,0,1,21,2311363864,87,5,1,2101988387546,0,2,85,2889204830,23,2889204830,95,6,1,2101410546580,0,2,87,3467045796] ++ [31,3467045796,127,7,1,2100832705614,0,2,95,4044886762,63,4044886762,175,6,1,298452867096,0,1,47,17636411315670,191,7,1,297875026130,0,2,175,4044886762,63,19439946836120,255,8,1,297297185164,0,2,191,4622727728,127,14428284163600,261,3,1,1806424725280,0,1,5,891891555492])) ++ (([263,4,1,1805846884314,0,2,261,2311363864,7,1189188740656,271,5,1,1805269043348,0,2,263,2889204830,15,1486485925820,277,4,1,1805846884314,0,2,261,2311363864,21,1189188740656,279,5,1,1805269043348,0,3,277,2889204830,263,2889204830,23,1486485925820,287,6,1,1804691202382,0,3] ++ [279,3467045796,271,3467045796,31,1783783110984,303,6,1,1804691202382,0,2,271,3467045796,47,1783783110984,319,7,1,1804113361416,0,3,303,4044886762,287,4044886762,63,2081080296148,341,5,1,1805269043348,0,2,277,2889204830,85,1486485925820,343,6,1,1804691202382,0,3,341,3467045796,279,3467045796]) ++ ([87,1783783110984,351,7,1,1804113361416,0,3,343,4044886762,287,4044886762,95,2081080296148,383,8,1,1803535520450,0,3,351,4622727728,319,4622727728,127,2378377481312,431,7,1,1155681932,0,2,303,19439946836120,175,2081080296148,447,8,1,577840966,0,3,431,4622727728,319,21243482356570,191,2378377481312] ++ [511,9,1,0,0,3,447,5200568694,383,16231819684050,255,2675674666476])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,261,263,271,277,279,287,303,319,341,343,351,383,431,447,511],35,511,-17940803367183,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1745961144307,0,15684472584848,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,261,263,271,277,279,287,303,319,341,343,351,383,431,447,511]⟩] [⟨1,1745383303341,0,15683894743882,[(0, 577840966)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,261,263,271,277,279,287,303,319,341,343,351,383,431,447,511]⟩]) (HAppend.hAppend [⟨2,1745383303341,0,15683894743882,[(0, 577840966)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩] [⟨3,1744805462375,0,15682739061950,[(2, 1155681932),(1, 1155681932)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2103721910444,0,17118404854226,[(1, -716677214206)],[5,7,15,21,23,31,47,63,85,87,95,127,175,191,255,261,263,271,277,279,287,303,319,341,343,351,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2103144069478,0,17116671331328,[(5, 1733522898),(3, -1075015821309)],[7,15,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1744227621409,0,15681005539052,[(3, 1733522898)],[11,15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2102566228512,0,17114359967464,[(11, -1433354428412),(7, 2311363864)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2103144069478,0,17116671331328,[(5, 1733522898)],[21,23,31,63,85,87,95,127,191,255,277,279,287,319,341,343,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2102566228512,0,17114359967464,[(21, 2311363864),(7, 2311363864)],[23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2101988387546,0,17111470762634,[(23, 2889204830),(15, 2889204830)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,2101988387546,0,17111470762634,[(15, 2889204830)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,2101410546580,0,17108003716838,[(47, 3467045796),(31, 3467045796)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨13,2102566228512,0,17114359967464,[(21, 2311363864)],[85,87,95,127,255,341,343,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,2101988387546,0,17111470762634,[(85, 2889204830),(23, 2889204830)],[87,95,127,255,343,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2101410546580,0,17108003716838,[(87, 3467045796),(31, 3467045796)],[95,127,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,2100832705614,0,17103958830076,[(95, 4044886762),(63, 4044886762)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,298452867096,0,2090903592570,[(47, 17636411315670)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,297875026130,0,2383578050006,[(175, 4044886762),(63, 19439946836120)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,297297185164,0,2675674666476,[(191, 4622727728),(127, 14428284163600)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,1806424725280,0,16249154913030,[(5, 891891555492)],[261,263,271,277,279,287,303,319,341,343,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,1805846884314,0,16246843549166,[(261, 2311363864),(7, 1189188740656)],[263,271,279,287,303,319,343,351,383,431,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,1805269043348,0,16243954344336,[(263, 2889204830),(15, 1486485925820)],[271,287,303,319,351,383,431,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨23,1805846884314,0,16246843549166,[(261, 2311363864),(21, 1189188740656)],[277,279,287,319,341,343,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1805269043348,0,16243954344336,[(277, 2889204830),(263, 2889204830),(23, 1486485925820)],[279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,1804691202382,0,16240487298540,[(279, 3467045796),(271, 3467045796),(31, 1783783110984)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,1804691202382,0,16240487298540,[(271, 3467045796),(47, 1783783110984)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨27,1804113361416,0,16236442411778,[(303, 4044886762),(287, 4044886762),(63, 2081080296148)],[319,383,447,511]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,1805269043348,0,16243954344336,[(277, 2889204830),(85, 1486485925820)],[341,343,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨29,1804691202382,0,16240487298540,[(341, 3467045796),(279, 3467045796),(87, 1783783110984)],[343,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,1804113361416,0,16236442411778,[(343, 4044886762),(287, 4044886762),(95, 2081080296148)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨31,1803535520450,0,16231819684050,[(351, 4622727728),(319, 4622727728),(127, 2378377481312)],[383,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,1155681932,0,9823296422,[(303, 19439946836120),(175, 2081080296148)],[431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨33,577840966,0,5200568694,[(431, 4622727728),(319, 21243482356570),(191, 2378377481312)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨34,0,0,0,[(447, 5200568694),(383, 16231819684050),(255, 2675674666476)],[511]⟩])))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,261,263,271,277,279,287,303,319,341,343,351,383,431,447]⟩
def initial : Sparse.Cells := [(34, 285, 157229785640223),(33, 94, 292829346237692),(32, 19, 30037873210605),(31, 144, -2471586505550424),(30, 60, -1037111643651900),(29, 18, -312866102630412),(28, 3, -52389273816117),(27, 56, -971002884982408),(26, 14, -245305498621596),(25, 28, -488926543035432),(24, 10, -175473139824270),(23, 2, -35228680297936),(22, 9, -158852275656111),(21, 4, -70878474147812),(20, 1, -17765011184931),(19, 47, -127640652331853),(18, 19, -1117657930185),(17, 5, -7221285354219),(16, 28, -530602782809300),(15, 14, -264640186923180),(14, 5, -93967676140293),(13, 1, -18652857853661),(12, 14, -266075852715456),(11, 5, -95403341932569),(10, 9, -170721049424031),(9, 4, -75329264310782),(8, 1, -18655169217525),(7, 5, -95417787956719),(6, 2, -35874672642774),(5, 3, -56683340548713),(4, 1, -18656902740423),(3, 2, -35878139688570),(2, 1, -17940225526217),(1, 1, -17940225526217),(0, 1, -17940803367183)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,6,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨277,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨341,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07184

namespace NOTTKernel.R07184
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07184

namespace NOTTKernel.R07184
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07184

namespace NOTTKernel.R07184
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07184

namespace NOTTKernel.R07184
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07184

namespace NOTTKernel.R07184
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07184

namespace NOTTKernel.R07184
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,47,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07184
