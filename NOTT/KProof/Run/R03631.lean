import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,31,21],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007702747648,[],[[458600015249300000,0,1,2],[189173814653600000,4,1,2],[88478315410300000,4,3,4],[745740400333000000000,5,2,4],[14587783413910000000,1,5],[4351605901870000000,1,6],[11003925210000000,1,0],[11003925210000000,1,1],[11003925210000000,1,2],[11003925210000000,1,3],[11003925210000000,1,4]]⟩
def wire : List Int := (([7,6,-14849098810635,20,0,0,0,2037159431247,0,0,1,1,0,2983930189746,0,1,0,-946770758499,2,1,1,6602355123,0,1,0,2030557076124,3,2,1,953373113622,0,2,2,-1893541516998,1,4061114152248,5,2,1,3309780819647,0,1,1,3934298892691,7,3,1,1279223743523] ++ [0,2,5,6091671228372,3,-977551889703,9,2,1,2033634429504,0,1,1,1900591520484,11,3,1,3077353380,0,2,9,6091671228372,3,2850887280726,13,3,1,2359485059405,0,2,9,3608448262790,5,2850887280726,15,4,1,328927983281,0,3,13,8122228304496,11,-1303402519604,7,3801183040968,21,3]) ++ ([1,4874791767944,0,1,5,-4695032844891,23,4,1,2844234691820,0,2,21,8122228304496,7,-6260043793188,29,4,1,3924496007702,0,2,21,3801183040968,13,-6260043793188,31,5,1,1893938931578,0,3,29,10152785380620,23,4751478801210,15,-7825054741485,63,6,1,435160590187,0,1,31,8752670048346,85,4] ++ [1,4439631177757,0,1,21,1740642360748,87,5,1,2409074101633,0,2,85,10152785380620,23,2175802950935,93,5,1,3489335417515,0,2,85,4751478801210,29,2175802950935,95,6,1,1458778341391,0,3,93,12183342456744,87,5701774561452,31,2610963541122,127,7,1,0,0,2,95,10211448389737,63,3046124131309]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,63,85,87,93,95,127],20,127,-14849098810635,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2037159431247,0,5658239758418,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,63,85,87,93,95,127]⟩] [⟨1,2983930189746,0,9582338351540,[(0, -946770758499)],[1,3,5,7,9,11,13,15,21,23,29,31,63,85,87,93,95,127]⟩]) (HAppend.hAppend [⟨2,6602355123,0,3627682682294,[(0, 2030557076124)],[2,3,7,11,15,23,31,63,87,95,127]⟩] [⟨3,953373113622,0,5521224199292,[(2, -1893541516998),(1, 4061114152248)],[3,7,11,15,23,31,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3309780819647,0,13866593707510,[(1, 3934298892691)],[5,7,13,15,21,23,29,31,63,85,87,93,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1279223743523,0,7774922479138,[(5, 6091671228372),(3, -977551889703)],[7,15,23,31,63,87,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2033634429504,0,8762008146938,[(1, 1900591520484)],[9,11,13,15,29,31,63,93,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3077353380,0,2670336918566,[(9, 6091671228372),(3, 2850887280726)],[11,15,31,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2359485059405,0,12095967742666,[(9, 3608448262790),(5, 2850887280726)],[13,15,29,31,63,93,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,328927983281,0,3973739438170,[(13, 8122228304496),(11, -1303402519604),(7, 3801183040968)],[15,31,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,4874791767944,0,24672501285361,[(5, -4695032844891)],[21,23,29,31,63,85,87,93,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,2844234691820,0,16550272980865,[(21, 8122228304496),(7, -6260043793188)],[23,31,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,3924496007702,0,21951579560275,[(21, 3801183040968),(13, -6260043793188)],[29,31,63,93,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,1893938931578,0,11798794179655,[(29, 10152785380620),(23, 4751478801210),(15, -7825054741485)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,435160590187,0,3046124131309,[(31, 8752670048346)],[63,127]⟩] (List.replicate 21 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4439631177757,0,26066008331809,[(21, 1740642360748)],[85,87,93,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨16,2409074101633,0,15913222951189,[(85, 10152785380620),(23, 2175802950935)],[87,95,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3489335417515,0,22394790846481,[(85, 4751478801210),(29, 2175802950935)],[93,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,1458778341391,0,10211448389737,[(93, 12183342456744),(87, 5701774561452),(31, 2610963541122)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(95, 10211448389737),(63, 3046124131309)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,63,85,87,93,95]⟩
def initial : Sparse.Cells := [(19, 39, 78255434261471),(18, 24, -166425475629683),(17, 4, -48110094754890),(16, 5, -57346312468500),(15, 1, -14815961160586),(14, 15, -46085713432169),(13, 15, -177375764157359),(12, 3, -44573021248319),(11, 4, -61386348492274),(10, 1, -16556603521334),(9, 8, -58280227831586),(8, 2, -19297513181577),(7, 3, -28548670927221),(6, 1, -13895278048650),(5, 3, -34171841895872),(4, 1, -11861570676443),(3, 2, -26446838668395),(2, 1, -12818541734511),(1, 1, -15795869569134),(0, 1, -14849098810635)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,40,46,54,55,57,79,80,88,89,95]
def hB000P00000_2 : List Nat := [102,103,105,108,112,113,115,116,133,138,146,154,155,163,164,172,173,180,181,183,186,190,191]
def batchB000 : List Choice := [⟨2,192,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,35,[18,26,34]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨9,8,[]⟩,⟨11,8,[]⟩,⟨13,2,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R03631

namespace NOTTKernel.R03631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03631

namespace NOTTKernel.R03631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03631

namespace NOTTKernel.R03631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03631

namespace NOTTKernel.R03631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 11, 1723454023440963063651878933995894546386519452869487634509252638342178266001145843927236919061335453480630398546298197181559279064726459899817094056842959085183712936954794676012194063532354843731759314718556598178677344697706990805206282143223927782748760987849744178024380211654787678798280311520730519537529403461836083701845927888983893977510614630869532854809780776979)] 8 9522579054656653480695810)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 6, 461886111016687351782944673668810401197165006565284777877140427072732705886490048484310157765561635571591038557851222453427194509214960571725740617521514033991884281430446116392737378784626645443631926500880403)] 3 264304655),(Sparse.frame 126 [(4503599627370496, 11, 3612482477824313482146334408378918693868706706633529019973660783412231091604576488072845723474920012524823153931881507147133851889374678050554383392190600241967024572741557132052779525702622971985570530329807667753635694986422711225709482918082793868591048785429472221059474402804577603407297142500389001960502686234393410015354526144228858182799038338548633388855658642025988115)] 4 541295949839),(Sparse.frame 127 [(2251799813685248, 11, 1723454023440963063651878933995894546386519452869487634509252638342178266001145843927236919061335453480630398546298197181559279064726459899817094056842959085183712936954794676012194063532354843731759314718556598178677344697706990805206282143223927782748760987849744178024380211654787678798280311520730519537529403461836083701845927888983893977510614630869532854809780776979)] 7 4649696804031569082371)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 192 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 96 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03631

namespace NOTTKernel.R03631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03631

namespace NOTTKernel.R03631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03631

namespace NOTTKernel.R03631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R03631

namespace NOTTKernel.R03631
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,31,21],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03631
