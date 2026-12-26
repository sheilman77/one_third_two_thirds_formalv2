import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,5,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030702960040,[],[[131474007230100000,4,3,4],[42747071072020000,7,4,5],[1396835833000000000,1,6],[32623522899590000000,1,7],[1016192687248000000000,5,5,7],[38378700050000000,1,0],[38378700050000000,1,1],[38378700050000000,1,2],[38378700050000000,1,3],[38378700050000000,1,4],[38378700050000000,1,5]]⟩
def wire : List Int := (([8,2,-29879863402899,33,0,0,0,3425063093286,0,0,1,1,0,3516938300545,0,1,0,-91875207259,2,1,1,3421225223281,0,1,0,3837870005,3,2,1,5591771569284,0,2,2,-4341092692006,1,-4149666537478,5,2,1,3513100430540,0,1,1,7675740010,7,3,1,5683646776543] ++ ([0,2,5,-6511639038009,3,-275625621777,9,2,1,2102647280976,0,1,1,2828582039138,11,3,1,4177480549715,0,2,9,-6224499806217,3,4242873058707,13,3,1,2098809410971,0,2,9,11513610015,5,4242873058707,15,4,1,4269355756974,0,3,13,-8682185384012,11,-367500829036,7,5657164078276,23,4] ++ [1,1561650342879,0,1,7,16487985734656,31,5,1,147359323310,0,2,23,7071455097845,15,20609982168320,35,3,1,7830255431985,0,1,3,-6715451588103,39,4,1,7922130639244,0,2,35,-367500829036,7,-8953935450804,43,4,1,6415964412416,0,2,35,5657164078276,11,-8953935450804,47,5,1,6507839619675])) ++ (([0,3,43,-459376036295,39,7071455097845,15,-11192419313505,55,5,1,3800134205580,0,2,39,20609982168320,23,-11192419313505,63,6,1,2385843186011,0,3,55,8485746117414,47,24731978601984,31,-13430903176206,69,3,1,3373416847240,0,1,5,419050749900,71,4,1,5543963193243,0,2,69,-8682185384012,7,558734333200] ++ [77,4,1,1959125827671,0,2,69,5657164078276,13,558734333200,79,5,1,4129672173674,0,3,77,-10852731730015,71,7071455097845,15,698417916500,87,5,1,1421966759579,0,2,71,20609982168320,23,698417916500,95,6,1,7675740010,0,3,87,8485746117414,79,24731978601984,31,838101499800,103,5,1,7782447055944]) ++ ([0,2,71,-11192419313505,39,698417916500,111,6,1,6368156036375,0,3,103,8485746117414,79,-13430903176206,47,838101499800,119,6,1,3660450622280,0,3,103,24731978601984,87,-13430903176206,55,838101499800,127,7,1,2246159602711,0,4,119,9900037136983,111,28853975035648,95,-15669387038907,63,977785083100,171,5,1,4169804809705] ++ [0,1,43,11230798013555,175,6,1,4261680016964,0,2,171,-551251243554,47,13476957616266,191,7,1,139683583300,0,2,175,28853975035648,63,15723117218977,239,7,1,4121996433664,0,2,175,977785083100,111,15723117218977,255,8,1,0,0,3,239,32975971469312,191,1117468666400,127,17969276821688])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,171,175,191,239,255],33,255,-29879863402899,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3425063093286,0,17814008508783,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,171,175,191,239,255]⟩] (HAppend.hAppend [⟨1,3516938300545,0,17905883716042,[(0, -91875207259)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,171,175,191,239,255]⟩] [⟨2,3421225223281,0,22080713801299,[(0, 3837870005)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,171,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5591771569284,0,26421806493305,[(2, -4341092692006),(1, -4149666537478)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,171,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3513100430540,0,19308661125596,[(1, 7675740010)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5683646776543,0,26697432115082,[(5, -6511639038009),(3, -275625621777)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2102647280976,0,15077301676904,[(1, 2828582039138)],[9,11,13,15,31,43,47,63,77,79,95,111,127,171,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4177480549715,0,23380472621865,[(9, -6224499806217),(3, 4242873058707)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2098809410971,0,15065788066889,[(9, 11513610015),(5, 4242873058707)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4269355756974,0,23747973450901,[(13, -8682185384012),(11, -367500829036),(7, 5657164078276)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,1561650342879,0,10209446380426,[(7, 16487985734656)],[23,31,55,63,87,95,119,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,147359323310,0,3137991282581,[(23, 7071455097845),(15, 20609982168320)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,7830255431985,0,45568813342075,[(3, -6715451588103)],[35,39,43,47,55,63,103,111,119,127,171,175,191,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,7922130639244,0,45936314171111,[(35, -367500829036),(7, -8953935450804)],[39,47,55,63,103,111,119,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,6415964412416,0,40650990472049,[(35, 5657164078276),(11, -8953935450804)],[43,47,63,111,127,171,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,6507839619675,0,41572564487361,[(43, -459376036295),(39, 7071455097845),(15, -11192419313505)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,3800134205580,0,25326332002791,[(39, 20609982168320),(23, -11192419313505)],[55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2385843186011,0,16840585885377,[(55, 8485746117414),(47, 24731978601984),(31, -13430903176206)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,3373416847240,0,21836300733026,[(5, 419050749900)],[69,71,77,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,5543963193243,0,31395618068515,[(69, -8682185384012),(7, 558734333200)],[71,79,87,95,103,111,119,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,1959125827671,0,16179136654750,[(69, 5657164078276),(13, 558734333200)],[77,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,4129672173674,0,27031868384765,[(77, -10852731730015),(71, 7071455097845),(15, 698417916500)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1421966759579,0,10785635900195,[(71, 20609982168320),(23, 698417916500)],[87,95,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,7675740010,0,2299889782781,[(87, 8485746117414),(79, 24731978601984),(31, 838101499800)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,7782447055944,0,52601292560655,[(71, -11192419313505),(39, 698417916500)],[103,111,119,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,6368156036375,0,46823251857336,[(103, 8485746117414),(79, -13430903176206),(47, 838101499800)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,3660450622280,0,27869313958671,[(103, 24731978601984),(87, -13430903176206),(55, 838101499800)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,2246159602711,0,17969276821688,[(119, 9900037136983),(111, 28853975035648),(95, -15669387038907),(63, 977785083100)],[127,255]⟩]) (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨28,4169804809705,0,29420192458494,[(43, 11230798013555)],[171,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,4261680016964,0,29971443702048,[(171, -551251243554),(47, 13476957616266)],[175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,139683583300,0,1117468666400,[(175, 28853975035648),(63, 15723117218977)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨31,4121996433664,0,32975971469312,[(175, 977785083100),(111, 15723117218977)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,0,0,0,[(239, 32975971469312),(191, 1117468666400),(127, 17969276821688)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,171,175,191,239]⟩
def initial : Sparse.Cells := [(32, 261, 759900410961885),(31, 65, -1618149266512804),(30, 60, -37102219027724),(29, 23, -609236500044248),(28, 5, -134383348309186),(27, 136, -2239156016736435),(26, 24, -577092858030159),(25, 42, -1691772746576890),(24, 9, -397925769783900),(23, 33, -265584048799434),(22, 7, -113282807926406),(21, 15, -469158838592946),(20, 3, -75623212148018),(19, 4, -141916471028907),(18, 1, -29545012120248),(17, 37, -673262481905529),(16, 8, -201160577502667),(15, 18, -714682132610080),(14, 5, -190537338376961),(13, 5, -214731711083473),(12, 2, -81769426548742),(11, 11, -122741420629540),(10, 3, -55901519320279),(9, 8, -252934123949356),(8, 2, -52852832772446),(7, 3, -93220433632359),(6, 1, -27143156571020),(5, 3, -105365476524247),(4, 1, -29964062870148),(3, 2, -68338523372536),(2, 1, -29876025532894),(1, 1, -29971738610158),(0, 1, -29879863402899)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,19,[]⟩,⟨3,18,[]⟩,⟨5,37,[]⟩,⟨7,18,[]⟩]
def batchB004 : List Choice := [⟨9,41,[]⟩,⟨11,7,[]⟩,⟨13,20,[]⟩,⟨15,6,[]⟩,⟨23,17,[]⟩]
def batchB009 : List Choice := [⟨31,6,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,8,[]⟩,⟨71,6,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨87,4,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB009))⟩
end NOTTKernel.R04219

namespace NOTTKernel.R04219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04219

namespace NOTTKernel.R04219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04219

namespace NOTTKernel.R04219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04219

namespace NOTTKernel.R04219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04219

namespace NOTTKernel.R04219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04219

namespace NOTTKernel.R04219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04219

namespace NOTTKernel.R04219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB009))
end NOTTKernel.R04219

namespace NOTTKernel.R04219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,5,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04219
