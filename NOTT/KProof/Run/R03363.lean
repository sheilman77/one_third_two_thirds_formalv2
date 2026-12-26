import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,5,15],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003159694287,[],[[351669672640300000,0,1,2],[251735929347000000,0,4,5],[361258762709100000,0,5,6],[353356353037000000,27,7958],[4513848980000000,1,0],[4513848980000000,1,1],[4513848980000000,1,2],[4513848980000000,1,3],[4513848980000000,1,4],[4513848980000000,1,5],[4513848980000000,1,6]]⟩
def wire : List Int := (([7,6,-6048030813837,26,0,0,0,356516047323,-2120138118222,0,1,1,0,356064662425,-2120138118222,1,0,451384898,2,1,1,356064662425,0,1,0,451384898,3,2,1,355613277527,0,2,2,902769796,1,902769796,5,2,1,355613277527,-2120138118222,1,1,3517599496199,7,3,1,355161892629] ++ ([0,2,5,1354154694,3,1354154694,9,2,1,355613277527,-2120138118222,1,1,902769796,11,3,1,355161892629,0,2,9,1354154694,3,1354154694,13,3,1,355161892629,-2120138118222,2,9,3518050881097,5,1354154694,15,4,1,354710507731,0,3,13,1805539592,11,1805539592,7,1805539592,21,3] ++ [1,355161892629,-2120138118222,1,5,1354154694,23,4,1,354710507731,0,2,21,1805539592,7,1805539592,29,4,1,354710507731,-2120138118222,2,21,1805539592,13,1805539592,31,5,1,354259122833,0,3,29,2256924490,23,2256924490,15,2256924490,37,3,1,355161892629,-2120138118222,1,5,2518713448164,39,4])) ++ ([1,354710507731,0,2,37,1805539592,7,2519164833062,45,4,1,354710507731,-2120138118222,2,37,1805539592,13,2519164833062,47,5,1,354259122833,0,3,45,2256924490,39,2256924490,15,2519616217960,53,4,1,354710507731,-2120138118222,2,37,1805539592,21,1805539592,55,5,1,354259122833,0,3,53,2256924490] ++ ([39,2256924490,23,2256924490,61,5,1,354259122833,-2120138118222,3,53,2256924490,45,2256924490,29,2256924490,63,6,1,353807737935,0,4,61,2708309388,55,2708309388,47,2708309388,31,2708309388,79,5,1,902769796,0,1,15,5381626316766,95,6,1,451384898,0,2,79,2708309388,31,5735434054701] ++ [111,6,1,451384898,0,2,79,2520067602858,47,2122846427610,127,7,1,0,0,3,111,3159694286,95,3159694286,63,2476654165545])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,79,95,111,127],26,127,-6048030813837,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,356516047323,-2120138118222,2486133248403,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,79,95,111,127]⟩] (HAppend.hAppend [⟨1,356064662425,-2120138118222,2485681863505,[(0, 451384898)],[1,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,79,95,111,127]⟩] [⟨2,356064662425,0,2485681863505,[(0, 451384898)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127]⟩])) (HAppend.hAppend [⟨3,355613277527,0,2484779093709,[(2, 902769796),(1, 902769796)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,355613277527,-2120138118222,2484779093709,[(1, 3517599496199)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,355161892629,0,2483424939015,[(5, 1354154694),(3, 1354154694)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,355613277527,-2120138118222,2484779093709,[(1, 902769796)],[9,11,13,15,29,31,45,47,61,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,355161892629,0,2483424939015,[(9, 1354154694),(3, 1354154694)],[11,15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,355161892629,-2120138118222,2483424939015,[(9, 3518050881097),(5, 1354154694)],[13,15,29,31,45,47,61,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,354710507731,0,2481619399423,[(13, 1805539592),(11, 1805539592),(7, 1805539592)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,355161892629,-2120138118222,2483424939015,[(5, 1354154694)],[21,23,29,31,53,55,61,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,354710507731,0,2481619399423,[(21, 1805539592),(7, 1805539592)],[23,31,55,63,95,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,354710507731,-2120138118222,2481619399423,[(21, 1805539592),(13, 1805539592)],[29,31,61,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,354259122833,0,2479362474933,[(29, 2256924490),(23, 2256924490),(15, 2256924490)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,355161892629,-2120138118222,2130068585978,[(5, 2518713448164)],[37,39,45,47,53,55,61,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,354710507731,0,2128263046386,[(37, 1805539592),(7, 2519164833062)],[39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,354710507731,-2120138118222,2128263046386,[(37, 1805539592),(13, 2519164833062)],[45,47,61,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,354259122833,0,2126006121896,[(45, 2256924490),(39, 2256924490),(15, 2519616217960)],[47,63,111,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨18,354710507731,-2120138118222,2481619399423,[(37, 1805539592),(21, 1805539592)],[53,55,61,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,354259122833,0,2479362474933,[(53, 2256924490),(39, 2256924490),(23, 2256924490)],[55,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨20,354259122833,-2120138118222,2479362474933,[(53, 2256924490),(45, 2256924490),(29, 2256924490)],[61,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,353807737935,0,2476654165545,[(61, 2708309388),(55, 2708309388),(47, 2708309388),(31, 2708309388)],[63,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,902769796,0,5868003674,[(15, 5381626316766)],[79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,451384898,0,3159694286,[(79, 2708309388),(31, 5735434054701)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,451384898,0,3159694286,[(79, 2520067602858),(47, 2122846427610)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(111, 3159694286),(95, 3159694286),(63, 2476654165545)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,79,95,111]⟩
def initial : Sparse.Cells := [(25, 94, 56447867966777),(24, 23, 32533264839264),(23, 23, 28822815495819),(22, 8, 5254964994481),(21, 48, -123932958251622),(20, 8, -27088174283608),(19, 10, -26725623577902),(18, 2, -6776557419882),(17, 15, -24724937392231),(16, 3, -6388797189618),(15, 4, -7071237232742),(14, 1, -2131404602798),(13, 15, -62485326794281),(12, 3, -13940875070028),(11, 4, -17140674406622),(10, 1, -4648763896268),(9, 8, -37798045539647),(8, 2, -9297527792536),(7, 3, -18135967513347),(6, 1, -8166814777365),(5, 3, -14619270786944),(4, 1, -4650118050962),(3, 2, -12093353318286),(2, 1, -6047579428939),(1, 1, -8167717547161),(0, 1, -8168168932059)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,80,87,90]
def hB000P00000_2 : List Nat := [97,100,102,147,154,157,164,167,189]
def hB000P00000_3 : List Nat := [196,199,201,203,207,210]
def batchB000 : List Choice := [⟨2,211,(HAppend.hAppend hB000P00000_1 (HAppend.hAppend hB000P00000_2 hB000P00000_3))⟩]
def batchB001 : List Choice := [⟨3,93,[1,47,50,72,79,82,89,92]⟩]
def batchB002 : List Choice := [⟨5,58,[23]⟩,⟨7,18,[]⟩]
def batchB004 : List Choice := [⟨9,58,[47]⟩,⟨11,12,[]⟩,⟨13,18,[]⟩]
def batchB007 : List Choice := [⟨15,6,[]⟩,⟨21,50,[1,14,19,22,25,38,43,46,49]⟩,⟨23,4,[]⟩,⟨29,10,[7]⟩,⟨31,2,[]⟩,⟨37,4,[]⟩,⟨39,0,[]⟩,⟨45,2,[]⟩,⟨47,0,[]⟩,⟨53,2,[]⟩,⟨55,0,[]⟩,⟨61,1,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]
def batchB022 : List Choice := [⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB004 (HAppend.hAppend batchB007 batchB022)))⟩
end NOTTKernel.R03363

namespace NOTTKernel.R03363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03363

namespace NOTTKernel.R03363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03363

namespace NOTTKernel.R03363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03363

namespace NOTTKernel.R03363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 16584441851691264022051313967042221713028730322664914569218333642413603522196029143842452621180859126794360403578294163239961549448332373767795771054544595304713425445698758912982654841732602795987203706715956651577909681248844682324949741022564659422130903701574246979603876209161865632706084379811916387925009751523731135626465546782036190908807141619355831785062301315778612560707331050370194291822172332699535745586283200558784294304340324021193889759001451956942611540658700036699305113881960473)] 11 81813550465121074656927472544651266)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 15, 4481091421810135866579798894791200706574149167931565864978140506687011904319959523775269918286233707673077784624054345313998660842384601084248749694590781090167597623043568491320226430251518066353687379027205142016917813051831295216635647060581288404995380378043384532205436949343900584242214803767561761127300337176599352509530539634581813718062693581117330376688118461957635012623969085134441585874218753949081165835946671477761927888178526917360796508084729931146497400040687726038909041381653762779473461986852889)] 2 129079),(Sparse.frame 127 [(1125899906842624, 15, 16584441851691264022051313967042221713028730322664914569218333642413603522196029143842452621180859126794360403578294163239961549448332373767795771054544595304713425445698758912982654841732602795987203706715956651577909681248844682324949741022564659422130903701574246979603876209161865632706084379811916387925009751523731135626465546782036190908807141619355831785062301315778612560707331050370194291822172332699535745586283200558784294304340324021193889759001451956942611540658700036699305113881960473)] 10 39948022688047399734827867453443)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 6, 1929218325578339209483874483298948515877523085319748035967122703487771292499663618719886647893657391916469334068654932486727828894644075632631640692146470993112385001866575872967957079984228123615257)] 2 129079),(Sparse.frame 126 [(2251799813685248, 6, 47658741713136504831080625510156480633952175978199356375970816025167778898424512523444343263327217724055060611871776444487363986386466163411114887510881879337646538539822354583941895097832311896629723161)] 3 264353823),(Sparse.frame 127 [(1125899906842624, 15, 16584441851691264022051313967042221713028730322664914569218333642413603522196029143842452621180859126794360403578294163239961549448332373767795771054544595304713425445698758912982654841732602795987203706715956651577909681248844682324949741022564659422130903701574246979603876209161865632706084379811916387925009751523731135626465546782036190908807141619355831785062301315778612560707331050370194291822172332699535745586283200558784294304340324021193889759001451956942611540658700036699305113881960473)] 5 1108780364412959)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 192 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 hB000P00000_3 [] 211 :=
  FilterStep.segment view sB000P00000_2 192 hB000P00000_3 [] 19 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03363

namespace NOTTKernel.R03363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R03363

namespace NOTTKernel.R03363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03363

namespace NOTTKernel.R03363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03363

namespace NOTTKernel.R03363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03363

namespace NOTTKernel.R03363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03363

namespace NOTTKernel.R03363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03363

namespace NOTTKernel.R03363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB004 (Sparse.both passB007 passB022)))
end NOTTKernel.R03363

namespace NOTTKernel.R03363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,5,15],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03363
