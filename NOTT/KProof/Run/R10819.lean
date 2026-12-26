import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10819
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,0,3,3,15,3],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008170300237,[],[[38355893887600000,0,5,6],[42125348221650000,8,1,2],[1980288138917000000000,5,2,5],[17878712772800000,7,5,6],[163574682276300000,6,6],[11671857480000000,1,0],[11671857480000000,1,1],[11671857480000000,1,2],[11671857480000000,1,3],[11671857480000000,1,4],[11671857480000000,1,5],[11671857480000000,1,6]]⟩
def wire : List Int := (([7,3,-8892810000045,24,0,0,0,3624205261914,0,0,1,1,1,3623038076166,0,1,0,1167185748,3,2,1,5835928738,0,1,1,7234404294856,4,1,1,3874996620497,0,1,0,-250791358583,5,2,1,3873829434749,0,2,4,2334371496,1,-501582717166,7,3,1,256627287321] ++ [0,2,5,10851606442284,3,-752374075749,11,3,1,4668742990,0,1,3,3501557244,15,4,1,255460101573,0,2,11,-1003165434332,7,4668742992,19,3,1,4668742990,0,1,3,3501557244,23,4,1,255460101573,0,2,19,-1003165434332,7,4668742992,27,4,1,3501557242,0,2]) ++ ([19,4668742992,11,4668742992,31,5,1,254292915825,0,3,27,-1253956792915,23,5835928740,15,5835928740,47,5,1,2334371495,0,1,15,1265628650390,63,6,1,1167185747,0,2,47,7003114488,31,1518754380468,67,3,1,4668742991,0,1,3,387060496117,71,4,1,255460101574,0,2] ++ ([67,-1003165434332,7,388227681864,75,4,1,3501557243,0,2,67,4668742992,11,388227681864,79,5,1,254292915826,0,3,75,-1253956792915,71,5835928740,15,389394867611,83,4,1,3501557243,0,2,67,4668742992,19,388227681864,87,5,1,254292915826,0,3,83,-1253956792915,71,5835928740,23,389394867611] ++ [91,5,1,2334371495,0,3,83,5835928740,75,5835928740,27,389394867611,95,6,1,253125730078,0,4,91,-1504748151498,87,7003114488,79,7003114488,31,390562053358,111,6,1,1167185748,0,2,79,1518754380468,47,7003114482,127,7,1,0,0,3,111,8170300236,95,1771880110546,63,8170300229])))
def view : Image := ⟨[0,1,3,4,5,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127],24,127,-8892810000045,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3624205261914,0,7516709668622,[],[0,1,3,4,5,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] [⟨1,3623038076166,0,7515542482874,[(0, 1167185748)],[1,3,5,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨2,5835928738,0,281138188018,[(1, 7234404294856)],[3,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] [⟨3,3874996620497,0,12139411621879,[(0, -250791358583)],[4,5,7,15,23,31,47,63,71,79,87,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨4,3873829434749,0,12137077250383,[(4, 2334371496),(1, -501582717166)],[5,7,15,23,31,47,63,71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,256627287321,0,1285470808099,[(5, 10851606442284),(3, -752374075749)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,4668742990,0,277636630774,[(3, 3501557244)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,255460101573,0,1280802065107,[(11, -1003165434332),(7, 4668742992)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,4668742990,0,277636630774,[(3, 3501557244)],[19,23,27,31,63,83,87,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,255460101573,0,1532760609437,[(19, -1003165434332),(7, 4668742992)],[23,31,63,87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,3501557242,0,272967887782,[(19, 4668742992),(11, 4668742992)],[27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,254292915825,0,1526924680697,[(27, -1253956792915),(23, 5835928740),(15, 5835928740)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,2334371495,0,15173414717,[(15, 1265628650390)],[47,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1167185747,0,8170300229,[(47, 7003114488),(31, 1518754380468)],[63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,4668742991,0,277636630780,[(3, 387060496117)],[67,71,75,79,83,87,91,95,111,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,255460101574,0,1532760609444,[(67, -1003165434332),(7, 388227681864)],[71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,3501557243,0,272967887788,[(67, 4668742992),(11, 388227681864)],[75,79,91,95,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,254292915826,0,1526924680704,[(75, -1253956792915),(71, 5835928740),(15, 389394867611)],[79,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,3501557243,0,272967887788,[(67, 4668742992),(19, 388227681864)],[83,87,91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,254292915826,0,1778883225034,[(83, -1253956792915),(71, 5835928740),(23, 389394867611)],[87,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,2334371495,0,267131959048,[(83, 5835928740),(75, 5835928740),(27, 389394867611)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨21,253125730078,0,1771880110546,[(91, -1504748151498),(87, 7003114488),(79, 7003114488),(31, 390562053358)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,1167185748,0,8170300236,[(79, 1518754380468),(47, 7003114482)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(111, 8170300236),(95, 1771880110546),(63, 8170300229)],[127]⟩]))))))).toArray,[1,3,4,5,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111]⟩
def initial : Sparse.Cells := [(23, 64, 52136242352634),(22, 14, 12702932468256),(21, 36, -33450485581350),(20, 6, -7558040109558),(19, 10, -5691349999142),(18, 2, -2531018560665),(17, 10, -5691349999142),(16, 2, -2531018560665),(15, 4, -349552641281),(14, 1, -1270178023324),(13, 14, 8867343079562),(12, 4, 3178726204790),(11, 10, -9526939387860),(10, 2, -3298136438410),(9, 4, -1883788396770),(8, 1, -1653736962197),(7, 4, -1883788396770),(6, 1, -1653736962197),(5, 3, 759107770783),(4, 2, -18534492518595),(3, 1, -9143601358628),(2, 1, -1657238519441),(1, 1, -8891642814297),(0, 1, -8892810000045)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,19,[]⟩]
def batchB001 : List Choice := [⟨3,136,[]⟩]
def batchB002 : List Choice := [⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,21,[]⟩,⟨15,0,[]⟩,⟨19,20,[]⟩,⟨23,0,[]⟩,⟨27,4,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨67,20,[]⟩,⟨71,0,[]⟩,⟨75,4,[]⟩,⟨79,0,[]⟩,⟨83,4,[]⟩,⟨87,0,[]⟩,⟨91,1,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10819

namespace NOTTKernel.R10819
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10819

namespace NOTTKernel.R10819
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10819

namespace NOTTKernel.R10819
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10819

namespace NOTTKernel.R10819
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10819

namespace NOTTKernel.R10819
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 20, 1032294746564605335790308910078192051734155399398017663994876672959808966262322616571313077313390702836585400429464843543069723704943739084905923350540150678003444380747028473535521097854294551011749804897197307960659846264620261756019578418133178608679834838330541558736859678984809449729841517841828956615219307749269931933355499311777898593248297999313657062629550382810606394369263120240234708916231958641505348114353963578372336449424423980922732721431219746131626191293729958835395475947704555381101570001898546257588588458799175792067082524939753679138601748557961940769374541122235218525979597632915397079817031216441504515469204831438571960696855)] 8 13757658220487563328641027)]
theorem rootB001 : Sparse.beginGate view 3 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 12, 1554942735175511315721628847655118470089252840483114625198827047525050690031422464214958798007512326377806543631618647608991771709001156019441291810114349724716947361026696322396727998838309166385909198663802924354089695351527897910129211059975370273204049016305098051564000189849609494912850536287717103909477306867589811030816639580732174421251572988038592287880822096919625236484980215371939863)] 2 186443),(Sparse.frame 127 [(562949953421312, 20, 1032294746564605335790308910078192051734155399398017663994876672959808966262322616571313077313390702836585400429464843543069723704943739084905923350540150678003444380747028473535521097854294551011749804897197307960659846264620261756019578418133178608679834838330541558736859678984809449729841517841828956615219307749269931933355499311777898593248297999313657062629550382810606394369263120240234708916231958641505348114353963578372336449424423980922732721431219746131626191293729958835395475947704555381101570001898546257588588458799175792067082524939753679138601748557961940769374541122235218525979597632915397079817031216441504515469204831438571960696855)] 6 3280081324693575699)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 136 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 40 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10819

namespace NOTTKernel.R10819
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10819

namespace NOTTKernel.R10819
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10819

namespace NOTTKernel.R10819
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10819

namespace NOTTKernel.R10819
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,0,3,3,15,3],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10819
