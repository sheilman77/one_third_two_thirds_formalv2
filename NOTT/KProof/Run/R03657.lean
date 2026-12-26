import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,7,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10066754430543,[],[[35373146703510000,7,4,5],[335462513867000000,4,5,6],[18928758589740000000,1,7],[1223528635822000000000,5,6,7],[83443038180000000,1,0],[83443038180000000,1,1],[83443038180000000,1,2],[83443038180000000,1,3],[83443038180000000,1,4],[83443038180000000,1,5],[83443038180000000,1,6]]⟩
def wire : List Int := (([8,2,-15547326230459,31,0,0,0,1951285985698,0,0,1,1,0,1942941681880,0,1,0,8344303818,2,1,1,3066357953291,0,1,0,-1115071967593,3,2,1,3058013649473,0,2,2,16688607636,1,-2230143935186,5,2,1,1934597378062,0,1,1,16688607636,7,3,1,4517414691573] ++ ([0,2,5,-7748451940533,3,-4378203126300,9,2,1,1934597378062,0,1,1,16688607636,11,3,1,3049669345655,0,2,9,-3345215902779,3,25032911454,13,3,1,1926253074244,0,2,9,25032911454,5,25032911454,15,4,1,4509070387755,0,3,13,-10331269254044,11,-5837604168400,7,33377215272,23,4] ++ [1,92556156089,0,1,7,17699434141936,31,5,1,84211852271,0,2,23,41721519090,15,22124292677420,34,2,1,2996486471059,0,1,2,139742964464,35,3,1,2988142167241,0,2,34,25032911454,3,209614446696,39,4,1,4447543209341,0,2,35,-5837604168400,7,279485928928,43,4,1,2979797863423])) ++ (([0,2,35,33377215272,11,279485928928,47,5,1,4439198905523,0,3,43,-7297005210500,39,41721519090,15,349357411160,55,5,1,22684673857,0,2,39,22124292677420,23,349357411160,63,6,1,14340370039,0,3,55,50065822908,47,26549151212904,31,419228893392,71,4,1,5172421544686,0,1,7,-2620027412452] ++ [79,5,1,5164077240868,0,2,71,41721519090,15,-3275034265565,87,5,1,747563009202,0,2,71,22124292677420,23,-3275034265565,95,6,1,739218705384,0,3,87,50065822908,79,26549151212904,31,-3930041118678,103,5,1,5102550062454,0,2,71,349357411160,39,-3275034265565,111,6,1,5094205758636,0,3]) ++ ([103,50065822908,79,419228893392,47,-3930041118678,119,6,1,677691526970,0,3,103,26549151212904,87,419228893392,55,-3930041118678,127,7,1,669347223152,0,4,119,58410126726,111,30974009748388,95,489100375624,63,-4585047971791,207,6,1,4494730017716,0,1,79,4016083338912,223,7,1,69871482232,0,2,207,30974009748388] ++ [95,4685430562064,239,7,1,4424858535484,0,2,207,489100375624,111,4685430562064,255,8,1,0,0,3,239,35398868283872,223,558971857856,127,5354777785216])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255],31,255,-15547326230459,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1951285985698,0,11145168160350,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,1942941681880,0,11136823856532,[(0, 8344303818)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] [⟨2,3066357953291,0,14507072670765,[(0, -1115071967593)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3058013649473,0,14490384063129,[(2, 16688607636),(1, -2230143935186)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1934597378062,0,11120135248896,[(1, 16688607636)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4517414691573,0,18868587189429,[(5, -7748451940533),(3, -4378203126300)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1934597378062,0,13007015041647,[(1, 16688607636)],[9,11,13,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3049669345655,0,17475647215837,[(9, -3345215902779),(3, 25032911454)],[11,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1926253074244,0,12981982130193,[(9, 25032911454),(5, 25032911454)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4509070387755,0,23313251384237,[(13, -10331269254044),(11, -5837604168400),(7, 33377215272)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,92556156089,0,1169153047493,[(7, 17699434141936)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,84211852271,0,1188958706817,[(23, 41721519090),(15, 22124292677420)],[31,63,95,127,223,255]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2996486471059,0,17131517056807,[(2, 139742964464)],[34,35,39,43,47,55,63,103,111,119,127,239,255]⟩] (HAppend.hAppend [⟨13,2988142167241,0,17106484145353,[(34, 25032911454),(3, 209614446696)],[35,39,43,47,55,63,103,111,119,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,4447543209341,0,22944088313753,[(35, -5837604168400),(7, 279485928928)],[39,47,55,63,103,111,119,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,2979797863423,0,20021875815829,[(35, 33377215272),(11, 279485928928)],[43,47,63,111,127,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,4439198905523,0,27318881026329,[(43, -7297005210500),(39, 41721519090),(15, 349357411160)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,22684673857,0,819795636333,[(39, 22124292677420),(23, 349357411160)],[55,63,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,14340370039,0,769729813425,[(55, 50065822908),(47, 26549151212904),(31, 419228893392)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5172421544686,0,27418760920248,[(7, -2620027412452)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,5164077240868,0,31793553632824,[(71, 41721519090),(15, -3275034265565)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,747563009202,0,5294468242828,[(71, 22124292677420),(23, -3275034265565)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,739218705384,0,5244402419920,[(87, 50065822908),(79, 26549151212904),(31, -3930041118678)],[95,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,5102550062454,0,31962339124846,[(71, 349357411160),(39, -3275034265565)],[103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,5094205758636,0,36328787533604,[(103, 50065822908),(79, 419228893392),(47, -3930041118678)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,677691526970,0,5413187911942,[(103, 26549151212904),(87, 419228893392),(55, -3930041118678)],[119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,669347223152,0,5354777785216,[(119, 58410126726),(111, 30974009748388),(95, 489100375624),(63, -4585047971791)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨27,4494730017716,0,31532981606244,[(79, 4016083338912)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,69871482232,0,558971857856,[(207, 30974009748388),(95, 4685430562064)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,4424858535484,0,35398868283872,[(207, 489100375624),(111, 4685430562064)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 35398868283872),(223, 558971857856),(127, 5354777785216)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,207,223,239]⟩
def initial : Sparse.Cells := [(30, 222, 1444543802670089),(29, 51, -1107197949177711),(28, 39, 130885153073142),(27, 11, -244944268039029),(26, 132, -113116253807710),(25, 24, -64683814226143),(24, 40, -1055051007753106),(23, 9, -226513773125429),(22, 28, -96076741857889),(21, 6, -31097978504745),(20, 11, -289121184767061),(19, 3, -74302069201737),(18, 40, 32040185406652),(17, 9, -13159426804355),(16, 20, -465877337720540),(15, 6, -102786918299504),(14, 6, -133609570563782),(13, 3, -50493228880985),(12, 1, -16522655233588),(11, 11, -24968184560017),(10, 3, -13343684538573),(9, 8, -188744005998074),(8, 2, -30994520815102),(7, 3, -53232278851119),(6, 1, -15522293319005),(5, 3, -66441986964381),(4, 1, -15522293319005),(3, 2, -34414835452243),(2, 1, -16662398198052),(1, 1, -15538981926641),(0, 1, -15547326230459)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,8,[]⟩,⟨3,12,[]⟩,⟨5,15,[]⟩,⟨7,13,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,21,[]⟩,⟨31,3,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩]
def batchB018 : List Choice := [⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB018)⟩
end NOTTKernel.R03657

namespace NOTTKernel.R03657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03657

namespace NOTTKernel.R03657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03657

namespace NOTTKernel.R03657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03657

namespace NOTTKernel.R03657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03657

namespace NOTTKernel.R03657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03657

namespace NOTTKernel.R03657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB018)
end NOTTKernel.R03657

namespace NOTTKernel.R03657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,7,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03657
