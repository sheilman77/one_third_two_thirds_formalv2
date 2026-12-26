import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,1,33],3)
def packet : Insertion.Rows.Replay.Packet := ⟨5405400000000000,54654599999999399400,[1,1,1,2,1,3,1,3,2,8,3,11,1,3,2,8,2,8,6,30,11,52,1,4,3,15,3,15,12,72,26,150],[[224182557920190870000000,2,3,4],[5039498585534212800000000000,5,2,4],[186846300485350506000000,7,4,5],[9760840742711658600000000000,5,5,6],[892378930582339200000000,6,6],[10657128212785518750000000,9,1,2],[857999999999142000000000,1,0],[857999999999142000000000,1,1],[857999999999142000000000,1,2],[857999999999142000000000,1,3],[857999999999142000000000,1,4],[857999999999142000000000,1,5],[857999999999142000000000,1,6],[1,34,1,0,1065712821278551875000000000],[1,34,5,1,7161590158991868600000000000]]⟩
def wire : List Int := (([7,3,-12896045975783,32,0,0,0,1762013783589,0,0,1,1,1,5343359128395,197157069093,1,0,-3581345344806,2,1,1,1746140767716,0,1,0,15873015873,3,2,1,5327486112522,0,2,2,-7162690689612,1,31746031746,5,2,1,3462869771258,-1324895504309,1,1,3760978714274,7,3,1,3446996755385] ++ ([0,2,5,47619047619,3,5641468071411,9,2,1,4498009818741,0,1,1,1690698619308,11,3,1,4482136802868,0,2,9,47619047619,3,2536047928962,13,3,1,2617520461604,0,2,9,5641468071411,5,2536047928962,15,4,1,2601647445731,0,3,13,63492063492,11,7521957428548,7,3381397238616,23,4] ++ [1,877095341399,0,1,7,10279605655944,31,5,1,31746031745,0,2,23,4226746548270,15,12849507069930,33,2,1,5326165390384,0,1,1,34387476022,35,3,1,5310292374511,0,2,33,47619047619,3,51581214033,37,3,1,3445676033247,0,2,33,5641468071411,5,51581214033,39,4,1,3429803017374])) ++ (([0,3,37,63492063492,35,7521957428548,7,68774952044,41,3,1,4480816080730,0,2,33,2536047928962,9,51581214033,43,4,1,4464943064857,0,3,41,63492063492,35,3381397238616,11,68774952044,45,4,1,2600326723593,0,3,41,7521957428548,37,3381397238616,13,68774952044,47,5,1,2584453707720,0,4] ++ [45,79365079365,43,9402446785685,39,4226746548270,15,85968690055,55,5,1,859901603388,0,2,39,12849507069930,23,85968690055,63,6,1,14552293734,0,3,55,5072095857924,47,15419408483916,31,103162428066,97,3,1,5311613096650,0,1,33,43656881202,99,4,1,5295740080777,0,2,97,63492063492,35,58209174936]) ++ ([101,4,1,3431123739513,0,2,97,7521957428548,37,58209174936,103,5,1,3415250723640,0,3,101,79365079365,99,9402446785685,39,72761468670,105,4,1,4466263786996,0,2,97,3381397238616,41,58209174936,107,5,1,4450390771123,0,3,105,79365079365,99,4226746548270,43,72761468670,109,5,1,2585774429859] ++ [0,3,105,9402446785685,101,4226746548270,45,72761468670,111,6,1,2569901413986,0,4,109,95238095238,107,11282936142822,103,5072095857924,47,87313762404,119,6,1,845349309654,0,2,103,15419408483916,55,87313762404,127,7,1,0,0,3,119,5917445167578,111,17989309897902,63,101866056138])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,97,99,101,103,105,107,109,111,119,127],32,127,-12896045975783,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1762013783589,0,13206031086090,[],[0,1,2,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,97,99,101,103,105,107,109,111,119,127]⟩] (HAppend.hAppend [⟨1,5343359128395,197157069093,18519978450311,[(0, -3581345344806)],[1,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,97,99,101,103,105,107,109,111,119,127]⟩] [⟨2,1746140767716,0,13190158070217,[(0, 15873015873)],[2,3,7,11,15,23,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5327486112522,0,20352848759829,[(2, -7162690689612),(1, 31746031746)],[3,7,11,15,23,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3462869771258,-1324895504309,14758999736037,[(1, 3760978714274)],[5,7,13,15,23,31,37,39,45,47,55,63,101,103,109,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3446996755385,0,14711380688418,[(5, 47619047619),(3, 5641468071411)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,4498009818741,0,18759495689037,[(1, 1690698619308)],[9,11,13,15,31,41,43,45,47,63,105,107,109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4482136802868,0,20576492982682,[(9, 47619047619),(3, 2536047928962)],[11,15,31,43,47,63,107,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2617520461604,0,13118027617626,[(9, 5641468071411),(5, 2536047928962)],[13,15,31,45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2601647445731,0,13054535554134,[(13, 63492063492),(11, 7521957428548),(7, 3381397238616)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,877095341399,0,4431775032474,[(7, 10279605655944)],[23,31,55,63,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,31746031745,0,205028484204,[(23, 4226746548270),(15, 12849507069930)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,5326165390384,0,23728429118895,[(1, 34387476022)],[33,35,37,39,41,43,45,47,55,63,97,99,101,103,105,107,109,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,5310292374511,0,25545426412540,[(33, 47619047619),(3, 51581214033)],[35,39,43,47,55,63,99,103,107,111,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,3445676033247,0,18086961047484,[(33, 5641468071411),(5, 51581214033)],[37,39,45,47,55,63,101,103,109,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3429803017374,0,18023468983992,[(37, 63492063492),(35, 7521957428548),(7, 68774952044)],[39,47,55,63,103,111,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,4480816080730,0,23122597047967,[(33, 2536047928962),(9, 51581214033)],[41,43,45,47,63,105,107,109,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,4464943064857,0,24923721325739,[(41, 63492063492),(35, 3381397238616),(11, 68774952044)],[43,47,63,107,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,2600326723593,0,15600639619419,[(41, 7521957428548),(37, 3381397238616),(13, 68774952044)],[45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,2584453707720,0,15521274540054,[(45, 79365079365),(43, 9402446785685),(39, 4226746548270),(15, 85968690055)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,859901603388,0,5173961914062,[(39, 12849507069930),(23, 85968690055)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,14552293734,0,101866056138,[(55, 5072095857924),(47, 15419408483916),(31, 103162428066)],[63,127]⟩] (List.replicate 33 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,5311613096650,0,28938176159407,[(33, 43656881202)],[97,99,101,103,105,107,109,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨23,5295740080777,0,30739300437179,[(97, 63492063492),(35, 58209174936)],[99,103,107,111,119,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,3431123739513,0,21416218730859,[(97, 7521957428548),(37, 58209174936)],[101,103,109,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,3415250723640,0,21336853651494,[(101, 79365079365),(99, 9402446785685),(39, 72761468670)],[103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,4466263786996,0,27486994778825,[(97, 3381397238616),(41, 58209174936)],[105,107,109,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,4450390771123,0,29272246040724,[(105, 79365079365),(99, 4226746548270),(43, 72761468670)],[107,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨28,2585774429859,0,18084547993140,[(105, 9402446785685),(101, 4226746548270),(45, 72761468670)],[109,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,2569901413986,0,17989309897902,[(109, 95238095238),(107, 11282936142822),(103, 5072095857924),(47, 87313762404)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,845349309654,0,5917445167578,[(103, 15419408483916),(55, 87313762404)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,0,0,0,[(119, 5917445167578),(111, 17989309897902),(63, 101866056138)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,97,99,101,103,105,107,109,111,119]⟩
def initial : Sparse.Cells := [(31, 150, 1466758542204650),(30, 26, 83086101869554),(29, 72, -414803318949890),(28, 12, -81936552951326),(27, 15, -209859169024746),(26, 3, -41543598777730),(25, 15, -153961606460664),(24, 3, -32227338350383),(23, 4, -68941958682312),(22, 1, -16399346963365),(21, 52, 344094837359838),(20, 11, 4796129685034),(19, 30, -218133740539320),(18, 6, -49489764637098),(17, 8, -117100784745239),(16, 2, -28642067402853),(15, 8, -91222283558164),(14, 2, -23466367165438),(13, 3, -52780731307247),(12, 1, -16443003844567),(11, 11, 37922352550754),(10, 3, -7035549386407),(9, 8, -70518394267089),(8, 2, -19325589307223),(7, 3, -46155486734103),(6, 1, -14786692701281),(5, 3, -37874366354239),(4, 1, -14041308110624),(3, 2, -36488508938365),(2, 1, -12880172959910),(1, 1, -16280234251496),(0, 1, -12896045975783)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨97,0,[]⟩,⟨99,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨105,0,[]⟩,⟨107,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00853

namespace NOTTKernel.R00853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00853

namespace NOTTKernel.R00853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00853

namespace NOTTKernel.R00853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00853

namespace NOTTKernel.R00853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00853

namespace NOTTKernel.R00853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00853

namespace NOTTKernel.R00853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,1,33],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00853
