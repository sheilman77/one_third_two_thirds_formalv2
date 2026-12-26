import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,21,151],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046604777561,[],[[24988214692380000,7,5,6],[299387351209800000,4,6,7],[866890298528000000000,5,4,7],[21321615221880000000,1,8],[1513431506565000000000,5,7,8],[51783086180000000,1,0],[51783086180000000,1,1],[51783086180000000,1,2],[51783086180000000,1,3],[51783086180000000,1,4],[51783086180000000,1,5],[51783086180000000,1,6],[51783086180000000,1,7]]⟩
def wire : List Int := ((([9,7,-20335152706595,35,0,0,0,2173587991130,0,0,1,1,0,2168409682512,0,1,0,5178308618,2,1,0,2168409682512,0,1,0,5178308618,3,2,1,2163231373894,0,2,2,10356617236,1,10356617236,5,2,1,3869157740282,0,1,1,-3401496115540,7,3,1,3863979431664] ++ [0,2,5,15534925854,3,-5102244173310,11,3,1,2158053065276,0,1,3,15534925854,15,4,1,3858801123046,0,2,11,-6802992231080,7,20713234472,21,3,1,3861584332854,0,1,5,22720222284,23,4,1,3856406024236,0,2,21,20713234472,7,30293629712,31,5,1,3851227715618,0,2]) ++ ([23,25891543090,15,37867037140,47,5,1,733719269011,0,1,15,15625409270175,63,6,1,726145861583,0,2,47,45440444568,31,18750491124210,69,3,1,3150973397124,0,1,5,2154553029474,71,4,1,3145795088506,0,2,69,20713234472,7,2872737372632,79,5,1,3140616779888,0,2,71,25891543090] ++ [15,3590921715790,85,4,1,3143399989696,0,2,69,30293629712,21,2872737372632,87,5,1,3138221681078,0,3,85,25891543090,71,37867037140,23,3590921715790,95,6,1,3133043372460,0,3,87,31069851708,79,45440444568,31,4309106058948,111,6,1,15534925853,0,2,79,18750491124210,47,4309106058948,127,7])) ++ (([1,7961518425,0,3,111,53013851996,95,21875572978245,63,5027290402106,149,4,1,4472352830052,0,1,21,-2443073988792,151,5,1,4467174521434,0,2,149,25891543090,23,-3053842485990,159,6,1,4461996212816,0,2,151,31069851708,31,-3664610983188,191,7,1,1336914358781,0,2,159,21875572978245,63,-4275379480386] ++ [213,5,1,3754168486894,0,2,149,3590921715790,85,-3053842485990,215,6,1,3748990178276,0,3,213,31069851708,151,4309106058948,87,-3664610983188,223,7,1,3743811869658,0,3,215,36248160326,159,5027290402106,95,-4275379480386,255,8,1,618730015623,0,3,223,25000654832280,191,5745474745264,127,-4886147977584,407,6]) ++ ([1,3848444505811,0,1,151,3712380093738,415,7,1,3843266197193,0,2,407,36248160326,159,4331110109361,447,8,1,718184343158,0,2,415,25000654832280,191,4949840124984,471,7,1,3130260162653,0,2,407,5027290402106,215,4331110109361,479,8,1,3125081854035,0,3,471,41426468944,415,5745474745264,223,4949840124984] ++ [511,9,1,0,0,3,479,28125736686315,447,6463659088422,255,5568570140607])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,407,415,447,471,479,511],35,511,-20335152706595,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2173587991130,0,13898028964770,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,407,415,447,471,479,511]⟩] [⟨1,2168409682512,0,13892850656152,[(0, 5178308618)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,407,415,447,471,479,511]⟩]) (HAppend.hAppend [⟨2,2168409682512,0,13892850656152,[(0, 5178308618)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,407,415,447,471,479,511]⟩] [⟨3,2163231373894,0,13882494038916,[(2, 10356617236),(1, 10356617236)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,407,415,447,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3869157740282,0,20706199504468,[(1, -3401496115540)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,407,415,447,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3863979431664,0,20690664578614,[(5, 15534925854),(3, -5102244173310)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,407,415,447,471,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2158053065276,0,13866959113062,[(3, 15534925854)],[11,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3858801123046,0,20669951344142,[(11, -6802992231080),(7, 20713234472)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,3861584332854,0,24506808466901,[(5, 22720222284)],[21,23,31,63,85,87,95,127,149,151,159,191,213,215,223,255,407,415,447,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3856406024236,0,24486095232429,[(21, 20713234472),(7, 30293629712)],[23,31,63,87,95,127,151,159,191,215,223,255,407,415,447,471,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3851227715618,0,24460203689339,[(23, 25891543090),(15, 37867037140)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,733719269011,0,5044542073967,[(15, 15625409270175)],[47,63,111,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,726145861583,0,5709712565129,[(47, 45440444568),(31, 18750491124210)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,3150973397124,0,19532531916791,[(5, 2154553029474)],[69,71,79,85,87,95,111,127,213,215,223,255,471,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,3145795088506,0,19511818682319,[(69, 20713234472),(7, 2872737372632)],[71,79,87,95,111,127,215,223,255,471,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3140616779888,0,19485927139229,[(71, 25891543090),(15, 3590921715790)],[79,95,111,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,3143399989696,0,22614956536066,[(69, 30293629712),(21, 2872737372632)],[85,87,95,127,213,215,223,255,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,3138221681078,0,22589064992976,[(85, 25891543090),(71, 37867037140),(23, 3590921715790)],[87,95,127,215,223,255,471,479,511]⟩] (List.replicate 7 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,3133043372460,0,22557995141268,[(87, 31069851708),(79, 45440444568),(31, 4309106058948)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,15534925853,0,735436015019,[(79, 18750491124210),(47, 4309106058948)],[111,127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,7961518425,0,682422163023,[(111, 53013851996),(95, 21875572978245),(63, 5027290402106)],[127,255,511]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨21,4472352830052,0,33246579258914,[(21, -2443073988792)],[149,151,159,191,213,215,223,255,407,415,447,471,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,4467174521434,0,33220687715824,[(149, 25891543090),(23, -3053842485990)],[151,159,191,215,223,255,407,415,447,471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,4461996212816,0,33189617864116,[(151, 31069851708),(31, -3664610983188)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1336914358781,0,11314044885871,[(159, 21875572978245),(63, -4275379480386)],[191,255,447,511]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨25,3754168486894,0,30636542984921,[(149, 3590921715790),(85, -3053842485990)],[213,215,223,255,471,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,3748990178276,0,30605473133213,[(213, 31069851708),(151, 4309106058948),(87, -3664610983188)],[215,223,255,471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨27,3743811869658,0,30569224972887,[(215, 36248160326),(159, 5027290402106),(95, -4275379480386)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,618730015623,0,5568570140607,[(223, 25000654832280),(191, 5745474745264),(127, -4886147977584)],[255,511]⟩] (List.replicate 151 (default : Site))) (HAppend.hAppend [⟨29,3848444505811,0,31500562081028,[(151, 3712380093738)],[407,415,447,471,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,3843266197193,0,31464313920702,[(407, 36248160326),(159, 4331110109361)],[415,447,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨31,718184343158,0,6463659088422,[(415, 25000654832280),(191, 4949840124984)],[447,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,3130260162653,0,28167163155259,[(407, 5027290402106),(215, 4331110109361)],[471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨33,3125081854035,0,28125736686315,[(471, 41426468944),(415, 5745474745264),(223, 4949840124984)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,0,0,0,[(479, 28125736686315),(447, 6463659088422),(255, 5568570140607)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,407,415,447,471,479]⟩
def initial : Sparse.Cells := [(34, 293, 1469972431481753),(33, 102, -1976076817568050),(32, 23, -450866662497877),(31, 47, -97087051210404),(30, 19, -453019287746961),(29, 5, -117936217875595),(28, 144, -431354919147165),(27, 60, -1479298103767980),(26, 18, -436026878601310),(25, 3, -71051224309147),(24, 28, -257675728776315),(23, 14, -395899852204050),(22, 5, -136498118344285),(21, 1, -26151824280025),(20, 56, -81669382662358),(19, 14, -58435820041191),(18, 28, -598695280027164),(17, 10, -213470165965862),(16, 2, -42382636772932),(15, 9, -198151146840413),(14, 4, -87497651627440),(13, 1, -21576917484043),(12, 14, -108178585542291),(11, 5, -50584623613408),(10, 9, -226575584269613),(9, 4, -98156815663390),(8, 1, -23708750291233),(7, 5, -128711669964283),(6, 2, -40608165709774),(5, 3, -74559659495765),(4, 1, -23731470513517),(3, 2, -40639235561482),(2, 1, -20329974397977),(1, 1, -20329974397977),(0, 1, -20335152706595)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,16,[]⟩,⟨5,14,[]⟩,⟨7,14,[]⟩,⟨11,15,[]⟩,⟨15,12,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def batchB008 : List Choice := [⟨47,24,[16,17]⟩,⟨63,4,[]⟩,⟨69,6,[]⟩,⟨71,5,[]⟩,⟨79,4,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,7,[1]⟩,⟨127,1,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨471,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R09009

namespace NOTTKernel.R09009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09009

namespace NOTTKernel.R09009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09009

namespace NOTTKernel.R09009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09009

namespace NOTTKernel.R09009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09009

namespace NOTTKernel.R09009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09009

namespace NOTTKernel.R09009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R09009

namespace NOTTKernel.R09009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,21,151],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09009
