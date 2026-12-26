import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,3,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009284242807,[],[[393745698658300000,0,1,2],[314508019289200000,0,4,5],[61272358613700000,4,1,2],[43782799281600000,4,3,4],[75786394077000000000,5,2,4],[92973000129500000,4,4,5],[6140499065380000000,1,6],[248671260063000000000,5,5,6],[13263204010000000,1,0],[13263204010000000,1,1],[13263204010000000,1,2],[13263204010000000,1,3],[13263204010000000,1,4],[13263204010000000,1,5]]⟩
def wire : List Int := (([7,2,-6765443881793,23,0,0,0,666614106010,0,0,1,1,0,817554334635,0,1,0,-150940228625,2,1,1,7957922402,0,1,0,658656183608,3,2,1,475253755185,0,2,2,-934591665566,1,684601158900,5,2,1,1332330757119,0,1,1,2907904141615,7,3,1,990030177669] ++ [0,2,5,1026901738350,3,-1544329267452,9,2,1,346526143541,0,1,1,942056382188,11,3,1,4225564091,0,2,9,1026901738350,3,1413084573282,13,3,1,861302566025,0,2,9,2393127719131,5,1413084573282,15,4,1,519001986575,0,3,13,1369202317800,11,-2059105689936,7,1884112764376,21,3]) ++ ([1,815330600345,0,1,5,1551000470322,23,4,1,473030020895,0,2,21,1369202317800,7,2068000627096,29,4,1,344302409251,0,2,21,1884112764376,13,2068000627096,31,5,1,2001829801,0,3,29,1711502897250,23,2355140955470,15,2585000783870,35,3,1,838630571859,0,1,3,2054949742870,39,4] ++ ([1,1353406994343,0,2,35,-2059105689936,7,1691572926196,43,4,1,367602380765,0,2,35,1884112764376,11,1691572926196,47,5,1,882378803249,0,3,43,-2573882112420,39,2355140955470,15,1328196109522,55,5,1,836406837569,0,2,39,2585000783870,23,-1816884083370,63,6,1,365378646475,0,3,55,2826169146564] ++ [47,3102000940644,31,-2180260900044,107,5,1,2223734290,0,1,43,1826893232375,111,6,1,517000156774,0,2,107,-3088658534904,47,2192271878850,127,7,1,0,0,2,111,3619001097418,63,2557650525325])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,107,111,127],23,127,-6765443881793,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,666614106010,0,2040433810539,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,107,111,127]⟩] [⟨1,817554334635,0,2872242839753,[(0, -150940228625)],[1,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,107,111,127]⟩]) (HAppend.hAppend [⟨2,7957922402,0,1381777626931,[(0, 658656183608)],[2,3,7,11,15,23,31,35,39,43,47,55,63,107,111,127]⟩] (HAppend.hAppend [⟨3,475253755185,0,2316369292497,[(2, -934591665566),(1, 684601158900)],[3,7,11,15,23,31,35,39,43,47,55,63,107,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1332330757119,0,5524005757229,[(1, 2907904141615)],[5,7,13,15,21,23,29,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,990030177669,0,4800531207847,[(5, 1026901738350),(3, -1544329267452)],[7,15,23,31,39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,346526143541,0,1930186457565,[(1, 942056382188)],[9,11,13,15,29,31,43,47,63,107,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4225564091,0,903284719215,[(9, 1026901738350),(3, 1413084573282)],[11,15,31,43,47,63,107,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,861302566025,0,4156893149627,[(9, 2393127719131),(5, 1413084573282)],[13,15,29,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,519001986575,0,2962390409151,[(13, 1369202317800),(11, -2059105689936),(7, 1884112764376)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,815330600345,0,3973005286907,[(5, 1551000470322)],[21,23,29,31,55,63,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,473030020895,0,2732530580751,[(21, 1369202317800),(7, 2068000627096)],[23,31,55,63,127]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,344302409251,0,2088892522531,[(21, 1884112764376),(13, 2068000627096)],[29,31,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,2001829801,0,377389625281,[(29, 1711502897250),(23, 2355140955470),(15, 2585000783870)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,838630571859,0,4241348559265,[(3, 2054949742870)],[35,39,43,47,55,63,107,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,1353406994343,0,7968820455759,[(35, -2059105689936),(7, 1691572926196)],[39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,367602380765,0,2357235794889,[(35, 1884112764376),(11, 1691572926196)],[43,47,63,107,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,882378803249,0,5659651465969,[(43, -2573882112420),(39, 2355140955470),(15, 1328196109522)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,836406837569,0,5383819671889,[(39, 2585000783870),(23, -1816884083370)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,365378646475,0,2557650525325,[(55, 2826169146564),(47, 3102000940644),(31, -2180260900044)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 43 (default : Site)) (HAppend.hAppend [⟨20,2223734290,0,530342562514,[(43, 1826893232375)],[107,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,517000156774,0,3619001097418,[(107, -3088658534904),(47, 2192271878850)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(111, 3619001097418),(63, 2557650525325)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,107,111]⟩
def initial : Sparse.Cells := [(22, 65, 55367363338296),(21, 23, -54996687259817),(20, 5, -6580271518899),(19, 42, -80294296706151),(18, 9, -36120361305588),(17, 18, -72434016885698),(16, 5, -15714737680774),(15, 5, -27550154511439),(14, 2, -9163262829529),(13, 15, -20307544264873),(12, 3, -2613960884533),(11, 4, -14227674380019),(10, 1, -2457479498481),(9, 8, -38700987784911),(8, 2, -6176595404620),(7, 3, -15394419158585),(6, 1, -5974327728230),(5, 3, -19343399080626),(4, 1, -4008479968803),(3, 2, -13273162315269),(2, 1, -6106787698185),(1, 1, -6916384110418),(0, 1, -6765443881793)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,109,[]⟩]
def batchB001 : List Choice := [⟨3,52,[]⟩,⟨5,4,[]⟩,⟨7,10,[]⟩]
def batchB004 : List Choice := [⟨9,33,[]⟩,⟨11,19,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨35,3,[]⟩,⟨39,0,[]⟩,⟨43,4,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨107,1,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R03352

namespace NOTTKernel.R03352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03352

namespace NOTTKernel.R03352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03352

namespace NOTTKernel.R03352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03352

namespace NOTTKernel.R03352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 16, 46136965154116539171450475854278466337422910074158603344457467801597454570713363632891521300098250647466203605498869760969901434151851632103673039450546333972669909005111751077829319343626897554604111745808996482983896040889488355074120291116804174897355259628523863283462820993220751834623804178887316764960389914550772272749327196297379395414592316768918934952045494772374816902726677175134753425058087214051337598655372732439111171252358263965928100159318299742311803914724946845221484534913686410934018917383317424199274572754966)] 10 67832620258971276823480156297218)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 6, 11562088594611275738707199880098424618970927806883553857092131855020532433071848803865544393844828477243075658199731667516997021322364536210346804539206842412918727602385216726154723169577649418715426838)] 2 63503),(Sparse.frame 127 [(1125899906842624, 16, 46136965154116539171450475854278466337422910074158603344457467801597454570713363632891521300098250647466203605498869760969901434151851632103673039450546333972669909005111751077829319343626897554604111745808996482983896040889488355074120291116804174897355259628523863283462820993220751834623804178887316764960389914550772272749327196297379395414592316768918934952045494772374816902726677175134753425058087214051337598655372732439111171252358263965928100159318299742311803914724946845221484534913686410934018917383317424199274572754966)] 5 1882733420804119)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 109 :=
  Sparse.segment view sB000P00000_1 96 [] [] 13 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03352

namespace NOTTKernel.R03352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03352

namespace NOTTKernel.R03352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03352

namespace NOTTKernel.R03352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03352

namespace NOTTKernel.R03352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R03352

namespace NOTTKernel.R03352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,3,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03352
