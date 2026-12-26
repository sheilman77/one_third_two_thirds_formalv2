import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,11,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032140622115,[],[[18417602862600000,7,4,5],[171565932581200000,4,5,6],[32212901939640000,7,6,7],[17192305060470000000,1,8],[1505630868152000000000,5,7,8],[35711802350000000,1,0],[35711802350000000,1,1],[35711802350000000,1,2],[35711802350000000,1,3],[35711802350000000,1,4],[35711802350000000,1,5],[35711802350000000,1,6],[35711802350000000,1,7]]⟩
def wire : List Int := (([9,7,-15624669802801,31,0,0,0,1747799947923,0,0,1,1,0,1744228767688,0,1,0,3571180235,2,1,0,1744228767688,0,1,0,3571180235,3,2,1,1740657587453,0,2,2,7142360470,1,7142360470,5,2,1,2323327105523,0,1,1,-1158196675670,7,3,1,2319755925288] ++ ([0,2,5,10713540705,3,-1737295013505,11,3,1,4043368953080,0,1,3,-6908134096881,15,4,1,4747367289835,0,2,11,-2815993347020,7,-9710445458188,21,3,1,20226119879,0,1,5,6909302956932,23,4,1,16654939644,0,2,21,14284720940,7,9212403942576,31,5,1,2444266304191,0,2] ++ [23,-12138056822735,15,11515504928220,37,3,1,2320956886817,0,1,5,7110656118,39,4,1,2317385706582,0,2,37,14284720940,7,9480874824,47,5,1,4744997071129,0,2,39,-12138056822735,15,11851093530,53,4,1,17855901173,0,2,37,9212403942576,21,9480874824,55,5,1,14284720938,0,3])) ++ (([53,17855901175,39,11515504928220,23,11851093530,63,6,1,2441896085485,0,3,55,-14565668187282,47,13818605913864,31,14221312236,79,5,1,2312613564820,0,1,15,12173768625075,95,6,1,9512579176,0,2,79,13818605913864,31,14608522350090,111,6,1,2310243346114,0,2,79,14221312236,47,14608522350090,127,7] ++ [1,7142360470,0,3,111,16121706899508,95,16591530942,63,17043276075105,139,4,1,4249826230505,0,1,11,-825829109700,143,5,1,4953824567260,0,2,139,-3519991683775,15,-1032286387125,159,6,1,2650723581616,0,2,143,13818605913864,31,-1238743664550,175,6,1,4951454348554,0,2,143,14221312236,47,-1238743664550]) ++ ([191,7,1,2648353362910,0,3,175,16121706899508,159,16591530942,63,-1445200941975,207,6,1,2519070842245,0,2,143,14608522350090,79,-1238743664550,223,7,1,215969856601,0,3,207,16121706899508,159,17043276075105,95,-1445200941975,239,7,1,2516700623539,0,3,207,16591530942,175,17043276075105,111,-1445200941975,255,8] ++ [1,213599637895,0,4,239,18424807885152,223,18961749648,191,19478029800120,127,-1651658219400,511,9,1,0,0,1,255,1922396741055])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,511],31,511,-15624669802801,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1747799947923,0,8526757762389,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,511]⟩] (HAppend.hAppend [⟨1,1744228767688,0,8523186582154,[(0, 3571180235)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,511]⟩] [⟨2,1744228767688,0,10240046869493,[(0, 3571180235)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1740657587453,0,10232904509023,[(2, 7142360470),(1, 7142360470)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2323327105523,0,9681383257824,[(1, -1158196675670)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2319755925288,0,11970199522528,[(5, 10713540705),(3, -1737295013505)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4043368953080,0,23463711244516,[(3, -6908134096881)],[11,15,31,47,63,79,95,111,127,139,143,159,175,191,207,223,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4747367289835,0,26279704591536,[(11, -2815993347020),(7, -9710445458188)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,20226119879,0,2772080300892,[(5, 6909302956932)],[21,23,31,53,55,63,95,127,159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,16654939644,0,2757795579952,[(21, 14284720940),(7, 9212403942576)],[23,31,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2444266304191,0,14895852402687,[(23, -12138056822735),(15, 11515504928220)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,2320956886817,0,11978606253229,[(5, 7110656118)],[37,39,47,53,55,63,111,127,175,191,239,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,2317385706582,0,14263851337698,[(37, 14284720940),(7, 9480874824)],[39,47,55,63,111,127,175,191,239,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4744997071129,0,31000967771253,[(39, -12138056822735),(15, 11851093530)],[47,63,111,127,175,191,239,255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,17855901173,0,2766202310653,[(37, 9212403942576),(21, 9480874824)],[53,55,63,127,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,14284720938,0,2748346409478,[(53, 17855901175),(39, 11515504928220),(23, 11851093530)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,2441896085485,0,17314014596760,[(55, -14565668187282),(47, 13818605913864),(31, 14221312236)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,2312613564820,0,14105935966461,[(15, 12173768625075)],[79,95,111,127,207,223,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,9512579176,0,287330052597,[(79, 13818605913864),(31, 14608522350090)],[95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,2310243346114,0,16392445421163,[(79, 14221312236),(47, 14608522350090)],[111,127,239,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,7142360470,0,270738521655,[(111, 16121706899508),(95, 16591530942),(63, 17043276075105)],[127,255,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,4249826230505,0,29151596056526,[(11, -825829109700)],[139,143,159,175,191,207,223,239,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,4953824567260,0,32671587740301,[(139, -3519991683775),(15, -1032286387125)],[143,159,175,191,207,223,239,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,2650723581616,0,18984634565808,[(143, 13818605913864),(31, -1238743664550)],[159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,4951454348554,0,37390480701312,[(143, 14221312236),(47, -1238743664550)],[175,191,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2648353362910,0,21400426541175,[(175, 16121706899508),(159, 16591530942),(63, -1445200941975)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,2519070842245,0,18063065390211,[(143, 14608522350090),(79, -1238743664550)],[207,223,239,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,215969856601,0,1941358490703,[(207, 16121706899508),(159, 17043276075105),(95, -1445200941975)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,2516700623539,0,20347204626207,[(207, 16591530942),(175, 17043276075105),(111, -1445200941975)],[239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,213599637895,0,1922396741055,[(239, 18424807885152),(223, 18961749648),(191, 19478029800120),(127, -1651658219400)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨30,0,0,0,[(255, 1922396741055)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255]⟩
def initial : Sparse.Cells := [(30, 200, 684555821089264),(29, 200, 300076472878264),(28, 42, -547892073229606),(27, 42, -4919612232238),(26, 12, -164519649177856),(25, 60, -990228591101380),(24, 16, -449197087655138),(23, 16, -260537164766222),(22, 7, -190175842335820),(21, 2, -46695838937354),(20, 56, -7710502940912),(19, 14, -186834038781946),(18, 14, -25782885096286),(17, 5, -70409744969916),(16, 28, -498241487191920),(15, 10, -73165277983480),(14, 2, -17420292166022),(13, 9, -247972101524020),(12, 4, -68200541605439),(11, 1, -16772184642118),(10, 9, -155942870846500),(9, 4, -33689580101369),(8, 1, -9869992341304),(7, 5, -131278588095291),(6, 2, -45044180717954),(5, 3, -51471084308733),(4, 1, -16779295298236),(3, 2, -31227912524192),(2, 1, -15621098622566),(1, 1, -15621098622566),(0, 1, -15624669802801)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,20,[]⟩,⟨5,62,[]⟩]
def batchB002 : List Choice := [⟨7,14,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,44,[]⟩,⟨23,15,[]⟩,⟨31,4,[]⟩,⟨37,10,[]⟩]
def batchB009 : List Choice := [⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,5,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,5,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB009))⟩
end NOTTKernel.R08204

namespace NOTTKernel.R08204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08204

namespace NOTTKernel.R08204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08204

namespace NOTTKernel.R08204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08204

namespace NOTTKernel.R08204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08204

namespace NOTTKernel.R08204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08204

namespace NOTTKernel.R08204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08204

namespace NOTTKernel.R08204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB009))
end NOTTKernel.R08204

namespace NOTTKernel.R08204
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,11,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08204
