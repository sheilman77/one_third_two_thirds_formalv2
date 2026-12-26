import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036397900745,[],[[22137788482150000,7,6,7],[35227377722170000,7,7,8],[740745607350000,13,5,7,8],[35227377722170000000,25,8,100,943],[40442111940000000,1,0],[40442111940000000,1,1],[40442111940000000,1,2],[40442111940000000,1,3],[40442111940000000,1,4],[40442111940000000,1,5],[40442111940000000,1,6],[40442111940000000,1,7],[40442111940000000,1,8]]⟩
def wire : List Int := (([9,1,-29061393326995,28,0,0,0,3559135672961,0,0,1,1,1,3555091461767,0,1,0,4044211194,2,1,1,3555091461767,0,1,0,4044211194,3,2,1,3551047250573,0,2,2,8088422388,1,8088422388,5,2,1,4426623723858,0,1,1,-1743064524182,7,3,1,4422579512664] ++ ([0,2,5,12132633582,3,-2614596786273,15,4,1,4418535301470,0,1,7,16176844776,31,5,1,4964725823000,0,1,15,-2730952607650,47,5,1,3673745482926,0,1,15,3723949092720,63,6,1,4219936004456,0,2,47,-3277143129180,31,4468738911264,95,6,1,2196668030868,0,1,31,16608346752792] ++ [127,7,1,1451878212324,0,2,95,5213528729808,63,19376404544924,159,6,1,3516891821870,0,1,31,8687004006780,191,7,1,2772102003326,0,2,159,5213528729808,63,10134838007910,223,7,1,748834029738,0,2,159,19376404544924,95,10134838007910,255,8,1,4044211194,0,3,223,5958318548352,191,22144462337056])) ++ ([127,11582672009040,261,3,1,4422579512664,0,1,5,12132633582,263,4,1,4418535301470,0,2,261,16176844776,7,16176844776,271,5,1,4414491090276,0,2,263,20221055970,15,20221055970,287,6,1,4960681611806,0,2,271,-3277143129180,31,24265267164,303,6,1,3669701271732,0,2,271,4468738911264] ++ ([47,24265267164,319,7,1,4215891793262,0,3,303,-3823333650710,287,5213528729808,63,28309478358,351,7,1,2192623819674,0,2,287,19376404544924,95,28309478358,383,8,1,1447834001130,0,3,351,5958318548352,319,22144462337056,127,32353689552,415,7,1,3512847610676,0,2,287,10134838007910,159,28309478358,447,8] ++ [1,2768057792132,0,3,415,5958318548352,319,11582672009040,191,32353689552,479,8,1,744789818544,0,3,415,22144462337056,351,11582672009040,223,32353689552,511,9,1,0,0,4,479,6703108366896,447,24912520129188,383,13030506010170,255,36397900746])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,261,263,271,287,303,319,351,383,415,447,479,511],28,511,-29061393326995,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3559135672961,0,27420661294235,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,261,263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3555091461767,0,27416617083041,[(0, 4044211194)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,261,263,271,287,303,319,351,383,415,447,479,511]⟩] [⟨2,3555091461767,0,27416617083041,[(0, 4044211194)],[2,3,7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3551047250573,0,27408528660653,[(2, 8088422388),(1, 8088422388)],[3,7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4426623723858,0,30035258080508,[(1, -1743064524182)],[5,7,15,31,47,63,95,127,159,191,223,255,261,263,271,287,303,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4422579512664,0,30023125446926,[(5, 12132633582),(3, -2614596786273)],[7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4418535301470,0,30006948602150,[(7, 16176844776)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,4964725823000,0,32737901209800,[(15, -2730952607650)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3673745482926,0,27718331325530,[(15, 3723949092720)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,4219936004456,0,30995474454710,[(47, -3277143129180),(31, 4468738911264)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,2196668030868,0,16129554457008,[(31, 16608346752792)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1451878212324,0,11619069909786,[(95, 5213528729808),(63, 19376404544924)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,3516891821870,0,25371120994022,[(31, 8687004006780)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,2772102003326,0,22180860237802,[(159, 5213528729808),(63, 10134838007910)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,748834029738,0,5994716449098,[(159, 19376404544924),(95, 10134838007910)],[223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨15,4044211194,0,36397900746,[(223, 5958318548352),(191, 22144462337056),(127, 11582672009040)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨16,4422579512664,0,34421439692426,[(5, 12132633582)],[261,263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,4418535301470,0,34405262847650,[(261, 16176844776),(7, 16176844776)],[263,271,287,303,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,4414491090276,0,34385041791680,[(263, 20221055970),(15, 20221055970)],[271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4960681611806,0,37662184920860,[(271, -3277143129180),(31, 24265267164)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,3669701271732,0,31351634696516,[(271, 4468738911264),(47, 24265267164)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,4215891793262,0,35174968347226,[(303, -3823333650710),(287, 5213528729808),(63, 28309478358)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2192623819674,0,18285780375936,[(287, 19376404544924),(95, 28309478358)],[351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1447834001130,0,13030506010170,[(351, 5958318548352),(319, 22144462337056),(127, 32353689552)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,3512847610676,0,28847570703952,[(287, 10134838007910),(159, 28309478358)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,2768057792132,0,24912520129188,[(415, 5958318548352),(319, 11582672009040),(191, 32353689552)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,744789818544,0,6703108366896,[(415, 22144462337056),(351, 11582672009040),(223, 32353689552)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 6703108366896),(447, 24912520129188),(383, 13030506010170),(255, 36397900746)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,261,263,271,287,303,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(27, 152, 594189426685140),(26, 32, -122592343746374),(25, 48, -902800575194642),(24, 13, -318659019709769),(23, 48, -432800905597930),(22, 13, -202479326101593),(21, 26, -781709500995858),(20, 10, -270307137605670),(19, 10, -343893016989888),(18, 7, -218765487632725),(17, 4, -124839569593070),(16, 1, -30788281006401),(15, 24, 15744979176326),(14, 6, -40100866571572),(13, 9, -181330851058599),(12, 3, -76199311234055),(11, 9, -102117423598479),(10, 3, -52435282996019),(9, 6, -181581154061428),(8, 3, -82895618153285),(7, 3, -102260323254395),(6, 3, -94067465431445),(5, 3, -94115995965773),(4, 1, -30800413639983),(3, 2, -58098521386826),(2, 1, -29057349115801),(1, 1, -29057349115801),(0, 1, -29061393326995)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07927

namespace NOTTKernel.R07927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07927

namespace NOTTKernel.R07927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07927

namespace NOTTKernel.R07927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07927

namespace NOTTKernel.R07927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07927

namespace NOTTKernel.R07927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07927

namespace NOTTKernel.R07927
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07927
