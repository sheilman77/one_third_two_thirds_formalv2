import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,23,159],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023234591080,[],[[96329576750000000,3,5,6,5],[45183521162500000,7,6,7],[34047181950810000000,1,8],[1116215542401000000000,5,7,8],[25816212310000000,1,0],[25816212310000000,1,1],[25816212310000000,1,2],[25816212310000000,1,3],[25816212310000000,1,4],[25816212310000000,1,5],[25816212310000000,1,6],[25816212310000000,1,7]]⟩
def wire : List Int := (([9,2,-33463226495915,30,0,0,0,3425371164927,0,0,1,1,0,3422789543696,0,1,0,2581621231,2,1,1,3422789543696,0,1,0,2581621231,3,2,1,3509794428843,0,2,2,-174009770294,1,-174009770294,5,2,1,3420207922465,0,1,1,5163242462,7,3,1,3507212807612] ++ ([0,2,5,-261014655441,3,7744863693,9,2,1,3420207922465,0,1,1,5163242462,11,3,1,3507212807612,0,2,9,-261014655441,3,7744863693,13,3,1,3417626301234,0,2,9,7744863693,5,7744863693,15,4,1,3504631186381,0,3,13,-348019540588,11,10326484924,7,10326484924,23,4] ++ [1,5743883147276,0,1,7,-8946681358656,31,5,1,5741301526045,0,2,23,12908106155,15,-11183351698320,35,3,1,2454330533735,0,1,3,3166391685324,39,4,1,2451748912504,0,2,35,10326484924,7,4221855580432,43,4,1,2451748912504,0,2,35,10326484924,11,4221855580432,47,5,1,2449167291273])) ++ (([0,3,43,12908106155,39,12908106155,15,5277319475540,55,5,1,4688419252168,0,2,39,-11183351698320,23,5277319475540,63,6,1,4685837630937,0,3,55,15489727386,47,-13420022037984,31,6332783370648,95,6,1,1060627137571,0,1,31,28084046330844,127,7,1,5163242463,0,2,95,7388247265756,63,32764720719318] ++ [151,5,1,8027222557493,0,1,23,-11416697051085,159,6,1,8024640936262,0,2,151,15489727386,31,-13700036461302,183,6,1,6971758662385,0,2,151,6332783370648,55,-13700036461302,191,7,1,6969177041154,0,3,183,18071348617,159,7388247265756,63,-15983375871519,223,7,1,3343966547788,0,2,159,32764720719318]) ++ ([95,-15983375871519,255,8,1,2288502652680,0,3,223,8443711160864,191,37445395107792,127,-18266715281736,415,7,1,5736138283582,0,1,159,16019518568760,447,8,1,4680674388474,0,2,415,8443711160864,191,18308021221440,479,8,1,1055463895108,0,2,415,37445395107792,223,18308021221440,511,9,1,0,0,3] ++ [479,9499175055972,447,42126069496266,255,20596523874120])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511],30,511,-33463226495915,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3425371164927,0,24692705401058,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3422789543696,0,24690123779827,[(0, 2581621231)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] [⟨2,3422789543696,0,24690123779827,[(0, 2581621231)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3509794428843,0,24864133550121,[(2, -174009770294),(1, -174009770294)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3420207922465,0,25648256304864,[(1, 5163242462)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3507212807612,0,25909270960305,[(5, -261014655441),(3, 7744863693)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3420207922465,0,25648256304864,[(1, 5163242462)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3507212807612,0,25909270960305,[(9, -261014655441),(3, 7744863693)],[11,15,31,43,47,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3417626301234,0,26270730950076,[(9, 7744863693),(5, 7744863693)],[13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3504631186381,0,26618750490664,[(13, -348019540588),(11, 10326484924),(7, 10326484924)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5743883147276,0,37815010295139,[(7, -8946681358656)],[23,31,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5741301526045,0,37802102188984,[(23, 12908106155),(15, -11183351698320)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2454330533735,0,21697741864797,[(3, 3166391685324)],[35,39,43,47,55,63,127,183,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2451748912504,0,21687415379873,[(35, 10326484924),(7, 4221855580432)],[39,47,55,63,127,183,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2451748912504,0,21687415379873,[(35, 10326484924),(11, 4221855580432)],[43,47,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,2449167291273,0,21674507273718,[(43, 12908106155),(39, 12908106155),(15, 5277319475540)],[47,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4688419252168,0,35110019039088,[(39, -11183351698320),(23, 5277319475540)],[55,63,127,183,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4685837630937,0,35094529311702,[(55, 15489727386),(47, -13420022037984),(31, 6332783370648)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,1060627137571,0,9718055858140,[(31, 28084046330844)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5163242463,0,2329808592384,[(95, 7388247265756),(63, 32764720719318)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,8027222557493,0,60587406724116,[(23, -11416697051085)],[151,159,183,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,8024640936262,0,60571916996730,[(151, 15489727386),(31, -13700036461302)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,6971758662385,0,58059990330529,[(151, 6332783370648),(55, -13700036461302)],[183,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,6969177041154,0,58041918981912,[(183, 18071348617),(159, 7388247265756),(63, -15983375871519)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,3343966547788,0,27807196277412,[(159, 32764720719318),(95, -15983375871519)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,2288502652680,0,20596523874120,[(223, 8443711160864),(191, 37445395107792),(127, -18266715281736)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,5736138283582,0,46944570163764,[(159, 16019518568760)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,4680674388474,0,42126069496266,[(415, 8443711160864),(191, 18308021221440)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,1055463895108,0,9499175055972,[(415, 37445395107792),(223, 18308021221440)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 9499175055972),(447, 42126069496266),(255, 20596523874120)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(29, 250, 603179561102582),(28, 39, -287531882622841),(27, 76, -2679956409705072),(26, 14, -575149757612432),(25, 135, -2781911978474829),(24, 25, -694318187055497),(23, 62, -3358115924074016),(22, 11, -569778174707506),(21, 14, -799423017575072),(20, 3, -162060451079456),(19, 48, -385382809526692),(18, 11, -177784124964168),(17, 37, -1501164071100606),(16, 8, -317115782049578),(15, 18, -525563792660080),(14, 5, -149220622058397),(13, 5, -149220622058397),(12, 2, -60936525919308),(11, 11, -486708634603452),(10, 3, -127810359926201),(9, 8, -269470185409156),(8, 2, -66895473537058),(7, 3, -100970315850233),(6, 1, -33455481632222),(5, 3, -100970315850233),(4, 1, -33455481632222),(3, 2, -67269309289956),(2, 1, -33460644874684),(1, 1, -33460644874684),(0, 1, -33463226495915)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,17,[]⟩,⟨3,16,[]⟩,⟨5,14,[]⟩,⟨7,12,[]⟩,⟨9,12,[]⟩,⟨11,10,[]⟩]
def batchB006 : List Choice := [⟨13,9,[]⟩,⟨15,8,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨35,7,[]⟩,⟨39,5,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R05219

namespace NOTTKernel.R05219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05219

namespace NOTTKernel.R05219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05219

namespace NOTTKernel.R05219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05219

namespace NOTTKernel.R05219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05219

namespace NOTTKernel.R05219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05219

namespace NOTTKernel.R05219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R05219

namespace NOTTKernel.R05219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,23,159],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05219
