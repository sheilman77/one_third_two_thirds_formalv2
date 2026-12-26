import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06861
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007446521849,[],[[646185517077900000,0,4,5],[39378405326100000,4,3,4],[2918960919650000,7,4,5],[101119364229100000,4,5,6],[9025625810450000,7,6,7],[46935423033000000000,25,7,20,173],[9308152310000000,1,0],[9308152310000000,1,1],[9308152310000000,1,2],[9308152310000000,1,3],[9308152310000000,1,4],[9308152310000000,1,5],[9308152310000000,1,6],[9308152310000000,1,7]]⟩
def wire : List Int := ((([8,1,-9187452364890,36,0,0,0,946154982504,0,0,1,1,1,945224167273,0,1,0,930815231,2,1,1,1169556096792,0,1,0,-223401114288,3,2,1,1197292760639,0,2,2,-55473327694,1,-504137186732,5,2,1,1119126501937,0,1,1,-347804669328,7,3,1,1371195095303] ++ [0,2,5,-756205780098,3,-521707003992,11,3,1,773910413070,0,1,3,1270147042707,15,4,1,1021427644893,0,2,11,-990068927292,7,1399069801640,21,3,1,1118865395267,0,1,5,783320010,23,4,1,1370933988633,0,2,21,-1008274373464,7,1044426680,31,5,1,1021166538223,0,2]) ++ ([23,1748837252050,15,1305533350,37,3,1,325283239222,0,1,5,8843384958924,39,4,1,577351832588,0,2,37,-1008274373464,7,9637228221639,47,5,1,227584382178,0,2,39,1748837252050,15,10431071484354,53,4,1,325022132552,0,2,37,1044426680,21,3175373050860,55,5,1,577090725918,0,3] ++ [53,-1260342966830,39,1305533350,23,3969216313575,63,6,1,227323275508,0,3,55,2098604702460,47,1566640020,31,4763059576290,79,5,1,831181064231,0,1,15,951232903310,95,6,1,830919957561,0,2,79,1566640020,31,1141479483972,111,6,1,37337801516,0,2,79,11224914747069,47,1141479483972,127,7])) ++ (([1,37076694846,0,3,111,1827746690,95,5556902839005,63,1331726064634,130,2,1,1132479401946,0,1,2,74153389692,131,3,1,1160216065793,0,2,130,-83209991541,3,111230084538,135,4,1,1334118400457,0,2,131,-695609338656,7,148306779384,139,4,1,736833718224,0,2,131,1693529390276,11,148306779384] ++ [143,5,1,984350950047,0,3,139,-1237586159115,135,1748837252050,15,185383474230,151,5,1,1333857293787,0,2,135,1305533350,23,185383474230,159,6,1,984089843377,0,3,151,2098604702460,143,1566640020,31,222460169076,167,5,1,540275137742,0,2,135,10431071484354,39,185383474230,175,6,1,190507687332]) ++ ([0,3,167,2098604702460,143,11224914747069,47,222460169076,183,6,1,540014031072,0,3,167,1566640020,151,4763059576290,55,222460169076,191,7,1,190246580662,0,4,183,2448372152870,175,1827746690,159,5556902839005,63,259536863922,207,6,1,794104369385,0,2,143,1141479483972,79,222460169076,223,7,1,793843262715] ++ [0,3,207,1827746690,159,1331726064634,95,259536863922,239,7,1,261106670,0,3,207,12018758009784,175,1331726064634,111,259536863922,255,8,1,0,0,4,239,2088853360,223,6350746101720,191,1521972645296,127,296613558768])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,207,223,239,255],36,255,-9187452364890,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,946154982504,0,5295883875805,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,207,223,239,255]⟩] [⟨1,945224167273,0,5294953060574,[(0, 930815231)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,131,135,139,143,151,159,167,175,183,191,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,1169556096792,0,6617309520763,[(0, -223401114288)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,207,223,239,255]⟩] [⟨3,1197292760639,0,6672782848457,[(2, -55473327694),(1, -504137186732)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,131,135,139,143,151,159,167,175,183,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1119126501937,0,5642757729902,[(1, -347804669328)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,135,143,151,159,167,175,183,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1371195095303,0,7697205066117,[(5, -756205780098),(3, -521707003992)],[7,15,23,31,39,47,55,63,79,95,111,127,135,143,151,159,167,175,183,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,773910413070,0,5402635805750,[(3, 1270147042707)],[11,15,31,47,63,79,95,111,127,139,143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1021427644893,0,6392704733042,[(11, -990068927292),(7, 1399069801640)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1118865395267,0,5641974409892,[(5, 783320010)],[21,23,31,53,55,63,95,127,151,159,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1370933988633,0,7696160639437,[(21, -1008274373464),(7, 1044426680)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1021166538223,0,6391399199692,[(23, 1748837252050),(15, 1305533350)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,325283239222,0,2143668079840,[(5, 8843384958924)],[37,39,47,53,55,63,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,577351832588,0,3151942453304,[(37, -1008274373464),(7, 9637228221639)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,227584382178,0,1403105201254,[(39, 1748837252050),(15, 10431071484354)],[47,63,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,325022132552,0,2466601359032,[(37, 1044426680),(21, 3175373050860)],[53,55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,577090725918,0,3726944325862,[(53, -1260342966830),(39, 1305533350),(23, 3969216313575)],[55,63,127,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,227323275508,0,1628339623402,[(55, 2098604702460),(47, 1566640020),(31, 4763059576290)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,831181064231,0,5855083037793,[(15, 951232903310)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,830919957561,0,5853516397773,[(79, 1566640020),(31, 1141479483972)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,37337801516,0,261625717282,[(79, 11224914747069),(47, 1141479483972)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,37076694846,0,296613558768,[(111, 1827746690),(95, 5556902839005),(63, 1331726064634)],[127,255]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨21,1132479401946,0,7453175363941,[(2, 74153389692)],[130,131,135,139,143,151,159,167,175,183,191,207,223,239,255]⟩] [⟨22,1160216065793,0,7536385355482,[(130, -83209991541),(3, 111230084538)],[131,135,139,143,151,159,167,175,183,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,1334118400457,0,8734709907806,[(131, -695609338656),(7, 148306779384)],[135,143,151,159,167,175,183,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,736833718224,0,5842855965206,[(131, 1693529390276),(11, 148306779384)],[139,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,984350950047,0,7080442124321,[(139, -1237586159115),(135, 1748837252050),(15, 185383474230)],[143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨26,1333857293787,0,8733404374456,[(135, 1305533350),(23, 185383474230)],[151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,984089843377,0,7078875484301,[(151, 2098604702460),(143, 1566640020),(31, 222460169076)],[159,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨28,540275137742,0,3432419620454,[(135, 10431071484354),(39, 185383474230)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,190507687332,0,1333814917994,[(167, 2098604702460),(143, 11224914747069),(47, 222460169076)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨30,540014031072,0,3970344798166,[(167, 1566640020),(151, 4763059576290),(55, 222460169076)],[183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,190246580662,0,1521972645296,[(183, 2448372152870),(175, 1827746690),(159, 5556902839005),(63, 259536863922)],[191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨32,794104369385,0,6352573848410,[(143, 1141479483972),(79, 222460169076)],[207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,793843262715,0,6350746101720,[(207, 1827746690),(159, 1331726064634),(95, 259536863922)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨34,261106670,0,2088853360,[(207, 12018758009784),(175, 1331726064634),(111, 259536863922)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨35,0,0,0,[(239, 2088853360),(223, 6350746101720),(191, 1521972645296),(127, 296613558768)],[255]⟩])))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,207,223,239]⟩
def initial : Sparse.Cells := [(35, 324, 315877717714095),(34, 70, 252775886892893),(33, 70, -515399673167547),(32, 21, -160498155589162),(31, 128, -79140366466945),(30, 30, -89329176963610),(29, 35, 73391001316512),(28, 10, -437774399260),(27, 35, -296412299904898),(26, 10, -100767523129075),(25, 16, -139739741236799),(24, 5, -39593925183467),(23, 6, -60487274683362),(22, 3, -28354435455214),(21, 1, -9336700089486),(20, 56, 1520565711198),(19, 14, 37245194602981),(18, 14, -108771528711075),(17, 5, -40134386941295),(16, 28, -42063658190190),(15, 10, -37994743289135),(14, 2, -7048066681500),(13, 9, 10981692453183),(12, 4, -3278462518942),(11, 1, -690941260063),(10, 9, -78918290325628),(9, 4, -41029615542733),(8, 1, -9533542898977),(7, 5, -44890551457845),(6, 2, -16616691457849),(5, 3, -30490931550332),(4, 1, -9534326218987),(3, 2, -19156985543263),(2, 1, -9410853479178),(1, 1, -9186521549659),(0, 1, -9187452364890)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,27,[]⟩,⟨2,17,[]⟩,⟨3,15,[]⟩,⟨5,17,[]⟩,⟨7,11,[]⟩]
def batchB005 : List Choice := [⟨11,11,[5]⟩,⟨15,10,[]⟩,⟨21,14,[10,11]⟩,⟨23,9,[6]⟩,⟨31,6,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,5,[2]⟩,⟨95,3,[1]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨130,9,[]⟩,⟨131,8,[]⟩]
def batchB022 : List Choice := [⟨135,6,[]⟩,⟨139,5,[]⟩,⟨143,4,[]⟩,⟨151,2,[]⟩,⟨159,2,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨207,2,[]⟩,⟨223,1,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB005 batchB022))⟩
end NOTTKernel.R06861

namespace NOTTKernel.R06861
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06861

namespace NOTTKernel.R06861
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06861

namespace NOTTKernel.R06861
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06861

namespace NOTTKernel.R06861
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06861

namespace NOTTKernel.R06861
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06861

namespace NOTTKernel.R06861
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06861

namespace NOTTKernel.R06861
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB005 passB022))
end NOTTKernel.R06861

namespace NOTTKernel.R06861
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06861
