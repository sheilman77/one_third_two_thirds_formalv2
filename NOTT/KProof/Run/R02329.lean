import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,13,77],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003807246000,[],[[416544142931600000,0,2,3],[251218784769300000,0,4,5],[298132449170300000,0,5,6],[3415221370380000000,1,7],[4759057500000000,1,0],[4759057500000000,1,1],[4759057500000000,1,2],[4759057500000000,1,3],[4759057500000000,1,4],[4759057500000000,1,5],[4759057500000000,1,6]]⟩
def wire : List Int := (([8,2,-6437696069039,32,0,0,0,344853477288,0,0,1,1,0,344377571538,0,1,0,475905750,2,1,1,344377571538,0,1,0,475905750,3,2,1,343901665788,0,2,2,951811500,1,951811500,5,2,1,343901665788,0,1,1,951811500,7,3,1,343425760038] ++ ([0,2,5,1427717250,3,1427717250,9,2,1,343901665788,0,1,1,4166393240816,11,3,1,343425760038,0,2,9,1427717250,3,4166869146566,13,3,1,343425760038,0,2,9,1427717250,5,1427717250,15,4,1,342949854288,0,3,13,1903623000,11,1903623000,7,1903623000,19,3] ++ [1,343425760038,0,1,3,1427717250,23,4,1,342949854288,0,2,19,1903623000,7,1903623000,27,4,1,342949854288,0,2,19,4167345052316,11,1903623000,31,5,1,342473948538,0,3,27,2379528750,23,2379528750,15,2379528750,37,3,1,343425760038,0,1,5,2513615564943,39,4])) ++ (([1,342949854288,0,2,37,1903623000,7,2514091470693,45,4,1,342949854288,0,2,37,1903623000,13,2514091470693,47,5,1,342473948538,0,3,45,2379528750,39,2379528750,15,2514567376443,55,5,1,342473948538,0,2,39,2379528750,23,2379528750,63,6,1,341998042788,0,3,55,2855434500] ++ [47,2855434500,31,2855434500,77,4,1,342949854288,0,1,13,2983228114703,79,5,1,342473948538,0,2,77,2379528750,15,2983704020453,95,6,1,341998042788,0,2,79,2855434500,31,2984179926203,109,5,1,342473948538,0,2,77,2514567376443,45,2379528750,111,6,1,341998042788,0,3]) ++ ([109,2855434500,79,2515043282193,47,2855434500,127,7,1,341522137038,0,3,111,3331340250,95,3331340250,63,3331340250,205,5,1,1427717250,0,1,77,1707610685190,207,6,1,951811500,0,2,205,2855434500,79,2049132822228,223,7,1,475905750,0,2,207,3331340250,95,2390654959266,237,6] ++ [1,951811500,0,2,205,2515043282193,109,2049132822228,239,7,1,475905750,0,3,237,3331340250,207,2515519187943,111,2390654959266,255,8,1,0,0,3,239,3807246000,223,3807246000,127,2732177096304])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127,205,207,223,237,239,255],32,255,-6437696069039,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,344853477288,0,2745502457304,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127,205,207,223,237,239,255]⟩] (HAppend.hAppend [⟨1,344377571538,0,2745026551554,[(0, 475905750)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127,205,207,223,237,239,255]⟩] [⟨2,344377571538,0,2745026551554,[(0, 475905750)],[2,3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,343901665788,0,2744074740054,[(2, 951811500),(1, 951811500)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,343901665788,0,2744074740054,[(1, 951811500)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,205,207,223,237,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,343425760038,0,2742647022804,[(5, 1427717250),(3, 1427717250)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,343901665788,0,2744074740054,[(1, 4166393240816)],[9,11,13,15,27,31,45,47,63,77,79,95,109,111,127,205,207,223,237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,343425760038,0,2742647022804,[(9, 1427717250),(3, 4166869146566)],[11,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,343425760038,0,2742647022804,[(9, 1427717250),(5, 1427717250)],[13,15,31,45,47,63,77,79,95,109,111,127,205,207,223,237,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,342949854288,0,2740743399804,[(13, 1903623000),(11, 1903623000),(7, 1903623000)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,343425760038,0,2742647022804,[(3, 1427717250)],[19,23,27,31,55,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,342949854288,0,2740743399804,[(19, 1903623000),(7, 1903623000)],[23,31,55,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,342949854288,0,2740743399804,[(19, 4167345052316),(11, 1903623000)],[27,31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,342473948538,0,2738363871054,[(27, 2379528750),(23, 2379528750),(15, 2379528750)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,343425760038,0,2060554560228,[(5, 2513615564943)],[37,39,45,47,55,63,109,111,127,237,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,342949854288,0,2399697168516,[(37, 1903623000),(7, 2514091470693)],[39,47,55,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,342949854288,0,2058650937228,[(37, 1903623000),(13, 2514091470693)],[45,47,63,109,111,127,237,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,342473948538,0,2397317639766,[(45, 2379528750),(39, 2379528750),(15, 2514567376443)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,342473948538,0,2738363871054,[(39, 2379528750),(23, 2379528750)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,341998042788,0,2735508436554,[(55, 2855434500),(47, 2855434500),(31, 2855434500)],[63,127,255]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,342949854288,0,1717604705940,[(13, 2983228114703)],[77,79,95,109,111,127,205,207,223,237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,342473948538,0,2056271408478,[(77, 2379528750),(15, 2983704020453)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,341998042788,0,2394462205266,[(79, 2855434500),(31, 2984179926203)],[95,127,223,255]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨23,342473948538,0,2056271408478,[(77, 2514567376443),(45, 2379528750)],[109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,341998042788,0,2394462205266,[(109, 2855434500),(79, 2515043282193),(47, 2855434500)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,341522137038,0,2732177096304,[(111, 3331340250),(95, 3331340250),(63, 3331340250)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 77 (default : Site)) [⟨26,1427717250,0,9994020750,[(77, 1707610685190)],[205,207,223,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,951811500,0,7138586250,[(205, 2855434500),(79, 2049132822228)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,475905750,0,3807246000,[(207, 3331340250),(95, 2390654959266)],[223,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨29,951811500,0,7138586250,[(205, 2515043282193),(109, 2049132822228)],[237,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨30,475905750,0,3807246000,[(237, 3331340250),(207, 2515519187943),(111, 2390654959266)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(239, 3807246000),(223, 3807246000),(127, 2732177096304)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127,205,207,223,237,239]⟩
def initial : Sparse.Cells := [(31, 189, 164781792192231),(30, 49, 88389189638526),(29, 7, 10654872102108),(28, 40, 36305277455488),(27, 12, 7509354087024),(26, 2, 677437760024),(25, 100, -233469229426183),(24, 30, -31704234965652),(23, 5, -5298316333442),(22, 28, -38182391573984),(21, 10, -13665122764280),(20, 2, -2737783610356),(19, 42, -163915736911547),(18, 9, -47826265954329),(17, 15, -37948337379860),(16, 3, -7596806062222),(15, 4, -15682996655384),(14, 1, -3922652786846),(13, 18, -78261061826358),(12, 5, -11337477911115),(11, 5, -32164685057695),(10, 2, -12869681269078),(9, 8, -34801730375048),(8, 2, -8704239839762),(7, 3, -6808197615669),(6, 1, -2270826922473),(5, 3, -19304521903617),(4, 1, -6436268351789),(3, 2, -12872536703578),(2, 1, -6437220163289),(1, 1, -6437220163289),(0, 1, -6437696069039)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,118,[]⟩]
def batchB001 : List Choice := [⟨3,70,[]⟩]
def batchB002 : List Choice := [⟨5,66,[]⟩]
def batchB003 : List Choice := [⟨7,31,[]⟩,⟨9,9,[]⟩,⟨11,6,[]⟩,⟨13,9,[]⟩,⟨15,4,[]⟩,⟨19,23,[15]⟩]
def batchB009 : List Choice := [⟨23,17,[9]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩,⟨37,6,[]⟩,⟨39,4,[]⟩,⟨45,3,[]⟩,⟨47,2,[]⟩,⟨55,5,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨237,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB009)))⟩
end NOTTKernel.R02329

namespace NOTTKernel.R02329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02329

namespace NOTTKernel.R02329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02329

namespace NOTTKernel.R02329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02329

namespace NOTTKernel.R02329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 21, 26286315001222563727640701177703758251771864712717114971161610490510673004723509308759816002543049017673454611032703625280232569159215172498293815639383339101027087380898575182473017719657596034198255653971444986142743538303472588219486439966039898573279783364821094714042865093154102981841543586734103738958212982686638527593947352888074645977979890463587192477462593139353316854920037893938691246710132818954410399154904713924185364428931163998234108315695074135094904982075610107169408030478457662948370000520338854712141072745917995280657979419358593168937326525514435109061581742444794702887551841554041489672160967780045500886792558122868629138297726858581583527139686693257782993513144445554084920026716931612530311199)] 13 343150901970059184522903019792776657115138)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 8, 6749426293154197759795209495166229239737700024974309163353690484556983601456992129290870408264094481642471707487925964329515334665870001537125005422947205799896889525586689883059137787223651787042995820531461389040928586722426124955192433376933952601902806821835839997702175)] 4 541396629527),(Sparse.frame 126 [(4503599627370496, 10, 11661867617432068923129913183601337994537038641919500766545967361387708734449944893392519812581402324738923660450641606004632570437960911723992839079005797393985457205567725280308598289029416228702726307060620619032624030517852013046419806730422203305268513019998758760203709255418579904681825658851666854190796963209284439610783608861553225759)] 4 541396629531),(Sparse.frame 127 [(4503599627370496, 21, 26286315001222563727640701177703758251771864712717114971161610490510673004723509308759816002543049017673454611032703625280232569159215172498293815639383339101027087380898575182473017719657596034198255653971444986142743538303472588219486439966039898573279783364821094714042865093154102981841543586734103738958212982686638527593947352888074645977979890463587192477462593139353316854920037893938691246710132818954410399154904713924185364428931163998234108315695074135094904982075610107169408030478457662948370000520338854712141072745917995280657979419358593168937326525514435109061581742444794702887551841554041489672160967780045500886792558122868629138297726858581583527139686693257782993513144445554084920026716931612530311199)] 7 4650561917578731640855)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 118 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 22 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02329

namespace NOTTKernel.R02329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02329

namespace NOTTKernel.R02329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02329

namespace NOTTKernel.R02329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02329

namespace NOTTKernel.R02329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02329

namespace NOTTKernel.R02329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02329

namespace NOTTKernel.R02329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB009)))
end NOTTKernel.R02329

namespace NOTTKernel.R02329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,13,77],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02329
