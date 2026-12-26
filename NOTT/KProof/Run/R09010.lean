import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,21,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039631568356,[],[[30293273477300000,7,5,6],[339297025961200000,4,6,7],[217227372077000000000,5,4,7],[31801463951310000000,1,8],[184732133046000000000,5,7,8],[44035075950000000,1,0],[44035075950000000,1,1],[44035075950000000,1,2],[44035075950000000,1,3],[44035075950000000,1,4],[44035075950000000,1,5],[44035075950000000,1,6],[44035075950000000,1,7]]⟩
def wire : List Int := (([9,7,-30824006559792,33,0,0,0,3215374455888,0,0,1,1,0,3210970948293,0,1,0,4403507595,2,1,0,3210970948293,0,1,0,4403507595,3,2,1,3206567440698,0,2,2,8807015190,1,8807015190,5,2,1,4423742359954,0,1,1,-2425542823322,7,3,1,4419338852359] ++ ([0,2,5,13210522785,3,-3638314234983,11,3,1,3202163933103,0,1,3,13210522785,15,4,1,4414935344764,0,2,11,-4851085646644,7,17614030380,21,3,1,4416624476151,0,1,5,21353651409,23,4,1,4412220968556,0,2,21,17614030380,7,28471535212,31,5,1,4407817460961,0,2] ++ [23,22017537975,15,35589419015,47,5,1,628265177161,0,1,15,18933350838015,63,6,1,621147293358,0,2,47,42707302818,31,22720021005618,69,3,1,3808687705578,0,1,5,1845163963128,71,4,1,3804284197983,0,2,69,17614030380,7,2460218617504,79,5,1,3799880690388,0,2,71,22017537975])) ++ (([15,3075273271880,85,4,1,3801569821775,0,2,69,28471535212,21,2460218617504,87,5,1,3797166314180,0,3,85,22017537975,71,35589419015,23,3075273271880,95,6,1,3792762806585,0,3,87,26421045570,79,42707302818,31,3690327926256,111,6,1,13210522785,0,2,79,22720021005618,47,3690327926256,127,7] ++ [1,6092638982,0,3,111,49825186621,95,26506691173221,63,4305382580632,149,4,1,7405946099254,0,1,21,-11957286492412,151,5,1,7401542591659,0,2,149,22017537975,23,-14946608115515,159,6,1,7397139084064,0,2,151,26421045570,31,-17935929738618,191,7,1,3610468916461,0,2,159,26506691173221,63,-20925251361721]) ++ ([213,5,1,6790891444878,0,2,149,3075273271880,85,-14946608115515,215,6,1,6786487937283,0,3,213,26421045570,151,3690327926256,87,-17935929738618,223,7,1,6782084429688,0,3,215,30824553165,159,4305382580632,95,-20925251361721,255,8,1,2995414262085,0,3,223,30293361340824,191,4920437235008,127,-23914572984824,415,7] ++ [1,4401724821979,0,1,159,20967899834595,447,8,1,615054654376,0,2,415,30293361340824,191,23963314096680,479,8,1,3786670167603,0,2,415,4920437235008,223,23963314096680,511,9,1,0,0,3,479,34080031508427,447,5535491889384,255,26958728358765])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,415,447,479,511],33,511,-30824006559792,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3215374455888,0,20892994723759,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3210970948293,0,20888591216164,[(0, 4403507595)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,415,447,479,511]⟩] [⟨2,3210970948293,0,20888591216164,[(0, 4403507595)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3206567440698,0,20879784200974,[(2, 8807015190),(1, 8807015190)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4423742359954,0,25748483877998,[(1, -2425542823322)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4419338852359,0,25735273355213,[(5, 13210522785),(3, -3638314234983)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,3202163933103,0,20866573678189,[(3, 13210522785)],[11,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4414935344764,0,25717659324833,[(11, -4851085646644),(7, 17614030380)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,4416624476151,0,30109190528546,[(5, 21353651409)],[21,23,31,63,85,87,95,127,149,151,159,191,213,215,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4412220968556,0,30091576498166,[(21, 17614030380),(7, 28471535212)],[23,31,63,87,95,127,151,159,191,215,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4407817460961,0,30069558960191,[(23, 22017537975),(15, 35589419015)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,628265177161,0,6784308486818,[(15, 18933350838015)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,621147293358,0,7349537954573,[(47, 42707302818),(31, 22720021005618)],[63,127,191,255,447,511]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3808687705578,0,25853633134535,[(5, 1845163963128)],[69,71,79,85,87,95,111,127,213,215,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,3804284197983,0,25836019104155,[(69, 17614030380),(7, 2460218617504)],[71,79,87,95,111,127,215,223,255,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,3799880690388,0,25814001566180,[(71, 22017537975),(15, 3075273271880)],[79,95,111,127,223,255,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨16,3801569821775,0,29599285130707,[(69, 28471535212),(21, 2460218617504)],[85,87,95,127,213,215,223,255,479,511]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,3797166314180,0,29577267592732,[(85, 22017537975),(71, 35589419015),(23, 3075273271880)],[87,95,127,215,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,3792762806585,0,29550846547162,[(87, 26421045570),(79, 42707302818),(31, 3690327926256)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,13210522785,0,3093980560562,[(79, 22720021005618),(47, 3690327926256)],[111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,6092638982,0,3044155373941,[(111, 49825186621),(95, 26506691173221),(63, 4305382580632)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨21,7405946099254,0,56053935742830,[(21, -11957286492412)],[149,151,159,191,213,215,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,7401542591659,0,56031918204855,[(149, 22017537975),(23, -14946608115515)],[151,159,191,215,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,7397139084064,0,56005497159285,[(151, 26421045570),(31, -17935929738618)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,3610468916461,0,29498805986064,[(159, 26506691173221),(63, -20925251361721)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨25,6790891444878,0,57309335298324,[(149, 3075273271880),(85, -14946608115515)],[213,215,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,6786487937283,0,57282914252754,[(213, 26421045570),(151, 3690327926256),(87, -17935929738618)],[215,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,6782084429688,0,57252089699589,[(215, 30824553165),(159, 4305382580632),(95, -20925251361721)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,2995414262085,0,26958728358765,[(223, 30293361340824),(191, 4920437235008),(127, -23914572984824)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨29,4401724821979,0,35828853230208,[(159, 20967899834595)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,615054654376,0,5535491889384,[(415, 30293361340824),(191, 23963314096680)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,3786670167603,0,34080031508427,[(415, 4920437235008),(223, 23963314096680)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(479, 34080031508427),(447, 5535491889384),(255, 26958728358765)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(32, 260, 1103667744461706),(31, 74, -1860295545991266),(30, 42, -135297594034344),(29, 14, -416296636225936),(28, 144, -3537208990152570),(27, 60, -2950683876856242),(26, 18, -846189298958338),(25, 3, -134134105659457),(24, 28, -814080811286984),(23, 14, -709847233910266),(22, 5, -240196413125415),(21, 1, -45181078716522),(20, 56, -388602137888864),(19, 14, -139818160797608),(18, 28, -869570503945268),(17, 10, -311030385555276),(16, 2, -62135083983785),(15, 9, -284042087542219),(14, 4, -126131867926213),(13, 1, -31399981912391),(12, 14, -182373734737718),(11, 5, -78707901937231),(10, 9, -308359558365139),(9, 4, -135250919484808),(8, 1, -33223792224110),(7, 5, -173374656127306),(6, 2, -61595171028444),(5, 3, -102130155896714),(4, 1, -33245145875519),(3, 2, -61621592074014),(2, 1, -30819603052197),(1, 1, -30819603052197),(0, 1, -30824006559792)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,57,[]⟩,⟨5,32,[]⟩]
def batchB002 : List Choice := [⟨7,28,[]⟩,⟨11,38,[]⟩]
def batchB004 : List Choice := [⟨15,30,[]⟩,⟨21,10,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨47,20,[]⟩,⟨63,4,[]⟩,⟨69,10,[]⟩]
def batchB011 : List Choice := [⟨71,8,[]⟩,⟨79,6,[]⟩,⟨85,4,[]⟩,⟨87,3,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB011))⟩
end NOTTKernel.R09010

namespace NOTTKernel.R09010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09010

namespace NOTTKernel.R09010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09010

namespace NOTTKernel.R09010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09010

namespace NOTTKernel.R09010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09010

namespace NOTTKernel.R09010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09010

namespace NOTTKernel.R09010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09010

namespace NOTTKernel.R09010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09010

namespace NOTTKernel.R09010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB011))
end NOTTKernel.R09010

namespace NOTTKernel.R09010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,21,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09010
