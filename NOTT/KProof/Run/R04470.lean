import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,11,171],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008436701538,[],[[800355487262200000,0,6,7],[20796356158700000,3,5,6,5],[29073063879200000,3,6,7,7],[14986883382810000000,1,8],[9374112820000000,1,0],[9374112820000000,1,1],[9374112820000000,1,2],[9374112820000000,1,3],[9374112820000000,1,4],[9374112820000000,1,5],[9374112820000000,1,6],[9374112820000000,1,7]]⟩
def wire : List Int := (([9,2,-18020919937607,34,0,0,0,1506187628535,0,0,1,1,0,1505250217253,0,1,0,937411282,2,1,1,1505250217253,0,1,0,937411282,3,2,1,1523653417199,0,2,2,-36806399892,1,-36806399892,5,2,1,1504312805971,0,1,1,1874822564,7,3,1,1522716005917] ++ ([0,2,5,-55209599838,3,2812233846,9,2,1,1504312805971,0,1,1,1874822564,11,3,1,1549753955325,0,2,9,-136323448062,3,-78301614378,13,3,1,1503375394689,0,2,9,2812233846,5,2812233846,15,4,1,1548816544043,0,3,13,-181764597416,11,3749645128,7,-104402152504,23,4] ++ [1,1521778594635,0,1,7,3749645128,31,5,1,1547879132761,0,2,23,-130502690630,15,4687056410,35,3,1,1295411833103,0,1,3,684724752288,39,4,1,1294474421821,0,2,35,3749645128,7,912966336384,43,4,1,1321512371229,0,2,35,-104402152504,11,912966336384,47,5,1,1320574959947])) ++ (([0,3,43,4687056410,39,-130502690630,15,1141207920480,55,5,1,1293537010539,0,2,39,4687056410,23,1141207920480,63,6,1,1319637548665,0,3,55,-156603228756,47,5624467692,31,1369449504576,87,5,1,1438074106148,0,1,23,418522442435,95,6,1,1464174644274,0,2,87,-156603228756,31,502226930922] ++ [119,6,1,1209832522052,0,2,87,1369449504576,55,502226930922,127,7,1,1235933060178,0,3,119,-182703766882,95,1597691088672,63,585931419409,139,4,1,1812509233428,0,1,11,6952533760210,143,5,1,1811571822146,0,2,139,4687056410,15,6689778482107,159,6,1,1810634410864,0,2,143,5624467692]) ++ ([31,6427023204004,171,5,1,1584267649332,0,2,139,1141207920480,43,6689778482107,175,6,1,1583330238050,0,3,171,5624467692,143,1369449504576,47,6427023204004,191,7,1,1582392826768,0,3,175,6561878974,159,1597691088672,63,6164267925901,223,7,1,1726929922377,0,2,159,585931419409,95,-1839286946721,255,8] ++ [1,1498688338281,0,3,223,1825932672768,191,669635907896,127,-2102042224824,427,6,1,85579311051,0,1,171,8992130029686,431,7,1,84641899769,0,2,427,6561878974,175,10490818367967,447,8,1,83704488487,0,2,431,7499290256,191,11989506706248,511,9,1,0,0,2,447,753340396383,255,13488195044529])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,139,143,159,171,175,191,223,255,427,431,447,511],34,511,-18020919937607,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1506187628535,0,12362968448961,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,139,143,159,171,175,191,223,255,427,431,447,511]⟩] [⟨1,1505250217253,0,12362031037679,[(0, 937411282)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,139,143,159,171,175,191,223,255,427,431,447,511]⟩]) (HAppend.hAppend [⟨2,1505250217253,0,12362031037679,[(0, 937411282)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,139,143,159,171,175,191,223,255,427,431,447,511]⟩] [⟨3,1523653417199,0,12398837437571,[(2, -36806399892),(1, -36806399892)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,139,143,159,171,175,191,223,255,427,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1504312805971,0,12568119776701,[(1, 1874822564)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1522716005917,0,12623329376539,[(5, -55209599838),(3, 2812233846)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1504312805971,0,12759038651538,[(1, 1874822564)],[9,11,13,15,31,43,47,63,95,127,139,143,159,171,175,191,223,255,427,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1549753955325,0,12895362099600,[(9, -136323448062),(3, -78301614378)],[11,15,31,43,47,63,95,127,139,143,159,171,175,191,223,255,427,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1503375394689,0,12937152029870,[(9, 2812233846),(5, 2812233846)],[13,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1548816544043,0,13118916627286,[(13, -181764597416),(11, 3749645128),(7, -104402152504)],[15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1521778594635,0,12846883904225,[(7, 3749645128)],[23,31,55,63,87,95,119,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1547879132761,0,13341533743690,[(23, -130502690630),(15, 4687056410)],[31,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1295411833103,0,11714112685283,[(3, 684724752288)],[35,39,43,47,55,63,119,127,171,175,191,255,427,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1294474421821,0,11710363040155,[(35, 3749645128),(7, 912966336384)],[39,47,55,63,119,127,175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1321512371229,0,11982395763216,[(35, -104402152504),(11, 912966336384)],[43,47,63,127,171,175,191,255,427,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,1320574959947,0,11977708706806,[(43, 4687056410),(39, -130502690630),(15, 1141207920480)],[47,63,127,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1293537010539,0,11705675983745,[(39, 4687056410),(23, 1141207920480)],[55,63,119,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1319637548665,0,11972084239114,[(55, -156603228756),(47, 5624467692),(31, 1369449504576)],[63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,1438074106148,0,12572898557399,[(23, 418522442435)],[87,95,119,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1464174644274,0,12983843908377,[(87, -156603228756),(31, 502226930922)],[95,127,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,1209832522052,0,11203449052823,[(87, 1369449504576),(55, 502226930922)],[119,127,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,1235933060178,0,11386152819705,[(119, -182703766882),(95, 1597691088672),(63, 585931419409)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨22,1812509233428,0,10900739515779,[(11, 6952533760210)],[139,143,159,171,175,191,223,255,427,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,1811571822146,0,12621107559182,[(139, 4687056410),(15, 6689778482107)],[143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,1810634410864,0,14340538191303,[(143, 5624467692),(31, 6427023204004)],[159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨25,1584267649332,0,9759531595299,[(139, 1141207920480),(43, 6689778482107)],[171,175,191,255,427,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,1583330238050,0,11251658054606,[(171, 5624467692),(143, 1369449504576),(47, 6427023204004)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1582392826768,0,12742847102631,[(175, 6561878974),(159, 1597691088672),(63, 6164267925901)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,1726929922377,0,15314127717297,[(159, 585931419409),(95, -1839286946721)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,1498688338281,0,13488195044529,[(223, 1825932672768),(191, 669635907896),(127, -2102042224824)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 171 (default : Site)) [⟨30,85579311051,0,767401565613,[(171, 8992130029686)],[427,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨31,84641899769,0,760839686639,[(427, 6561878974),(175, 10490818367967)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,83704488487,0,753340396383,[(431, 7499290256),(191, 11989506706248)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨33,0,0,0,[(447, 753340396383),(255, 13488195044529)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,139,143,159,171,175,191,223,255,427,431,447]⟩
def initial : Sparse.Cells := [(33, 335, 306830553690143),(32, 141, 129791546100660),(31, 45, -10676812969630),(30, 8, -11396100419647),(29, 194, -2545891826939146),(28, 36, -514948839918081),(27, 96, -1010861752791038),(26, 37, -387493487196554),(25, 8, -83333140657135),(24, 22, -254403552067496),(23, 11, -125336682504441),(22, 3, -33567010952383),(21, 62, -1019773239668603),(20, 11, -181690253910806),(19, 14, -247685761823489),(18, 3, -52914454425652),(17, 37, -632434620258147),(16, 8, -136901963446258),(15, 18, -309619021998922),(14, 5, -86638645876727),(13, 5, -86179000736791),(12, 2, -34744128347858),(11, 11, -199825993951711),(10, 3, -54170021752957),(9, 8, -145301960578144),(8, 2, -36030590939830),(7, 3, -54424612233013),(6, 1, -18018107703761),(5, 3, -54181270688341),(4, 1, -18018107703761),(3, 2, -36113577852434),(2, 1, -18019982526325),(1, 1, -18019982526325),(0, 1, -18020919937607)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,113,[]⟩]
def batchB001 : List Choice := [⟨3,95,[]⟩]
def batchB002 : List Choice := [⟨5,78,[]⟩]
def batchB003 : List Choice := [⟨7,55,[]⟩]
def batchB004 : List Choice := [⟨9,52,[]⟩,⟨11,33,[]⟩]
def batchB006 : List Choice := [⟨13,27,[]⟩,⟨15,19,[]⟩,⟨23,24,[]⟩,⟨31,8,[]⟩]
def batchB010 : List Choice := [⟨35,35,[]⟩,⟨39,19,[]⟩,⟨43,13,[]⟩,⟨47,6,[]⟩,⟨55,8,[]⟩,⟨63,2,[]⟩,⟨87,4,[]⟩]
def batchB017 : List Choice := [⟨95,2,[]⟩,⟨119,2,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨427,1,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB006) (HAppend.hAppend batchB010 batchB017)))⟩
end NOTTKernel.R04470

namespace NOTTKernel.R04470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04470

namespace NOTTKernel.R04470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04470

namespace NOTTKernel.R04470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04470

namespace NOTTKernel.R04470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 29, 1890194771685364029620346351396034927177665164532619758570203736368880528234061743915526653685805007732766070052839014538634116390556254420187129013636919171661479656793292068197219458097708277512209509398367851915954241240615906933032669249078254577961797524211389554291933741489536893684797316274218829001625303676307799672618230447403765632594520159550007885525463152363272148387963703124495723083257368759178319359338869027485638834917583518094406524824779427861445911508373920268580180484332756933653765146682715102898828651013061284276597525686313340696380636837113627111137860726386094430243549675474255817950343644056379751168990001555470038563481412333624670931693637601409656606308568886977717783100131007184930854298775066603867654351270200163889895666896915564490381760166174960821772935173246492609365596923725598950101340805400489820049365164983473211387246411015283721648275706645449567506422718000673395209694262038865210502556573613840099848111725392617629901642598055009318497615618966618101787608700242900265994340444932242003523256353)] 17 12169750924244867371628973072062853013114299096558999554)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(72057594037927936, 12, 1226916633422982571286018274298637142554148127144115061544036799045718957564629250142967567785828903585796805958477179790199823180258296842341698289806260316353378832009022733103854106703115660726088750156583681629270100281600537513838786640976854576477347335087518033607717301865525364557519451458151340991776963114447058786120099723623769982292967498625638224739704856267823931210128692936947130233817870711667662768713515575604368164945953)] 3 532805679),(Sparse.frame 127 [(36028797018963968, 29, 1890194771685364029620346351396034927177665164532619758570203736368880528234061743915526653685805007732766070052839014538634116390556254420187129013636919171661479656793292068197219458097708277512209509398367851915954241240615906933032669249078254577961797524211389554291933741489536893684797316274218829001625303676307799672618230447403765632594520159550007885525463152363272148387963703124495723083257368759178319359338869027485638834917583518094406524824779427861445911508373920268580180484332756933653765146682715102898828651013061284276597525686313340696380636837113627111137860726386094430243549675474255817950343644056379751168990001555470038563481412333624670931693637601409656606308568886977717783100131007184930854298775066603867654351270200163889895666896915564490381760166174960821772935173246492609365596923725598950101340805400489820049365164983473211387246411015283721648275706645449567506422718000673395209694262038865210502556573613840099848111725392617629901642598055009318497615618966618101787608700242900265994340444932242003523256353)] 7 9375235088294971815983)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 113 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 17 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R04470

namespace NOTTKernel.R04470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R04470

namespace NOTTKernel.R04470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04470

namespace NOTTKernel.R04470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04470

namespace NOTTKernel.R04470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04470

namespace NOTTKernel.R04470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04470

namespace NOTTKernel.R04470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04470

namespace NOTTKernel.R04470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04470

namespace NOTTKernel.R04470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04470

namespace NOTTKernel.R04470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB006) (Sparse.both passB010 passB017)))
end NOTTKernel.R04470

namespace NOTTKernel.R04470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,11,171],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04470
