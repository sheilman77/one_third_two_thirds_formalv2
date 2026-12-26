import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,3,35],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036089431714,[],[[11857478030830000,7,2,3],[209060524610300000,4,3,4],[349008406478800000,4,4,5],[20957608792050000000,1,6],[1142957639923000000000,5,5,6],[51556331020000000,1,0],[51556331020000000,1,1],[51556331020000000,1,2],[51556331020000000,1,3],[51556331020000000,1,4],[51556331020000000,1,5]]⟩
def wire : List Int := (([7,2,-15105537267842,31,0,0,0,2126694677814,0,0,1,1,0,2568452723085,0,1,0,-441758045271,2,1,1,2527813226545,0,1,0,-401118548731,3,2,1,4366607031656,0,2,2,-3677587610222,1,-3596308617142,5,2,1,1082831670444,0,1,1,2971242105282,7,3,1,2880985979015] ++ ([0,2,5,-5394462925713,3,4456863157923,9,2,1,1506243585047,0,1,1,2124418276076,11,3,1,3304397893618,0,2,9,-5394462925713,3,3186627414114,13,3,1,20622532406,0,2,9,4456863157923,5,3186627414114,15,4,1,1818776840977,0,3,13,-7192617234284,11,5942484210564,7,4248836552152,18,2] ++ [1,716904592926,0,1,2,3621817267238,19,3,1,2555698398037,0,2,18,-5516381415333,3,5432725900857,23,4,1,1070077345396,0,2,19,5942484210564,7,7243634534476,27,4,1,1493489259999,0,2,19,4248836552152,11,7243634534476,31,5,1,7868207358,0,3,27,7428105263205,23,5311045690190,15,9054543168095])) ++ (([35,3,1,5311542063580,0,1,3,-2834805095772,39,4,1,3825921010939,0,2,35,5942484210564,7,-3779740127696,43,4,1,4249332925542,0,2,35,4248836552152,11,-3779740127696,47,5,1,2763711872901,0,3,43,7428105263205,39,5311045690190,15,-4724675159620,51,4,1,3500633429961,0,2,35,7243634534476] ++ [19,-3779740127696,55,5,1,2015012377320,0,3,51,7428105263205,39,9054543168095,23,-4724675159620,59,5,1,2438424291923,0,3,51,5311045690190,43,9054543168095,27,-4724675159620,63,6,1,952803239282,0,4,59,8913726315846,55,6373254828228,47,10865451801714,31,-5669610191544,99,4,1,4358738824298,0,1,35,3811212957128]) ++ ([103,5,1,2873117771657,0,2,99,7428105263205,39,4764016196410,107,5,1,3296529686260,0,2,99,5311045690190,43,4764016196410,111,6,1,1810908633619,0,3,107,8913726315846,103,6373254828228,47,5716819435692,115,5,1,2547830190679,0,2,99,9054543168095,51,4764016196410,119,6,1,1062209138038,0,3] ++ [115,8913726315846,103,10865451801714,55,5716819435692,123,6,1,1485621052641,0,3,115,6373254828228,107,10865451801714,59,5716819435692,127,7,1,0,0,4,123,10399347368487,119,7435463966266,111,12676360435333,63,6669622674974])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127],31,127,-15105537267842,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2126694677814,0,8578049891366,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (HAppend.hAppend [⟨1,2568452723085,0,9019807936637,[(0, -441758045271)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] [⟨2,2527813226545,0,10358978236089,[(0, -401118548731)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4366607031656,0,17686268285041,[(2, -3677587610222),(1, -3596308617142)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1082831670444,0,6048565831355,[(1, 2971242105282)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2880985979015,0,13554692708096,[(5, -5394462925713),(3, 4456863157923)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1506243585047,0,7318801575164,[(1, 2124418276076)],[9,11,13,15,27,31,43,47,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3304397893618,0,15671752281111,[(9, -5394462925713),(3, 3186627414114)],[11,15,27,31,43,47,59,63,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,20622532406,0,2861938417241,[(9, 4456863157923),(5, 3186627414114)],[13,15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1818776840977,0,10054555651525,[(13, -7192617234284),(11, 5942484210564),(7, 4248836552152)],[15,31,47,63,111,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,716904592926,0,6737160968851,[(2, 3621817267238)],[18,19,23,27,31,51,55,59,63,115,119,123,127]⟩] [⟨11,2555698398037,0,12253542384184,[(18, -5516381415333),(3, 5432725900857)],[19,23,27,31,51,55,59,63,115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1070077345396,0,6311058173620,[(19, 5942484210564),(7, 7243634534476)],[23,31,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,1493489259999,0,8428117746635,[(19, 4248836552152),(11, 7243634534476)],[27,31,59,63,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,7868207358,0,1000012483430,[(27, 7428105263205),(23, 5311045690190),(15, 9054543168095)],[31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,5311542063580,0,27714617300883,[(3, -2834805095772)],[35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,3825921010939,0,22097420671297,[(35, 5942484210564),(7, -3779740127696)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,4249332925542,0,24637892158915,[(35, 4248836552152),(11, -3779740127696)],[43,47,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,2763711872901,0,17535074476688,[(43, 7428105263205),(39, 5311045690190),(15, -4724675159620)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3500633429961,0,20470982766407,[(35, 7243634534476),(19, -3779740127696)],[51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,2015012377320,0,13042877503202,[(51, 7428105263205),(39, 9054543168095),(23, -4724675159620)],[55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,2438424291923,0,15583348990820,[(51, 5311045690190),(43, 9054543168095),(27, -4724675159620)],[59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,952803239282,0,6669622674974,[(59, 8913726315846),(55, 6373254828228),(47, 10865451801714),(31, -5669610191544)],[63,127]⟩] (List.replicate 35 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,4358738824298,0,25403733450207,[(35, 3811212957128)],[99,103,107,111,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,2873117771657,0,18300915767980,[(99, 7428105263205),(39, 4764016196410)],[103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,3296529686260,0,21264799170201,[(99, 5311045690190),(43, 4764016196410)],[107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,1810908633619,0,12676360435333,[(107, 8913726315846),(103, 6373254828228),(47, 5716819435692)],[111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,2547830190679,0,16349190282112,[(99, 9054543168095),(51, 4764016196410)],[115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,1062209138038,0,7435463966266,[(115, 8913726315846),(103, 10865451801714),(55, 5716819435692)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,1485621052641,0,10399347368487,[(115, 6373254828228),(107, 10865451801714),(59, 5716819435692)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,0,0,0,[(123, 10399347368487),(119, 7435463966266),(111, 12676360435333),(63, 6669622674974)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123]⟩
def initial : Sparse.Cells := [(30, 162, 506441532319975),(29, 30, -168564831028695),(28, 30, -113944694044908),(27, 7, -80158888698832),(26, 32, -241039477584872),(25, 7, -99543796590858),(24, 7, -88535086811180),(23, 2, -36375031634338),(22, 70, -377570926242976),(21, 16, -201002203119671),(20, 16, -175174076328888),(19, 5, -85713024382734),(18, 18, -262872212033808),(17, 5, -97610937318950),(16, 5, -90836346685302),(15, 2, -43997457548594),(14, 20, -65300061665765),(13, 6, -61158134751692),(12, 6, -52689896459632),(11, 3, -44863615520004),(10, 1, -11884838549335),(9, 8, -100323281519571),(8, 2, -18355439672831),(7, 3, -50771932491572),(6, 1, -13422877037037),(5, 3, -47384637174748),(4, 1, -12576053207831),(3, 2, -38327847357050),(2, 1, -15506655816573),(1, 1, -15547295313113),(0, 1, -15105537267842)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,0,[]⟩,⟨5,11,[]⟩,⟨7,4,[]⟩,⟨9,11,[]⟩,⟨11,4,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨18,7,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01871

namespace NOTTKernel.R01871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01871

namespace NOTTKernel.R01871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01871

namespace NOTTKernel.R01871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01871

namespace NOTTKernel.R01871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01871

namespace NOTTKernel.R01871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01871

namespace NOTTKernel.R01871
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,3,35],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01871
