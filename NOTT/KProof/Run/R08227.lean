import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,15,207],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027888639921,[],[[16955861686130000,7,4,5],[186242348556500000,4,5,6],[32209951729110000,7,6,7],[18655222233340000000,1,8],[1358571687346000000000,5,7,8],[30987377690000000,1,0],[30987377690000000,1,1],[30987377690000000,1,2],[30987377690000000,1,3],[30987377690000000,1,4],[30987377690000000,1,5],[30987377690000000,1,6],[30987377690000000,1,7]]⟩
def wire : List Int := (([9,7,-17109823502914,33,0,0,0,1890312125483,0,0,1,1,0,1887213387714,0,1,0,3098737769,2,1,0,1887213387714,0,1,0,3098737769,3,2,1,1884114649945,0,2,2,6197475538,1,6197475538,5,2,1,2441137021903,0,1,1,-1107847268378,7,3,1,2438038284134] ++ ([0,2,5,9296213307,3,-1661770902567,11,3,1,1881015912176,0,1,3,9296213307,15,4,1,4729674013689,0,2,11,-11394632406052,7,-9166542918220,21,3,1,321014173313,0,1,5,6360368545770,23,4,1,317915435544,0,2,21,12394951076,7,8480491394360,31,5,1,2609551165099,0,2] ++ [23,-11458178647775,15,10600614242950,37,3,1,2135616537433,0,1,5,916561453410,39,4,1,2132517799664,0,2,37,12394951076,7,1222081937880,47,5,1,4424153529219,0,2,39,-11458178647775,15,1527602422350,53,4,1,15493688843,0,2,37,8480491394360,21,1222081937880,55,5,1,12394951074,0,3])) ++ (([53,15493688845,39,10600614242950,23,1527602422350,63,6,1,2304030680629,0,3,55,-13749814377330,47,12720737091540,31,1833122906820,79,5,1,2431840808598,0,1,15,11489166025455,95,6,1,311717960008,0,2,79,12720737091540,31,13786999230546,111,6,1,2126320324128,0,2,79,1833122906820,47,13786999230546,127,7] ++ [1,6197475538,0,3,111,14840859940130,95,2138643391290,63,16084832435637,143,5,1,5230427074139,0,1,15,-2503765302250,159,6,1,3110304225549,0,2,143,12720737091540,31,-3004518362700,175,6,1,4924906589669,0,2,143,1833122906820,47,-3004518362700,191,7,1,2804783741079,0,3,175,14840859940130,159,2138643391290]) ++ ([63,-3505271423150,207,6,1,2932593869048,0,2,143,13786999230546,79,-3004518362700,223,7,1,812471020458,0,3,207,14840859940130,159,16084832435637,95,-3505271423150,239,7,1,2627073384578,0,3,207,2138643391290,175,16084832435637,111,-3505271423150,255,8,1,506950535988,0,4,239,16960982788720,223,2444163875760,191,18382665640728] ++ [127,-4006024483600,463,7,1,2425643333060,0,1,207,3548653751916,479,8,1,305520484470,0,2,463,16960982788720,223,4055604287904,495,8,1,2120122848590,0,2,463,2444163875760,239,4055604287904,511,9,1,0,0,3,495,19081105637310,479,2749684360230,255,4562554823892])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511],33,511,-17109823502914,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1890312125483,0,9384744040485,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩] (HAppend.hAppend [⟨1,1887213387714,0,9381645302716,[(0, 3098737769)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩] [⟨2,1887213387714,0,11244068788280,[(0, 3098737769)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1884114649945,0,11237871312742,[(2, 6197475538),(1, 6197475538)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2441137021903,0,10489492571094,[(1, -1107847268378)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2438038284134,0,12899642215309,[(5, 9296213307),(3, -1661770902567)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,1881015912176,0,15510444442525,[(3, 9296213307)],[11,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4729674013689,0,26905076848577,[(11, -11394632406052),(7, -9166542918220)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,321014173313,0,4129124025324,[(5, 6360368545770)],[21,23,31,53,55,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,317915435544,0,4419150820949,[(21, 12394951076),(7, 8480491394360)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,2609551165099,0,16482172962128,[(23, -11458178647775),(15, 10600614242950)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,2135616537433,0,11387533481804,[(5, 916561453410)],[37,39,47,53,55,63,111,127,175,191,239,255,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨12,2132517799664,0,13492162641549,[(37, 12394951076),(7, 1222081937880)],[39,47,55,63,111,127,175,191,239,255,495,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4424153529219,0,29184389510968,[(39, -11458178647775),(15, 1527602422350)],[47,63,111,127,175,191,239,255,495,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,15493688843,0,2907042087444,[(37, 8480491394360),(21, 1222081937880)],[53,55,63,127,191,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,12394951074,0,2891548398599,[(53, 15493688845),(39, 10600614242950),(23, 1527602422350)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,2304030680629,0,16641362775929,[(55, -13749814377330),(47, 12720737091540),(31, 1833122906820)],[63,127,191,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2431840808598,0,15415910823122,[(15, 11489166025455)],[79,95,111,127,207,223,239,255,463,479,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,311717960008,0,2695173731582,[(79, 12720737091540),(31, 13786999230546)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,2126320324128,0,15397390280422,[(79, 1833122906820),(47, 13786999230546)],[111,127,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,6197475538,0,556530340292,[(111, 14840859940130),(95, 2138643391290),(63, 16084832435637)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5230427074139,0,35433147818810,[(15, -2503765302250)],[143,159,175,191,207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,3110304225549,0,22890121083771,[(143, 12720737091540),(31, -3004518362700)],[159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,4924906589669,0,37608370048249,[(143, 1833122906820),(47, -3004518362700)],[175,191,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,2804783741079,0,22945220464620,[(175, 14840859940130),(159, 2138643391290),(63, -3505271423150)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2932593869048,0,21646148588264,[(143, 13786999230546),(79, -3004518362700)],[207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,812471020458,0,6805288648134,[(207, 14840859940130),(159, 16084832435637),(95, -3505271423150)],[223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,2627073384578,0,21523537612612,[(207, 2138643391290),(175, 16084832435637),(111, -3505271423150)],[239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,506950535988,0,4562554823892,[(239, 16960982788720),(223, 2444163875760),(191, 18382665640728),(127, -4006024483600)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 207 (default : Site)) [⟨29,2425643333060,0,19710667148950,[(207, 3548653751916)],[463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,305520484470,0,2749684360230,[(463, 16960982788720),(223, 4055604287904)],[479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,2120122848590,0,19081105637310,[(463, 2444163875760),(239, 4055604287904)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,0,0,0,[(495, 19081105637310),(479, 2749684360230),(255, 4562554823892)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495]⟩
def initial : Sparse.Cells := [(32, 284, 848666943032548),(31, 48, -567176908679867),(30, 48, -40942223085067),(29, 10, -146076510373441),(28, 188, -448852151976134),(27, 38, -599655000004378),(26, 38, -218588503539178),(25, 10, -181563047892601),(24, 56, -1081897832241750),(23, 14, -418340277588617),(22, 14, -291318112100217),(21, 5, -152720054435178),(20, 56, -91198294240236),(19, 14, -197251962610878),(18, 14, -70229797122478),(17, 5, -82755397796653),(16, 28, -511804889344596),(15, 10, -82385235274858),(14, 2, -19449640735626),(13, 9, -247745172423239),(12, 4, -69349242019961),(11, 1, -17298010580113),(10, 9, -175161077858439),(9, 4, -42130206558161),(8, 1, -11854203487753),(7, 5, -140201227923928),(6, 2, -34182462152600),(5, 3, -55729872204564),(4, 1, -18214572033523),(3, 2, -34201054579214),(2, 1, -17106724765145),(1, 1, -17106724765145),(0, 1, -17109823502914)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,25,[]⟩,⟨5,56,[]⟩]
def batchB002 : List Choice := [⟨7,14,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,43,[]⟩,⟨23,17,[]⟩,⟨31,6,[]⟩]
def batchB008 : List Choice := [⟨37,12,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,11,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨79,6,[]⟩,⟨95,4,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨463,0,[]⟩,⟨479,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R08227

namespace NOTTKernel.R08227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08227

namespace NOTTKernel.R08227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08227

namespace NOTTKernel.R08227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08227

namespace NOTTKernel.R08227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08227

namespace NOTTKernel.R08227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08227

namespace NOTTKernel.R08227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08227

namespace NOTTKernel.R08227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB008))
end NOTTKernel.R08227

namespace NOTTKernel.R08227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,15,207],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08227
