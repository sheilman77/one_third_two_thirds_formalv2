import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,11,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10076819900356,[],[[50000000000000000,7,6,7],[27103156700700000000,1,8],[2298219874414000000000,5,7,8],[85355444840000000,1,0],[85355444840000000,1,1],[85355444840000000,1,2],[85355444840000000,1,3],[85355444840000000,1,4],[85355444840000000,1,5],[85355444840000000,1,6],[85355444840000000,1,7]]⟩
def wire : List Int := (([9,7,-26813266677412,28,0,0,0,2778600025942,0,0,1,1,0,2770064481458,0,1,0,8535544484,2,1,0,2770064481458,0,1,0,8535544484,3,2,1,2761528936974,0,2,2,17071088968,1,17071088968,5,2,1,2761528936974,0,1,1,17071088968,7,3,1,2752993392490] ++ ([0,2,5,25606633452,3,25606633452,11,3,1,6293963266904,0,1,3,-10597302989790,15,4,1,6285427722420,0,2,11,34142177936,7,-14129737319720,21,3,1,2752993392490,0,1,5,25606633452,23,4,1,2744457848006,0,2,21,34142177936,7,34142177936,31,5,1,6276892177936,0,2] ++ [23,-17662171649650,15,42677722420,37,3,1,2752993392490,0,1,5,25606633452,39,4,1,2744457848006,0,2,37,34142177936,7,34142177936,47,5,1,6276892177936,0,2,39,-17662171649650,15,42677722420,53,4,1,2744457848006,0,2,37,34142177936,21,34142177936,55,5,1,2735922303522,0,3])) ++ ([53,42677722420,39,42677722420,23,42677722420,63,6,1,6268356633452,0,3,55,-21194605979580,47,51213266904,31,51213266904,95,6,1,25606633452,0,1,31,37507713266904,127,7,1,17071088968,0,2,95,59748811388,63,43758998811388,139,4,1,6688987973592,0,1,11,-1580098826752,143,5,1,6680452429108] ++ ([0,2,139,42677722420,15,-1975123533440,159,6,1,6671916884624,0,2,143,51213266904,31,-2370148240128,175,6,1,6671916884624,0,2,143,51213266904,47,-2370148240128,191,7,1,6663381340140,0,3,175,59748811388,159,59748811388,63,-2765172946816,223,7,1,420631340140,0,2,159,43758998811388,95,-2765172946816] ++ [255,8,1,412095795656,0,3,223,68284355872,191,50010284355872,127,-3160197653504,447,8,1,6251285544484,0,1,191,3296766365248,511,9,1,0,0,2,447,56261569900356,255,3708862160904])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,447,511],28,511,-26813266677412,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2778600025942,0,20539310380882,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,2770064481458,0,20530774836398,[(0, 8535544484)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,447,511]⟩] [⟨2,2770064481458,0,20530774836398,[(0, 8535544484)],[2,3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,2761528936974,0,20513703747430,[(2, 17071088968),(1, 17071088968)],[3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2761528936974,0,20513703747430,[(1, 17071088968)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2752993392490,0,20488097113978,[(5, 25606633452),(3, 25606633452)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6293963266904,0,38192946486048,[(3, -10597302989790)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6285427722420,0,38158804308112,[(11, 34142177936),(7, -14129737319720)],[15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2752993392490,0,20488097113978,[(5, 25606633452)],[21,23,31,53,55,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2744457848006,0,20453954936042,[(21, 34142177936),(7, 34142177936)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6276892177936,0,38116126585692,[(23, -17662171649650),(15, 42677722420)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,2752993392490,0,23189877239564,[(5, 25606633452)],[37,39,47,53,55,63,127,175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,2744457848006,0,23155735061628,[(37, 34142177936),(7, 34142177936)],[39,47,55,63,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6276892177936,0,44358876585692,[(39, -17662171649650),(15, 42677722420)],[47,63,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,2744457848006,0,23155735061628,[(37, 34142177936),(21, 34142177936)],[53,55,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,2735922303522,0,23113057339208,[(53, 42677722420),(39, 42677722420),(23, 42677722420)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,6268356633452,0,44307663318788,[(55, -21194605979580),(47, 51213266904),(31, 51213266904)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,25606633452,0,608413318788,[(31, 37507713266904)],[95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,17071088968,0,548664507400,[(95, 59748811388),(63, 43758998811388)],[127,255,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6688987973592,0,47630036317488,[(11, -1580098826752)],[139,143,159,175,191,223,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨20,6680452429108,0,47587358595068,[(139, 42677722420),(15, -1975123533440)],[143,159,175,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6671916884624,0,47536145328164,[(143, 51213266904),(31, -2370148240128)],[159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6671916884624,0,53778895328164,[(143, 51213266904),(47, -2370148240128)],[175,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,6663381340140,0,53719146516776,[(175, 59748811388),(159, 59748811388),(63, -2765172946816)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,420631340140,0,3777146516776,[(159, 43758998811388),(95, -2765172946816)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,412095795656,0,3708862160904,[(223, 68284355872),(191, 50010284355872),(127, -3160197653504)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨26,6251285544484,0,56261569900356,[(191, 3296766365248)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 56261569900356),(255, 3708862160904)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,447]⟩
def initial : Sparse.Cells := [(27, 182, 1501146112209684),(26, 60, -2466619764278000),(25, 122, 139590498836036),(24, 25, -42691310913700),(23, 60, -2664425746192880),(22, 16, -680794197957600),(21, 16, -680794197957600),(20, 7, -285097399845676),(19, 2, -77930123721004),(18, 37, -38689301126856),(17, 9, -37154537416964),(16, 28, -1227324469731248),(15, 10, -266852335101520),(14, 2, -53455822465144),(13, 9, -374723956819100),(12, 4, -106911644930288),(11, 1, -26762053410508),(10, 9, -374723956819100),(9, 4, -106911644930288),(8, 1, -26762053410508),(7, 5, -197377013902312),(6, 2, -74769926067500),(5, 3, -80286160231524),(4, 1, -26787660043960),(3, 2, -53575320087920),(2, 1, -26804731132928),(1, 1, -26804731132928),(0, 1, -26813266677412)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,13,[]⟩,⟨7,9,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,8,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨37,4,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,2,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,5,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08374

namespace NOTTKernel.R08374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08374

namespace NOTTKernel.R08374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08374

namespace NOTTKernel.R08374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08374

namespace NOTTKernel.R08374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08374

namespace NOTTKernel.R08374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08374

namespace NOTTKernel.R08374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,11,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08374
