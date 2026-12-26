import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,23,215],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022776378876,[],[[129005912940000000,4,3,4],[118712265928200000,4,5,6],[37614091056590000,7,6,7],[23848931514350000000,1,8],[1379046662988000000000,5,7,8],[25307087640000000,1,0],[25307087640000000,1,1],[25307087640000000,1,2],[25307087640000000,1,3],[25307087640000000,1,4],[25307087640000000,1,5],[25307087640000000,1,6],[25307087640000000,1,7]]⟩
def wire : List Int := (([9,5,-22609643244577,32,0,0,0,2405138821543,0,0,1,1,0,2496524417400,0,1,0,-91385595857,2,1,0,2402608112779,0,1,0,2530708764,3,2,0,2493993708636,0,2,2,-182771191714,1,5061417528,5,2,1,2493993708636,0,1,1,5061417528,7,3,1,2671801834089] ++ ([0,2,5,-533424376359,3,-533424376359,9,2,1,1110018274616,0,1,1,2773012285568,11,3,1,1107487565852,0,2,9,7592126292,3,4159518428352,13,3,1,1107487565852,0,2,9,7592126292,5,4159518428352,15,4,1,1285295691305,0,3,13,-711232501812,11,-711232501812,7,5546024571136,23,4] ++ [1,6265781375901,0,1,7,-14375918167248,31,5,1,4879275233117,0,2,23,6932530713920,15,-17969897709060,39,4,1,1395725936448,0,1,7,5104303590564,47,5,1,9219793664,0,2,39,6932530713920,15,6380379488205,55,5,1,4989705478260,0,2,39,-17969897709060,23,6380379488205,63,6,1,3603199335476])) ++ (([0,3,55,8319036856704,47,-21563877250872,31,7656455385846,87,5,1,2667643457953,0,1,23,17990689589740,95,6,1,1281137315169,0,2,87,8319036856704,31,21588827507688,119,6,1,1391567560312,0,2,87,7656455385846,55,21588827507688,127,7,1,5061417528,0,3,119,9705542999488,95,8932531283487,63,25186965425636] ++ [151,5,1,7266566446820,0,1,23,-5003925354595,159,6,1,5880060304036,0,2,151,8319036856704,31,-6004710425514,183,6,1,5990490549179,0,2,151,7656455385846,55,-6004710425514,191,7,1,4603984406395,0,3,183,9705542999488,159,8932531283487,63,-7005495496433,215,6,1,3668428528872,0,2,151,21588827507688]) ++ ([87,-6004710425514,223,7,1,2281922386088,0,3,215,9705542999488,159,25186965425636,95,-7005495496433,247,7,1,2392352631231,0,3,215,8932531283487,183,25186965425636,119,-7005495496433,255,8,1,1005846488447,0,4,247,11092049142272,223,10208607181128,191,28785103343584,127,-8006280567352,471,7,1,2662582040425,0,1,215,7040925419129] ++ [479,8,1,1276075897641,0,2,471,11092049142272,223,8046771907576,503,8,1,1386506142784,0,2,471,10208607181128,247,8046771907576,511,9,1,0,0,3,503,12478555285056,479,11484683078769,255,9052618396023])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,471,479,503,511],32,511,-22609643244577,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2405138821543,0,13027791805831,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,471,479,503,511]⟩] (HAppend.hAppend [⟨1,2496524417400,0,13119177401688,[(0, -91385595857)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,471,479,503,511]⟩] [⟨2,2402608112779,0,14315320226466,[(0, 2530708764)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,471,479,503,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2493993708636,0,14498091418180,[(2, -182771191714),(1, 5061417528)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,471,479,503,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2493993708636,0,14498091418180,[(1, 5061417528)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,471,479,503,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2671801834089,0,16595830062776,[(5, -533424376359),(3, -533424376359)],[7,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,471,479,503,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1110018274616,0,10346165116120,[(1, 2773012285568)],[9,11,13,15,31,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1107487565852,0,10338572989828,[(9, 7592126292),(3, 4159518428352)],[11,15,31,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1107487565852,0,10338572989828,[(9, 7592126292),(5, 4159518428352)],[13,15,31,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1285295691305,0,11049805491640,[(13, -711232501812),(11, -711232501812),(7, 5546024571136)],[15,31,47,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6265781375901,0,36288595558602,[(7, -14375918167248)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255,471,479,503,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4879275233117,0,31567696619846,[(23, 6932530713920),(15, -17969897709060)],[31,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1395725936448,0,11601956717355,[(7, 5104303590564)],[39,47,55,63,119,127,183,191,247,255,503,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,9219793664,0,4669426003435,[(39, 6932530713920),(15, 6380379488205)],[47,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,4989705478260,0,32340708335847,[(39, -17969897709060),(23, 6380379488205)],[55,63,119,127,183,191,247,255,503,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3603199335476,0,26233303254307,[(55, 8319036856704),(47, -21563877250872),(31, 7656455385846)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,2667643457953,0,18297905968862,[(23, 17990689589740)],[87,95,119,127,215,223,247,255,471,479,503,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1281137315169,0,9978869112158,[(87, 8319036856704),(31, 21588827507688)],[95,127,223,255,479,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,1391567560312,0,10751880828159,[(87, 7656455385846),(55, 21588827507688)],[119,127,247,255,503,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,5061417528,0,1046337828671,[(119, 9705542999488),(95, 8932531283487),(63, 25186965425636)],[127,255,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,7266566446820,0,50555596084327,[(23, -5003925354595)],[151,159,183,191,215,223,247,255,471,479,503,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,5880060304036,0,44448191002787,[(151, 8319036856704),(31, -6004710425514)],[159,191,223,255,479,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,5990490549179,0,45331632963931,[(151, 7656455385846),(55, -6004710425514)],[183,191,247,255,503,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,4603984406395,0,37837721739607,[(183, 9705542999488),(159, 8932531283487),(63, -7005495496433)],[191,255,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,3668428528872,0,28966768576639,[(151, 21588827507688),(87, -6004710425514)],[215,223,247,255,471,479,503,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2281922386088,0,19261225577151,[(215, 9705542999488),(159, 25186965425636),(95, -7005495496433)],[223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,2392352631231,0,20144667538295,[(215, 8932531283487),(183, 25186965425636),(119, -7005495496433)],[247,255,503,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1005846488447,0,9052618396023,[(247, 11092049142272),(223, 10208607181128),(191, 28785103343584),(127, -8006280567352)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 215 (default : Site)) [⟨28,2662582040425,0,22576732221041,[(215, 7040925419129)],[471,479,503,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,1276075897641,0,11484683078769,[(471, 11092049142272),(223, 8046771907576)],[479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨30,1386506142784,0,12478555285056,[(471, 10208607181128),(247, 8046771907576)],[503,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,0,0,0,[(503, 12478555285056),(479, 11484683078769),(255, 9052618396023)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,471,479,503]⟩
def initial : Sparse.Cells := [(31, 230, 550651971312222),(30, 30, -218077086955274),(29, 40, -326803515096471),(28, 6, -97861495941589),(27, 160, -1186630351702153),(26, 24, -374589759882277),(25, 34, -569084558866098),(24, 6, -140107048456363),(23, 51, -1712212279231433),(22, 9, -343128100460940),(21, 14, -557132054756866),(20, 3, -127921622267945),(19, 51, -203765538883057),(18, 9, -108583028028723),(17, 14, -184619292658639),(16, 3, -58937777434940),(15, 28, -828203575077713),(14, 6, -202147581797449),(13, 11, -134872845526823),(12, 3, -54469180930724),(11, 11, -388115728378379),(10, 3, -112909846204160),(9, 8, -152244292643499),(8, 2, -38456873423128),(7, 3, -57087238722303),(6, 1, -19928016554866),(5, 3, -69782091702416),(4, 1, -22695967422906),(3, 2, -45485851150433),(2, 1, -22607112535813),(1, 1, -22701028840434),(0, 1, -22609643244577)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,31,[]⟩,⟨7,20,[]⟩]
def batchB002 : List Choice := [⟨9,58,[]⟩,⟨11,19,[]⟩]
def batchB004 : List Choice := [⟨13,17,[]⟩,⟨15,13,[]⟩,⟨23,0,[]⟩,⟨31,4,[]⟩,⟨39,8,[]⟩,⟨47,6,[]⟩,⟨55,4,[]⟩,⟨63,2,[]⟩,⟨87,6,[]⟩,⟨95,4,[]⟩,⟨119,2,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩,⟨255,0,[]⟩,⟨471,0,[]⟩,⟨479,0,[]⟩,⟨503,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R01737

namespace NOTTKernel.R01737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01737

namespace NOTTKernel.R01737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01737

namespace NOTTKernel.R01737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01737

namespace NOTTKernel.R01737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01737

namespace NOTTKernel.R01737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01737

namespace NOTTKernel.R01737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01737

namespace NOTTKernel.R01737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB004))
end NOTTKernel.R01737

namespace NOTTKernel.R01737
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,23,215],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01737
