import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,13,511],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041303344961,[],[[92129570159700000,4,6,7],[41413044482060000,7,7,8],[20747825585990000000,1,9],[2070652224103000000000,5,8,9],[796095401992000,13,5,7,8],[41303344960000000,1,0],[41303344960000000,1,1],[41303344960000000,1,2],[41303344960000000,1,3],[41303344960000000,1,4],[41303344960000000,1,5],[41303344960000000,1,6],[41303344960000000,1,7],[41303344960000000,1,8]]⟩
def wire : List Int := ((([10,2,-20981630961448,38,0,0,0,2111955569060,0,0,1,1,0,2107825234564,0,1,0,4130334496,2,1,1,2107825234564,0,1,0,4130334496,3,2,1,2103694900068,0,2,2,8260668992,1,8260668992,5,2,1,2103694900068,0,1,1,8260668992,7,3,1,2099564565572] ++ [0,2,5,12391003488,3,12391003488,9,2,1,2103694900068,0,1,1,8260668992,11,3,1,2099564565572,0,2,9,12391003488,3,12391003488,13,3,1,5199538010277,0,2,9,-9287529330627,5,-9287529330627,15,4,1,5195407675781,0,3,13,16521337984,11,-12383372440836,7,-12383372440836,23,4]) ++ ([1,2162504558153,0,1,7,-251759970324,31,5,1,5325417995439,0,2,23,-15814567186430,15,-650051598290,35,3,1,1303469163580,0,1,3,2400677209464,39,4,1,1299338829084,0,2,35,16521337984,7,3200902945952,43,4,1,1299338829084,0,2,35,16521337984,11,3200902945952,47,5,1,4395181939293] ++ [0,3,43,-15479215551045,39,-15479215551045,15,4001128682440,55,5,1,1362278821665,0,2,39,-314699962905,23,4001128682440,63,6,1,4525192258951,0,3,55,-18977480623716,47,-780061917948,31,4801354418928,87,5,1,1170008194984,0,1,23,4962481815845,95,6,1,4332921632270,0,2,87,-18977480623716,31,5954978179014])) ++ (([119,6,1,369782458496,0,2,87,4801354418928,55,5954978179014,127,7,1,3532695895782,0,3,119,-22140394061002,95,5601580155416,63,6947474542183,159,6,1,1800982768649,0,1,31,21146611360740,191,7,1,1000757032161,0,2,159,5601580155416,63,24671046587530,223,7,1,808486405480,0,2,159,6947474542183] ++ [95,24671046587530,255,8,1,8260668992,0,3,223,6401805891904,191,7939970905352,127,28195481814320,269,4,1,5195407675781,0,1,13,16521337984,271,5,1,5191277341285,0,2,269,20651672480,15,20651672480,287,6,1,5321287660943,0,2,271,-780061917948,31,24782006976,303,6,1,4391051604797,0,2]) ++ ([271,4801354418928,47,24782006976,319,7,1,4521061924455,0,3,303,-910072237606,287,5601580155416,63,28912341472,351,7,1,4328791297774,0,2,287,6947474542183,95,28912341472,383,8,1,3528565561286,0,3,351,6401805891904,319,7939970905352,127,33042675968,415,7,1,1796852434153,0,2,287,24671046587530,159,28912341472] ++ [447,8,1,996626697665,0,3,415,6401805891904,319,28195481814320,191,33042675968,479,8,1,804356070984,0,3,415,7939970905352,351,28195481814320,223,33042675968,511,9,1,4130334496,0,4,479,7202031628392,447,8932467268521,383,31719917041110,255,37173010464,1023,10,1,0,0,1,511,41303344960])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,1023],38,1023,-20981630961448,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2111955569060,0,14203431875787,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,1023]⟩] [⟨1,2107825234564,0,14199301541291,[(0, 4130334496)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend [⟨2,2107825234564,0,14199301541291,[(0, 4130334496)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩] [⟨3,2103694900068,0,14191040872299,[(2, 8260668992),(1, 8260668992)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2103694900068,0,14987136274291,[(1, 8260668992)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2099564565572,0,14974745270803,[(5, 12391003488),(3, 12391003488)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2103694900068,0,19643510328753,[(1, 8260668992)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2099564565572,0,19631119325265,[(9, 12391003488),(3, 12391003488)],[11,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5199538010277,0,33940837889945,[(9, -9287529330627),(5, -9287529330627)],[13,15,31,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,5195407675781,0,33924316551961,[(13, 16521337984),(11, -12383372440836),(7, -12383372440836)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2162504558153,0,15897400343515,[(7, -251759970324)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5325417995439,0,34574368150251,[(23, -15814567186430),(15, -650051598290)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1303469163580,0,11790363662835,[(3, 2400677209464)],[35,39,43,47,55,63,119,127,191,255,303,319,383,447,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1299338829084,0,11773842324851,[(35, 16521337984),(7, 3200902945952)],[39,47,55,63,119,127,191,255,303,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,1299338829084,0,16430216379313,[(35, 16521337984),(11, 3200902945952)],[43,47,63,127,191,255,303,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4395181939293,0,31909431930358,[(43, -15479215551045),(39, -15479215551045),(15, 4001128682440)],[47,63,127,191,255,303,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,1362278821665,0,12088542287756,[(39, -314699962905),(23, 4001128682440)],[55,63,119,127,191,255,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4525192258951,0,32689493848306,[(55, -18977480623716),(47, -780061917948),(31, 4801354418928)],[63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,1170008194984,0,10934918527670,[(23, 4962481815845)],[87,95,119,127,223,255,351,383,479,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,4332921632270,0,31151328834858,[(87, -18977480623716),(31, 5954978179014)],[95,127,223,255,351,383,479,511,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,369782458496,0,6133564108742,[(87, 4801354418928),(55, 5954978179014)],[119,127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3532695895782,0,28273958169744,[(119, -22140394061002),(95, 5601580155416),(63, 6947474542183)],[127,255,383,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,1800982768649,0,13427756789511,[(31, 21146611360740)],[159,191,223,255,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1000757032161,0,8018447260776,[(159, 5601580155416),(63, 24671046587530)],[191,255,447,511,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,808486405480,0,6480282247328,[(159, 6947474542183),(95, 24671046587530)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,8260668992,0,78476355424,[(223, 6401805891904),(191, 7939970905352),(127, 28195481814320)],[255,511,1023]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,5195407675781,0,39094942220766,[(13, 16521337984)],[269,271,287,303,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨27,5191277341285,0,39074290548286,[(269, 20651672480),(15, 20651672480)],[271,287,303,319,351,383,415,447,479,511,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,5321287660943,0,39854352466234,[(271, -780061917948),(31, 24782006976)],[287,319,351,383,415,447,479,511,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,4391051604797,0,36259180190195,[(271, 4801354418928),(47, 24782006976)],[303,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,4521061924455,0,37169252427801,[(303, -910072237606),(287, 5601580155416),(63, 28912341472)],[319,383,447,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,4328791297774,0,35438816787672,[(287, 6947474542183),(95, 28912341472)],[351,383,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨32,3528565561286,0,31761220386070,[(351, 6401805891904),(319, 7939970905352),(127, 33042675968)],[383,511,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,1796852434153,0,15183305878704,[(287, 24671046587530),(159, 28912341472)],[415,447,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨34,996626697665,0,8973770613481,[(415, 6401805891904),(319, 28195481814320),(191, 33042675968)],[447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨35,804356070984,0,7243334973352,[(415, 7939970905352),(351, 28195481814320),(223, 33042675968)],[479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨36,4130334496,0,41303344960,[(479, 7202031628392),(447, 8932467268521),(383, 31719917041110),(255, 37173010464)],[511,1023]⟩] (HAppend.hAppend (List.replicate 511 (default : Site)) [⟨37,0,0,0,[(511, 41303344960)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511]⟩
def initial : Sparse.Cells := [(37, 576, 2826889342531526),(36, 576, 2803098615834566),(35, 92, -204229286162264),(34, 166, -712550877491378),(33, 32, -330884612275846),(32, 183, -4365296766753954),(31, 35, -975771676400704),(30, 86, -2645734123554753),(29, 28, -836384975151764),(28, 21, -705115585945256),(27, 10, -320795803449460),(26, 2, -60480495901206),(25, 135, 130035894919842),(24, 25, -139319996857378),(23, 48, -367187414679691),(22, 11, -144179040424912),(21, 62, -1652740316785425),(20, 11, -130262354026134),(19, 14, -416957828621899),(18, 3, -48738381326853),(17, 37, -1197454479702965),(16, 8, -143567861388177),(15, 18, -564048792017152),(14, 5, -90371920846584),(13, 5, -90371920846584),(12, 2, -37137125496992),(11, 11, -376791765393052),(10, 3, -63625826774388),(9, 8, -260521824273054),(8, 2, -60513538577174),(7, 3, -62870546863416),(6, 1, -20969239957960),(5, 3, -62870546863416),(4, 1, -20969239957960),(3, 2, -41938479915920),(2, 1, -20977500626952),(1, 1, -20977500626952),(0, 1, -20981630961448)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,47,[]⟩,⟨3,37,[]⟩]
def batchB002 : List Choice := [⟨5,31,[]⟩,⟨7,23,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,12,[]⟩,⟨31,0,[]⟩,⟨35,14,[]⟩]
def batchB011 : List Choice := [⟨39,8,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨87,4,[]⟩,⟨95,0,[]⟩,⟨119,1,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB011))⟩
end NOTTKernel.R04727

namespace NOTTKernel.R04727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04727

namespace NOTTKernel.R04727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04727

namespace NOTTKernel.R04727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04727

namespace NOTTKernel.R04727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04727

namespace NOTTKernel.R04727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04727

namespace NOTTKernel.R04727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04727

namespace NOTTKernel.R04727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB011))
end NOTTKernel.R04727

namespace NOTTKernel.R04727
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,13,511],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04727
