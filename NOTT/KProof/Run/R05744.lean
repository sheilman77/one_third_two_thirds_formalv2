import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,13,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003011769855,[],[[288659951292500000,0,1,2],[43577015111500000,0,3,4],[422048737717200000,0,4,5],[134437129523700000,0,6,7],[55638583177500000,4,1,2],[556385831775000000,27,8688],[3764712320000000,1,0],[3764712320000000,1,1],[3764712320000000,1,2],[3764712320000000,1,3],[3764712320000000,1,4],[3764712320000000,1,5],[3764712320000000,1,6],[3764712320000000,1,7]]⟩
def wire : List Int := (([8,6,-7600818733717,24,0,0,0,599902490183,-3338314990650,0,1,1,0,640030907505,-3338314990650,1,0,-40128417322,2,1,1,2635298623,0,1,0,597267191560,3,2,1,42763715945,0,2,2,-80256834644,1,1194534383120,5,2,1,1155535379495,-3338314990650,1,1,1855590568945,7,3,1,558268187935] ++ [0,2,5,1791801574680,3,-1546513415970,9,2,1,639654436273,-3338314990650,1,1,752942464,11,3,1,42387244713,0,2,9,1791801574680,3,1129413696,13,3,1,1155158908263,-3338314990650,2,9,1340086096955,5,1129413696,15,4,1,557891716703,0,3,13,2389068766240,11,-2062017887960,7,1505884928,23,4]) ++ ([1,557891716703,0,1,7,437276036043,31,5,1,557515245471,0,2,23,1882356160,15,1882356160,39,4,1,557891716703,0,1,7,4221993262100,47,5,1,557515245471,0,2,39,1882356160,15,4222369733332,55,5,1,557515245471,0,2,39,437652507275,23,1882356160,63,6,1,557138774239] ++ ([0,3,55,2258827392,47,2258827392,31,2258827392,77,4,1,1154782437031,-3338314990650,1,13,1505884928,79,5,1,557515245471,0,2,77,2986335957800,15,1882356160,95,6,1,557138774239,0,2,79,2258827392,31,2258827392,111,6,1,557138774239,0,2,79,4222746204564,47,2258827392,127,7] ++ [1,556762303007,0,3,111,2635298624,95,2635298624,63,2635298624,183,6,1,752942464,0,1,55,4684945113279,191,7,1,376471232,0,2,183,2635298624,63,5241707416286,255,8,1,0,0,2,191,3011769856,127,4454098424056])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,183,191,255],24,255,-7600818733717,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,599902490183,-3338314990650,2916996788884,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,183,191,255]⟩] [⟨1,640030907505,-3338314990650,3594520815088,[(0, -40128417322)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,2635298623,0,2319729597324,[(0, 597267191560)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend [⟨3,42763715945,0,2399986431968,[(2, -80256834644),(1, 1194534383120)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1155535379495,-3338314990650,6254182365840,[(1, 1855590568945)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,558268187935,0,4462380791160,[(5, 1791801574680),(3, -1546513415970)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,639654436273,-3338314990650,4190658592952,[(1, 752942464)],[9,11,13,15,31,47,63,77,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,42387244713,0,2398857018272,[(9, 1791801574680),(3, 1129413696)],[11,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1155158908263,-3338314990650,6849943672472,[(9, 1340086096955),(5, 1129413696)],[13,15,31,47,63,77,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,557891716703,0,4460874906232,[(13, 2389068766240),(11, -2062017887960),(7, 1505884928)],[15,31,47,63,79,95,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,557891716703,0,4460874906232,[(7, 437276036043)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,557515245471,0,4458992550072,[(23, 1882356160),(15, 1882356160)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,557891716703,0,4460874906232,[(7, 4221993262100)],[39,47,55,63,111,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,557515245471,0,4458992550072,[(39, 1882356160),(15, 4222369733332)],[47,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,557515245471,0,4458992550072,[(39, 437652507275),(23, 1882356160)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,557138774239,0,4456733722680,[(55, 2258827392),(47, 2258827392),(31, 2258827392)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨16,1154782437031,-3338314990650,7445328507872,[(13, 1505884928)],[77,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,557515245471,0,4458992550072,[(77, 2986335957800),(15, 1882356160)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,557138774239,0,4456733722680,[(79, 2258827392),(31, 2258827392)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,557138774239,0,4456733722680,[(79, 4222746204564),(47, 2258827392)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,556762303007,0,4454098424056,[(111, 2635298624),(95, 2635298624),(63, 2635298624)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨21,752942464,0,5647068480,[(55, 4684945113279)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,376471232,0,3011769856,[(183, 2635298624),(63, 5241707416286)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 3011769856),(127, 4454098424056)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,183,191]⟩
def initial : Sparse.Cells := [(23, 104, 31195928607543),(22, 34, 22669879722889),(21, 6, 2172477196260),(20, 70, -303363240974370),(19, 21, -44969285244830),(18, 21, -132292209712097),(17, 10, -59574484437213),(16, 2, -18757953491462),(15, 28, -126286216921123),(14, 6, -25937193483414),(13, 11, -27647109954569),(12, 3, -7950823197774),(11, 11, -72765160650116),(10, 3, -19304974875945),(9, 8, -53480891691931),(8, 2, -18760965261318),(7, 3, -19376354951223),(6, 1, -10978509199225),(5, 3, -20616802984074),(4, 1, -9123671572744),(3, 2, -13530221144720),(2, 1, -7003551542157),(1, 1, -10979262141689),(0, 1, -10939133724367)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,180,[]⟩]
def batchB001 : List Choice := [⟨3,68,[]⟩]
def batchB002 : List Choice := [⟨5,34,[]⟩,⟨7,16,[]⟩]
def batchB004 : List Choice := [⟨9,54,[]⟩,⟨11,14,[]⟩,⟨13,16,[]⟩,⟨15,8,[]⟩]
def batchB008 : List Choice := [⟨23,6,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB008)))⟩
end NOTTKernel.R05744

namespace NOTTKernel.R05744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05744

namespace NOTTKernel.R05744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05744

namespace NOTTKernel.R05744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05744

namespace NOTTKernel.R05744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 18, 421420955559261087431219943097908504476379771607353799628280106247034272058320210779060315417207795386475985175915839735234708230521745674738311216217351344921110603627808552262549007499209899510933869389074170860782079737743213676043275373182999662933096744790097924258115388106241234742292826798793633100636981879919940777943153854053819724488010319844615929440400186782271348686748024869371472026831148728942806242493039394343155524200017728627700094094235056468342442833220333696001330613912356566069468110896746591486413365730171462294314658973661360253239236051545604646732436782145806051411931673113619585066254359)] 13 517439297556710946293322861739284520507394)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 9, 119557155265037431634117104948848093391517026335330795228867135239218914929102840911390053204486783918413642194040968742563178300941498176172439514434690538173071296574528603879343282529092528512157916654689717015500311545243486311882690140698106577519863910765287861112678905168425739045044928364188469391685066775)] 1 95),(Sparse.frame 126 [(9007199254740992, 18, 5450557542349346390036279133121278997864560881755087995093697343744783689385835580921055751803708411599150735136118460534894969637306778660296351969733986174539113910022654235757993465511790196329166791466864627771957814216263666539648361660713282531122048621745628807597220478558558865371957344028218592154309160085846485290959860547639344348681111003750024658132837159441978243974205930960996214150275016623987130113535810403150014017889707411643057559720667076843536145100605070834174952685335202812616904479380548572275850241827468492632931689969734922786905651430135392714757338238993739123508777388768349971658353059528727)] 3 398620703),(Sparse.frame 127 [(4503599627370496, 18, 421420955559261087431219943097908504476379771607353799628280106247034272058320210779060315417207795386475985175915839735234708230521745674738311216217351344921110603627808552262549007499209899510933869389074170860782079737743213676043275373182999662933096744790097924258115388106241234742292826798793633100636981879919940777943153854053819724488010319844615929440400186782271348686748024869371472026831148728942806242493039394343155524200017728627700094094235056468342442833220333696001330613912356566069468110896746591486413365730171462294314658973661360253239236051545604646732436782145806051411931673113619585066254359)] 12 252655907010112766744786553583635019779)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 180 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 84 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05744

namespace NOTTKernel.R05744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05744

namespace NOTTKernel.R05744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05744

namespace NOTTKernel.R05744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05744

namespace NOTTKernel.R05744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05744

namespace NOTTKernel.R05744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05744

namespace NOTTKernel.R05744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB008)))
end NOTTKernel.R05744

namespace NOTTKernel.R05744
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,13,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05744
