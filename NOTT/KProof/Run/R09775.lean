import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,11,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨15120000000000,151226979881967360,[1,1,1,2,1,3,2,5,2,7,1,4,9,16],[[6584331722389344000000,0,4,5],[2658582372569760000000,15],[9337003217438400000000,1,4],[46745045712590400000000,1,5],[44966469945600000000,1,0],[44966469945600000000,1,1],[44966469945600000000,1,2],[44966469945600000000,1,3],[1,33,5,0,79757471177092800000000000],[1,34,5,1,79757471177092800000000000],[1,33,7,0,79757471177092800000000000],[1,34,7,1,26585823725697600000000000],[1,33,15,0,79757471177092800000000000],[1,34,15,1,15951494235418560000000000],[1,33,31,0,79757471177092800000000000],[1,34,31,1,11393924453870400000000000],[1,33,37,0,79757471177092800000000000],[1,34,37,1,79757471177092800000000000],[1,33,39,0,159514942354185600000000000],[1,34,39,1,39878735588546400000000000],[1,33,47,0,239272413531278400000000000],[1,34,47,1,26585823725697600000000000],[1,33,63,0,319029884708371200000000000],[1,34,63,1,19939367794273200000000000]]⟩
def wire : List Int := ([6,7,-2371474610827,14,0,0,0,372102611176,0,0,1,1,0,371805213888,0,1,0,297397288,2,1,0,371805213888,0,1,0,297397288,3,2,1,371507816600,0,2,2,594794576,1,594794576,5,2,1,371507816600,-5274965024940,1,1,594794576,7,3,1,371210419312] ++ ([-1758321674980,2,5,892191864,3,892191864,11,3,1,371210419312,0,1,3,892191864,15,4,1,370913022024,-1054993004988,2,11,1189589152,7,1189589152,27,4,1,309457752530,0,1,11,247010667128,31,5,1,309160355242,-753566432135,2,27,1486986440,15,308763333910,37,3,1,62347461358,-5274965024940,1] ++ [5,5282197813338,39,4,1,62050064070,-2637482512470,2,37,1189589152,7,5591358168580,47,5,1,61752666782,-1758321674980,2,39,1486986440,15,5900518523822,63,6,1,0,-1318741256235,2,47,370516000692,31,1854962131452]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,27,31,37,39,47,63],14,63,-2371474610827,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,372102611176,0,2105244168748,[],[0,1,2,3,5,7,11,15,27,31,37,39,47,63]⟩] (HAppend.hAppend [⟨1,371805213888,0,2104946771460,[(0, 297397288)],[1,3,5,7,11,15,27,31,37,39,47,63]⟩] [⟨2,371805213888,0,2104946771460,[(0, 297397288)],[2,3,7,11,15,27,31,39,47,63]⟩])) (HAppend.hAppend [⟨3,371507816600,0,2104351976884,[(2, 594794576),(1, 594794576)],[3,7,11,15,27,31,39,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,371507816600,-5274965024940,2165807246378,[(1, 594794576)],[5,7,15,31,37,39,47,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,371210419312,-1758321674980,2164915054514,[(5, 892191864),(3, 892191864)],[7,15,31,39,47,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,371210419312,0,2103459785020,[(3, 892191864)],[11,15,27,31,47,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,370913022024,-1054993004988,2163725465362,[(11, 1189589152),(7, 1189589152)],[15,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨8,309457752530,0,1856449117892,[(11, 247010667128)],[27,31,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨9,309160355242,-753566432135,1854962131452,[(27, 1486986440),(15, 308763333910)],[31,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,62347461358,-5274965024940,373192576284,[(5, 5282197813338)],[37,39,47,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,62050064070,-2637482512470,372002987132,[(37, 1189589152),(7, 5591358168580)],[39,47,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,61752666782,-1758321674980,370516000692,[(39, 1486986440),(15, 5900518523822)],[47,63]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,0,-1318741256235,0,[(47, 370516000692),(31, 1854962131452)],[63]⟩])))))).toArray,[3,5,7,11,15,27,31,37,39,47]⟩
def initial : Sparse.Cells := [(13, 16, 10922293342490),(12, 9, 14418951108285),(11, 4, 2027878758090),(10, 1, -2363349630565),(9, 7, -19816036692192),(8, 2, -4245359119942),(7, 5, -17117468214675),(6, 2, -4739380454198),(5, 3, -12384035706237),(4, 1, -7645547443903),(3, 2, -4741164837926),(2, 1, -2371177213539),(1, 1, -2371177213539),(0, 1, -2371474610827)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,9,[5,8]⟩]
def hB001P00000_1 : List Nat := [1,2,3,4,5,16,17,18,23,29,30,35,36,37,42,43,46,47,52,53,54,56,58,59,60,62,63,64,69,70,76,77,78,83,84,85,87,89,90,91,93,94,95,96]
def hB001P00000_2 : List Nat := (steps [(128,52,0,295879380507006368888368077705574581217844166635948772417476221863525660694023402919337199677458928141140194)])
def batchB001 : List Choice := [⟨5,196,(HAppend.hAppend hB001P00000_1 (HAppend.hAppend hB001P00000_2 []))⟩]
def batchB002 : List Choice := [⟨7,15,[1,7,8,13,14]⟩,⟨11,7,[3,6]⟩,⟨15,4,[2,3]⟩,⟨27,5,[1,4]⟩,⟨31,3,[1,2]⟩,⟨37,34,[1,2,3,4,5,6,7,8,9,10,11,24,26,28]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R09775

namespace NOTTKernel.R09775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09775

namespace NOTTKernel.R09775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09775

namespace NOTTKernel.R09775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09775

namespace NOTTKernel.R09775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09775

namespace NOTTKernel.R09775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 8, 757865644065516657587317450833295379475986487181219979253740082092760987398180519573382988442019969308348409669664226533241135152030320481237335642339882937399840069755046716014862258861098513032152017138053825689229577454378352682618696586483802030093)] 5 651177234544645)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 121 [(281474976710656, 2, 17658421642381016175141974667619291405360142048271970681978077197)] 1 31),(Sparse.frame 125 [(562949953421312, 8, 730630346313890934241882422927768972883170748845490149427335576864842595281469507775927787527835005887786663408457899664286656406891261417701426748937924171588232313054863688212834712759433185181326132931509178089384430195409790830549369109722595333354080649229)] 1 37),(Sparse.frame 126 [(281474976710656, 8, 23565405049434411097138551355798377331471433194070455374540984996555389486249071714909303604281295106881318251971910505006004149189415495036748145803911547559433048975446858473151280416119730496243327208005736677455973538296077904612020690205760424380030989)] 4 317957634055),(Sparse.frame 127 [(140737488355328, 8, 757865644065516657587317450833295379475986487181219979253740082092760987398180519573382988442019969308348409669664226533241135152030320481237335642339882937399840069755046716014862258861098513032152017138053825689229577454378352682618696586483802030093)] 4 317957634055)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  Sparse.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB001P00000_2 : Sparse.Jobs := [(Sparse.frame 121 [(1125899906842624, 4, 286038598696938750411135159264903884464601558238274660585531118837648346084224420167361441476223425095137082146616543749932516007949)] 1 39),(Sparse.frame 122 [(1125899906842624, 4, 296100893977608984427338327958180634077564861570078695515166360741481936931987032729354941455468952755365645636364304632481442316301)] 1 39),(Sparse.frame 123 [(562949953421312, 4, 2391899916080306394090167943710758079138717744143558942583812378578977017487763692127289927056592958863086697005639940922645118989)] 1 39),(Sparse.frame 124 [(562949953421312, 4, 2470511597960542597341755199126980525668997434318678086556561030635793713498180984950996504800199957934363277157727087349063352333)] 1 39)]
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 sB001P00000_2 192 :=
  Sparse.segment view sB001P00000_1 96 hB001P00000_2 sB001P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_3 : Sparse.Segment view sB001P00000_2 192 [] [] 196 :=
  Sparse.segment view sB001P00000_2 192 [] [] 4 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09775

namespace NOTTKernel.R09775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 (Sparse.join passB001P00000_2 passB001P00000_3))
end NOTTKernel.R09775

namespace NOTTKernel.R09775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09775

namespace NOTTKernel.R09775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R09775

namespace NOTTKernel.R09775
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,11,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09775
