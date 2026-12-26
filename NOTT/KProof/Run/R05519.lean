import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05519
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,13,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047183318120,[],[[332053979213800000,4,1,2],[27346799921100000,7,4,5],[17411290035800000,4,6,7],[3770667315394000000,27,8688],[58979147650000000,1,0],[58979147650000000,1,1],[58979147650000000,1,2],[58979147650000000,1,3],[58979147650000000,1,4],[58979147650000000,1,5],[58979147650000000,1,6],[58979147650000000,1,7]]⟩
def wire : List Int := (([8,6,-30765922818891,28,0,0,0,4059585930377,-22624003892364,0,1,1,0,4295423312480,-22624003892364,1,0,-235837382103,2,1,1,491412926607,0,1,0,3568173003770,3,2,1,727250308710,0,2,2,-471674764206,1,7136346007540,5,2,1,8048034605025,-22624003892364,1,1,-7505222585090,7,3,1,4479861601255] ++ ([0,2,5,10704519011310,3,-11257833877635,9,2,1,4289525397715,-22624003892364,1,1,11795829530,11,3,1,721352393945,0,2,9,10704519011310,3,17693744295,13,3,1,8054812109407,-22624003892364,2,9,-11295860135076,5,-20332513146,15,4,1,4486639105637,0,3,13,14272692015080,11,-15061146846768,7,-27110017528,23,4] ++ [1,1059578982342,0,1,7,13681130475652,31,5,1,1066356486724,0,2,23,-33887521910,15,17101413094565,37,3,1,10776816682370,-22624003892364,1,5,-8186346232035,39,4,1,7208643678600,0,2,37,14272692015080,7,-10915128309380,45,4,1,10783594186752,-22624003892364,2,37,-27110017528,13,-10915128309380,47,5,1,7228096602129])) ++ ([0,3,45,17777487923115,39,-97264617645,15,-13707287482460,55,5,1,3788361059687,0,2,39,17101413094565,23,-13643910386725,63,6,1,3807813983216,0,3,55,-116717541174,47,20521695713478,31,-16448744978952,77,4,1,7862125875138,-22624003892364,1,13,770744937076,79,5,1,4293952871368,0,2,77,17840865018850,15,963431171345] ++ ([95,6,1,873670252455,0,2,79,20521695713478,31,1156117405614,109,5,1,10590907952483,-22624003892364,2,77,-13643910386725,45,963431171345,111,6,1,7035410367860,0,3,109,21332985507738,79,-16448744978952,47,1156117405614,127,7,1,3615127748947,0,3,111,23941978332391,95,-19190202475444,63,1348803639883,175,6,1,3612968853182] ++ [0,1,47,21690766493682,191,7,1,192686234269,0,2,175,23941978332391,63,25305894242629,239,7,1,3420282618913,0,2,175,1348803639883,111,25305894242629,255,8,1,0,0,3,239,27362260951304,191,1541489874152,127,28921021991576])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,175,191,239,255],28,255,-30765922818891,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4059585930377,-22624003892364,15553097369485,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,4295423312480,-22624003892364,19592945137461,[(0, -235837382103)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,175,191,239,255]⟩] [⟨2,491412926607,0,11984924365715,[(0, 3568173003770)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,727250308710,0,12456599129921,[(2, -471674764206),(1, 7136346007540)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,8048034605025,-22624003892364,34750401102881,[(1, -7505222585090)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4479861601255,0,24045882091571,[(5, 10704519011310),(3, -11257833877635)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4289525397715,-22624003892364,23143424396936,[(1, 11795829530)],[9,11,13,15,31,45,47,63,77,79,95,109,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,721352393945,0,12438905385626,[(9, 10704519011310),(3, 17693744295)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,8054812109407,-22624003892364,41772744247474,[(9, -11295860135076),(5, -20332513146)],[13,15,31,45,47,63,77,79,95,109,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4486639105637,0,27500052232394,[(13, 14272692015080),(11, -15061146846768),(7, -27110017528)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1059578982342,0,10364751615919,[(7, 13681130475652)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1066356486724,0,10398639137829,[(23, -33887521910),(15, 17101413094565)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,10776816682370,-22624003892364,58104771685252,[(5, -8186346232035)],[37,39,45,47,55,63,109,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,7208643678600,0,43832079670172,[(37, 14272692015080),(7, -10915128309380)],[39,47,55,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,10783594186752,-22624003892364,64951722623340,[(37, -27110017528),(13, -10915128309380)],[45,47,63,109,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,7228096602129,0,47174234700225,[(45, 17777487923115),(39, -97264617645),(15, -13707287482460)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,3788361059687,0,26730666575607,[(39, 17101413094565),(23, -13643910386725)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3807813983216,0,26847384116781,[(55, -116717541174),(47, 20521695713478),(31, -16448744978952)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨18,7862125875138,-22624003892364,48093380248460,[(13, 770744937076)],[77,79,95,109,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4293952871368,0,30252515229610,[(77, 17840865018850),(15, 963431171345)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,873670252455,0,9730819516132,[(79, 20521695713478),(31, 1156117405614)],[95,127,255]⟩] (List.replicate 13 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,10590907952483,-22624003892364,74001140701671,[(77, -13643910386725),(45, 963431171345)],[109,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,7035410367860,0,52668155193933,[(109, 21332985507738),(79, -16448744978952),(47, 1156117405614)],[111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,3615127748947,0,28921021991576,[(111, 23941978332391),(95, -19190202475444),(63, 1348803639883)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,3612968853182,0,25483468206543,[(47, 21690766493682)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,192686234269,0,1541489874152,[(175, 23941978332391),(63, 25305894242629)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨26,3420282618913,0,27362260951304,[(175, 1348803639883),(111, 25305894242629)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 27362260951304),(191, 1541489874152),(127, 28921021991576)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(27, 177, 828554346369057),(26, 45, -784332489515839),(25, 48, -38503310490731),(24, 15, -318906618165534),(23, 84, -2083268957684733),(22, 30, -1244834753227420),(21, 5, -366153032113030),(20, 21, -284388945243039),(19, 10, -307052863838826),(18, 2, -124519657716346),(17, 33, -913820877317819),(16, 7, -200354649891788),(15, 15, -644268115570764),(14, 3, -217235847137269),(13, 4, -167018992234004),(12, 1, -69317332910483),(11, 11, -195270330000747),(10, 3, -60809578875869),(9, 8, -271170393315668),(8, 2, -126061147590498),(7, 3, -71784896644345),(6, 1, -53613968263828),(5, 3, -101852970302825),(4, 1, -61130986678448),(3, 2, -51534838772781),(2, 1, -27197749815121),(1, 1, -53625764093358),(0, 1, -53389926711255)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,67,[]⟩]
def batchB001 : List Choice := [⟨3,30,[]⟩,⟨5,25,[]⟩,⟨7,11,[]⟩]
def batchB004 : List Choice := [⟨9,35,[]⟩,⟨11,10,[]⟩,⟨13,8,[]⟩,⟨15,6,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩,⟨37,1,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨109,0,[]⟩]
def batchB020 : List Choice := [⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 batchB020))⟩
end NOTTKernel.R05519

namespace NOTTKernel.R05519
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05519

namespace NOTTKernel.R05519
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05519

namespace NOTTKernel.R05519
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05519

namespace NOTTKernel.R05519
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05519

namespace NOTTKernel.R05519
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05519

namespace NOTTKernel.R05519
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05519

namespace NOTTKernel.R05519
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05519

namespace NOTTKernel.R05519
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 passB020))
end NOTTKernel.R05519

namespace NOTTKernel.R05519
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,13,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05519
