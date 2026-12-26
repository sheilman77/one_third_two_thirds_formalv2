import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,21,149],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047136992696,[],[[25218780720620000,7,5,6],[301697949633200000,4,6,7],[833106313102000000000,5,4,7],[21891106268620000000,1,8],[1444162935274000000000,5,7,8],[52374436330000000,1,0],[52374436330000000,1,1],[52374436330000000,1,2],[52374436330000000,1,3],[52374436330000000,1,4],[52374436330000000,1,5],[52374436330000000,1,6],[52374436330000000,1,7]]⟩
def wire : List Int := ((([9,7,-20911250456022,37,0,0,0,2231010175924,0,0,1,1,0,2225772732291,0,1,0,5237443633,2,1,0,2225772732291,0,1,0,5237443633,3,2,1,2220535288658,0,2,2,10474887266,1,10474887266,5,2,1,3900090503904,0,1,1,-3348635543226,7,3,1,3894853060271] ++ [0,2,5,15712330899,3,-5022953314839,11,3,1,2215297845025,0,1,3,15712330899,15,4,1,3889615616638,0,2,11,-6697271086452,7,20949774532,21,3,1,3892439476674,0,1,5,22953081690,23,4,1,3887202033041,0,2,21,20949774532,7,30604108920,31,5,1,3881964589408,0,2]) ++ ([23,26187218165,15,38255136150,47,5,1,735687306132,0,1,15,15769641552530,63,6,1,728036278902,0,2,47,45906163380,31,18923569863036,69,3,1,3180115528669,0,1,5,2159924925705,71,4,1,3174878085036,0,2,69,20949774532,7,2879899900940,79,5,1,3169640641403,0,2,71,26187218165] ++ [15,3599874876175,85,4,1,3172464501439,0,2,69,30604108920,21,2879899900940,87,5,1,3167227057806,0,3,85,26187218165,71,38255136150,23,3599874876175,95,6,1,3161989614173,0,3,87,31424661798,79,45906163380,31,4319849851410,111,6,1,15712330897,0,2,79,18923569863036,47,4319849851410,127,7])) ++ (([1,8061303667,0,3,111,53557190610,95,22077498173542,63,5039824826645,149,4,1,4629325864595,0,1,21,-2947545551684,151,5,1,4624088420962,0,2,149,26187218165,23,-3684431939605,159,6,1,4618850977329,0,2,151,31424661798,31,-4421318327526,191,7,1,1464922666823,0,2,159,22077498173542,63,-5158204715447] ++ [213,5,1,3909350889360,0,2,149,3599874876175,85,-3684431939605,215,6,1,3904113445727,0,3,213,31424661798,151,4319849851410,87,-4421318327526,223,7,1,3898876002094,0,3,215,36662105431,159,5039824826645,95,-5158204715447,255,8,1,744947691588,0,3,223,25231426484048,191,5759799801880,127,-5895091103368,405,5]) ++ ([1,3884378173007,0,1,149,3724738457940,407,6,1,3879140729374,0,2,405,31424661798,151,4469686149528,415,7,1,3873903285741,0,2,407,36662105431,159,5214633841116,447,8,1,719974975235,0,2,415,25231426484048,191,5959581532704,469,6,1,3164403197772,0,2,405,4319849851410,213,4469686149528,471,7] ++ [1,3159165754139,0,3,469,36662105431,407,5039824826645,215,5214633841116,479,8,1,3153928310506,0,3,471,41899549064,415,5759799801880,223,5959581532704,511,9,1,0,0,3,479,28385354794554,447,6479774777115,255,6704529224292])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,405,407,415,447,469,471,479,511],37,511,-20911250456022,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2231010175924,0,14286640290820,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,405,407,415,447,469,471,479,511]⟩] [⟨1,2225772732291,0,14281402847187,[(0, 5237443633)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,405,407,415,447,469,471,479,511]⟩]) (HAppend.hAppend [⟨2,2225772732291,0,14281402847187,[(0, 5237443633)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,407,415,447,471,479,511]⟩] [⟨3,2220535288658,0,14270927959921,[(2, 10474887266),(1, 10474887266)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,407,415,447,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3900090503904,0,20989148820905,[(1, -3348635543226)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,405,407,415,447,469,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3894853060271,0,20973436490006,[(5, 15712330899),(3, -5022953314839)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,407,415,447,471,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2215297845025,0,14255215629022,[(3, 15712330899)],[11,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3889615616638,0,20952486715474,[(11, -6697271086452),(7, 20949774532)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,3892439476674,0,24819969803302,[(5, 22953081690)],[21,23,31,63,85,87,95,127,149,151,159,191,213,215,223,255,405,407,415,447,469,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3887202033041,0,24799020028770,[(21, 20949774532),(7, 30604108920)],[23,31,63,87,95,127,151,159,191,215,223,255,407,415,447,471,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3881964589408,0,24772832810605,[(23, 26187218165),(15, 38255136150)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,735687306132,0,5182845162944,[(15, 15769641552530)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,728036278902,0,5849262947569,[(47, 45906163380),(31, 18923569863036)],[63,127,191,255,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,3180115528669,0,19833702167267,[(5, 2159924925705)],[69,71,79,85,87,95,111,127,213,215,223,255,469,471,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,3174878085036,0,19812752392735,[(69, 20949774532),(7, 2879899900940)],[71,79,87,95,111,127,215,223,255,471,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3169640641403,0,19786565174570,[(71, 26187218165),(15, 3599874876175)],[79,95,111,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,3172464501439,0,22944548174429,[(69, 30604108920),(21, 2879899900940)],[85,87,95,127,213,215,223,255,469,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,3167227057806,0,22918360956264,[(85, 26187218165),(71, 38255136150),(23, 3599874876175)],[87,95,127,215,223,255,471,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,3161989614173,0,22886936294466,[(87, 31424661798),(79, 45906163380),(31, 4319849851410)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,15712330897,0,862995311534,[(79, 18923569863036),(47, 4319849851410)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,8061303667,0,809438120924,[(111, 53557190610),(95, 22077498173542),(63, 5039824826645)],[127,255,511]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,4629325864595,0,34574466363324,[(21, -2947545551684)],[149,151,159,191,213,215,223,255,405,407,415,447,469,471,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨22,4624088420962,0,34548279145159,[(149, 26187218165),(23, -3684431939605)],[151,159,191,215,223,255,407,415,447,471,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,4618850977329,0,34516854483361,[(151, 31424661798),(31, -4421318327526)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,1464922666823,0,12439356309819,[(159, 22077498173542),(63, -5158204715447)],[191,255,447,511]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨25,3909350889360,0,32004042475569,[(149, 3599874876175),(85, -3684431939605)],[213,215,223,255,469,471,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨26,3904113445727,0,31972617813771,[(213, 31424661798),(151, 4319849851410),(87, -4421318327526)],[215,223,255,471,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,3898876002094,0,31935955708340,[(215, 36662105431),(159, 5039824826645),(95, -5158204715447)],[223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,744947691588,0,6704529224292,[(223, 25231426484048),(191, 5759799801880),(127, -5895091103368)],[255,511]⟩]) (HAppend.hAppend (List.replicate 149 (default : Site)) [⟨29,3884378173007,0,31779288028392,[(149, 3724738457940)],[405,407,415,447,469,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨30,3879140729374,0,31747863366594,[(405, 31424661798),(151, 4469686149528)],[407,415,447,471,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨31,3873903285741,0,31711201261163,[(407, 36662105431),(159, 5214633841116)],[415,447,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,719974975235,0,6479774777115,[(415, 25231426484048),(191, 5959581532704)],[447,511]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨33,3164403197772,0,28463916449049,[(405, 4319849851410),(213, 4469686149528)],[469,471,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨34,3159165754139,0,28427254343618,[(469, 36662105431),(407, 5039824826645),(215, 5214633841116)],[471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨35,3153928310506,0,28385354794554,[(471, 41899549064),(415, 5759799801880),(223, 5959581532704)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨36,0,0,0,[(479, 28385354794554),(447, 6479774777115),(255, 6704529224292)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,405,407,415,447,469,471,479]⟩
def initial : Sparse.Cells := [(36, 300, 1522163466624360),(35, 108, -2121297226034334),(34, 28, -556486319611368),(33, 4, -80089739390294),(32, 48, -99984935741217),(31, 20, -482721901941298),(30, 6, -143160281201368),(29, 1, -23454502567669),(28, 144, -598654087011489),(27, 60, -1556033079855300),(26, 18, -457485305541388),(25, 3, -74364145122619),(24, 28, -288759846396591),(23, 14, -412786467148140),(22, 5, -142085634043137),(21, 1, -27179241025609),(20, 56, -98896042466510),(19, 14, -62980811301431),(18, 28, -612549040604044),(17, 10, -218515866342816),(16, 2, -43415915093975),(15, 9, -202573133546059),(14, 4, -89509993257198),(13, 1, -22094723629910),(12, 14, -112843487661781),(11, 5, -52319055779746),(10, 9, -231066091466259),(9, 4, -100194852477273),(8, 1, -24231695473925),(7, 5, -131167263542396),(6, 2, -41759651588448),(5, 3, -76075919104640),(4, 1, -24254648555615),(3, 2, -41791076250246),(2, 1, -20906013012389),(1, 1, -20906013012389),(0, 1, -20911250456022)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,16,[]⟩,⟨5,14,[]⟩,⟨7,14,[]⟩,⟨11,15,[]⟩,⟨15,14,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def batchB008 : List Choice := [⟨47,21,[15]⟩,⟨63,4,[]⟩,⟨69,6,[]⟩,⟨71,5,[]⟩,⟨79,4,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨405,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨469,0,[]⟩,⟨471,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R09008

namespace NOTTKernel.R09008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09008

namespace NOTTKernel.R09008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09008

namespace NOTTKernel.R09008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09008

namespace NOTTKernel.R09008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09008

namespace NOTTKernel.R09008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09008

namespace NOTTKernel.R09008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R09008

namespace NOTTKernel.R09008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,21,149],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09008
