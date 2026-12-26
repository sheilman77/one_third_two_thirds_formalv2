import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,5,69],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10045054968111,[],[[57050667489000000,4,4,5],[37994958997730000,7,5,6],[24066400714680000000,1,7],[1398487699319000000000,5,6,7],[1830501525563000,13,3,5,6],[56318710140000000,1,0],[56318710140000000,1,1],[56318710140000000,1,2],[56318710140000000,1,3],[56318710140000000,1,4],[56318710140000000,1,5],[56318710140000000,1,6]]⟩
def wire : List Int := ((([8,2,-18751884392774,39,0,0,0,2446063168564,0,0,1,1,0,2440431297550,0,1,0,5631871014,2,1,1,2481964183482,0,1,0,-35901014918,3,2,1,2476332312468,0,2,2,11263742028,1,-71802029836,5,2,1,4777651831744,0,1,1,-4674441068388,7,3,1,4855085732594] ++ [0,2,5,-232301702550,3,-7136260260378,9,2,1,604297900973,0,1,1,3672266793154,11,3,1,640198915891,0,2,9,-107703044754,3,5508400189731,13,3,1,2941518435167,0,2,9,-7011661602582,5,5508400189731,15,4,1,3018952336017,0,3,13,-309735603400,11,-9515013680504,7,7344533586308,18,2]) ++ ([1,1864292751647,0,1,2,1235342863670,19,3,1,1858660880633,0,2,18,16895613042,3,1853014295505,23,4,1,4237414300759,0,2,19,-9515013680504,7,2470685727340,27,4,1,22527484056,0,2,19,7344533586308,11,2470685727340,31,5,1,2401280904182,0,3,27,-11893767100630,23,9180666982885,15,3088357159175] ++ [39,4,1,2465068570440,0,1,7,9560068648616,47,5,1,628935173863,0,2,39,9180666982885,15,11950085810770,55,5,1,1847397138605,0,2,39,3088357159175,23,11950085810770,63,6,1,11263742028,0,3,55,11016800379462,47,3706028591010,31,14340102972924,69,3,1,5774540461865,0,1,5,-2990665890363])) ++ (([71,4,1,5851974362715,0,2,69,-309735603400,7,-3987554520484,77,4,1,3938407065288,0,2,69,7344533586308,13,-3987554520484,79,5,1,4015840966138,0,3,77,-387169504250,71,9180666982885,15,-4984443150605,87,5,1,5234302930880,0,2,71,3088357159175,23,-4984443150605,95,6,1,3398169534303,0,3] ++ [87,11016800379462,79,3706028591010,31,-5981331780726,103,5,1,3461957200561,0,2,71,11950085810770,39,-4984443150605,111,6,1,1625823803984,0,3,103,11016800379462,79,14340102972924,47,-5981331780726,119,6,1,2844285768726,0,3,103,3706028591010,87,14340102972924,55,-5981331780726,127,7,1,1008152372149,0,4,119,12852933776039]) ++ ([111,4323700022845,95,16730120135078,63,-6978220410847,197,4,1,4766388089716,0,1,69,4032609488596,199,5,1,4843821990566,0,2,197,-387169504250,71,5040761860745,205,5,1,2930254693139,0,2,197,9180666982885,77,5040761860745,207,6,1,3007688593989,0,3,205,-464603405100,199,11016800379462,79,6048914232894,215,6] ++ ([1,4226150558731,0,2,199,3706028591010,87,6048914232894,223,7,1,2390017162154,0,3,215,12852933776039,207,4323700022845,95,7057066605043,231,6,1,2453804828412,0,2,199,14340102972924,103,6048914232894,239,7,1,617671431835,0,3,231,12852933776039,207,16730120135078,111,7057066605043,247,7,1,1836133396577,0,3] ++ [231,4323700022845,215,16730120135078,119,7057066605043,255,8,1,0,0,4,247,14689067172616,239,4941371454680,223,19120137297232,127,8065218977192]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,197,199,205,207,215,223,231,239,247,255],39,255,-18751884392774,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2446063168564,0,9574215785393,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,197,199,205,207,215,223,231,239,247,255]⟩] [⟨1,2440431297550,0,9568583914379,[(0, 5631871014)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,197,199,205,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend [⟨2,2481964183482,0,11523684097738,[(0, -35901014918)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] [⟨3,2476332312468,0,11512420355710,[(2, 11263742028),(1, -71802029836)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4777651831744,0,21941777554456,[(1, -4674441068388)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,197,199,205,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4855085732594,0,23533762788856,[(5, -232301702550),(3, -7136260260378)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,604297900973,0,5896317121225,[(1, 3672266793154)],[9,11,13,15,27,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,640198915891,0,6004020165979,[(9, -107703044754),(3, 5508400189731)],[11,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2941518435167,0,16433377364725,[(9, -7011661602582),(5, 5508400189731)],[13,15,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,3018952336017,0,16743112968125,[(13, -309735603400),(11, -9515013680504),(7, 7344533586308)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,1864292751647,0,10894763637989,[(2, 1235342863670)],[18,19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,1858660880633,0,10877868024947,[(18, 16895613042),(3, 1853014295505)],[19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,4237414300759,0,24053884756577,[(19, -9515013680504),(7, 2470685727340)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,22527484056,0,3533334438639,[(19, 7344533586308),(11, 2470685727340)],[27,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2401280904182,0,15427101539269,[(27, -11893767100630),(23, 9180666982885),(15, 3088357159175)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2465068570440,0,13973694140240,[(7, 9560068648616)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,628935173863,0,4793027157355,[(39, 9180666982885),(15, 11950085810770)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1847397138605,0,12103798945807,[(39, 3088357159175),(23, 11950085810770)],[55,63,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,11263742028,0,1086998566345,[(55, 11016800379462),(47, 3706028591010),(31, 14340102972924)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨19,5774540461865,0,33295905114705,[(5, -2990665890363)],[69,71,77,79,87,95,103,111,119,127,197,199,205,207,215,223,231,239,247,255]⟩] (List.replicate 1 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,5851974362715,0,34965324249955,[(69, -309735603400),(7, -3987554520484)],[71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨21,3938407065288,0,25951371528397,[(69, 7344533586308),(13, -3987554520484)],[77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,4015840966138,0,26338541032647,[(77, -387169504250),(71, 9180666982885),(15, -4984443150605)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,5234302930880,0,35258255726155,[(71, 3088357159175),(23, -4984443150605)],[87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3398169534303,0,24795339112270,[(87, 11016800379462),(79, 3706028591010),(31, -5981331780726)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3461957200561,0,23015238439185,[(71, 11950085810770),(39, -4984443150605)],[103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1625823803984,0,11998438059723,[(103, 11016800379462),(79, 14340102972924),(47, -5981331780726)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,2844285768726,0,20918152753231,[(103, 3706028591010),(87, 14340102972924),(55, -5981331780726)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨28,1008152372149,0,8065218977192,[(119, 12852933776039),(111, 4323700022845),(95, 16730120135078),(63, -6978220410847)],[127,255]⟩] (List.replicate 69 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨29,4766388089716,0,30387555167543,[(69, 4032609488596)],[197,199,205,207,215,223,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨30,4843821990566,0,32134408203643,[(197, -387169504250),(71, 5040761860745)],[199,207,215,223,231,239,247,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨31,2930254693139,0,21206888184658,[(197, 9180666982885),(77, 5040761860745)],[205,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨32,3007688593989,0,21671491589758,[(205, -464603405100),(199, 11016800379462),(79, 6048914232894)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨33,4226150558731,0,31419187307694,[(199, 3706028591010),(87, 6048914232894)],[215,223,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨34,2390017162154,0,19120137297232,[(215, 12852933776039),(207, 4323700022845),(95, 7057066605043)],[223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨35,2453804828412,0,17794305230719,[(199, 14340102972924),(103, 6048914232894)],[231,239,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨36,617671431835,0,4941371454680,[(231, 12852933776039),(207, 16730120135078),(111, 7057066605043)],[239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨37,1836133396577,0,14689067172616,[(231, 4323700022845),(215, 16730120135078),(119, 7057066605043)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨38,0,0,0,[(247, 14689067172616),(239, 4941371454680),(223, 19120137297232),(127, 8065218977192)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,197,199,205,207,215,223,231,239,247]⟩
def initial : Sparse.Cells := [(38, 350, 1514919347619900),(37, 53, -368733486718851),(36, 69, -70093213539838),(35, 12, -130960531204062),(34, 84, -1042884698771972),(33, 15, -317621688835715),(32, 24, -387929615044281),(31, 4, -65115673093571),(30, 5, -116806722729262),(29, 1, -22378749991915),(28, 144, -890327509554143),(27, 26, -406471200710502),(26, 33, -339844353812254),(25, 7, -128196722969678),(24, 45, -951464199307776),(23, 10, -279834251390443),(22, 15, -349966520991768),(21, 3, -67039875666776),(20, 4, -114203850676077),(19, 1, -26411359480511),(18, 40, -143132724299140),(17, 9, -113951470190157),(16, 11, -88105607512916),(15, 3, -46839886084866),(14, 20, -367795223970815),(13, 6, -63737901227444),(12, 6, -148077170447436),(11, 3, -51424094557230),(10, 1, -17552442544022),(9, 8, -164408408862865),(8, 2, -39997940731605),(7, 3, -41759464611158),(6, 1, -15073985728606),(5, 3, -75520092030714),(4, 1, -23420693590148),(3, 2, -37594576217260),(2, 1, -18787785407692),(1, 1, -18746252521760),(0, 1, -18751884392774)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,37,[]⟩,⟨3,22,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩]
def batchB004 : List Choice := [⟨9,32,[]⟩,⟨11,17,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨18,15,[]⟩,⟨19,11,[]⟩]
def batchB010 : List Choice := [⟨23,4,[]⟩,⟨27,6,[]⟩,⟨31,2,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨197,0,[]⟩,⟨199,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB010))⟩
end NOTTKernel.R01989

namespace NOTTKernel.R01989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01989

namespace NOTTKernel.R01989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01989

namespace NOTTKernel.R01989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01989

namespace NOTTKernel.R01989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01989

namespace NOTTKernel.R01989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01989

namespace NOTTKernel.R01989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01989

namespace NOTTKernel.R01989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB010))
end NOTTKernel.R01989

namespace NOTTKernel.R01989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,5,69],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01989
