import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,37],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005447651405,[],[[250825721433600000,0,2,3],[251210891534300000,0,3,4],[470961536666900000,0,4,5],[13500925182600000000,25,6,20,157],[7782359150000000,1,0],[7782359150000000,1,1],[7782359150000000,1,2],[7782359150000000,1,3],[7782359150000000,1,4],[7782359150000000,1,5],[7782359150000000,1,6]]⟩
def wire : List Int := (([7,4,-5395739500536,26,0,0,0,275466155057,0,0,1,1,1,274687919142,0,1,0,778235915,2,1,1,274687919142,0,1,0,778235915,3,2,1,273909683227,0,2,2,1556471830,1,1556471830,5,2,1,273909683227,0,1,1,1556471830,7,3,1,273131447312] ++ ([0,2,5,2334707745,3,2334707745,9,2,1,273909683227,0,1,1,2509813686166,11,3,1,273131447312,0,2,9,2334707745,3,2510591922081,13,3,1,273131447312,0,2,9,2334707745,5,2334707745,15,4,1,272353211397,0,3,13,3112943660,11,3112943660,7,3112943660,19,3] ++ [1,273131447312,0,1,3,2514443623088,23,4,1,272353211397,0,2,19,3112943660,7,2515221859003,27,4,1,272353211397,0,2,19,2511370157996,11,3112943660,31,5,1,271574975482,0,3,27,3891179575,23,3891179575,15,3891179575,37,3,1,273131447312,0,1,5,4711950074414,39,4])) ++ ([1,272353211397,0,2,37,3112943660,7,4712728310329,45,4,1,272353211397,0,2,37,3112943660,13,4712728310329,47,5,1,271574975482,0,3,45,3891179575,39,3891179575,15,4713506546244,55,5,1,271574975482,0,2,39,2516000094918,23,3891179575,63,6,1,270796739567,0,3,55,4669415490] ++ ([47,4669415490,31,4669415490,101,4,1,2334707745,0,1,37,1083186958268,103,5,1,1556471830,0,2,101,3891179575,39,1353983697835,109,5,1,1556471830,0,2,101,3891179575,45,1353983697835,111,6,1,778235915,0,3,109,4669415490,103,4669415490,47,1624780437402,119,6,1,778235915] ++ [0,2,103,2516778330833,55,1624780437402,127,7,1,0,0,3,119,5447651405,111,5447651405,63,1895577176969])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,101,103,109,111,119,127],26,127,-5395739500536,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,275466155057,0,1911920131184,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,101,103,109,111,119,127]⟩] (HAppend.hAppend [⟨1,274687919142,0,1911141895269,[(0, 778235915)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,101,103,109,111,119,127]⟩] [⟨2,274687919142,0,1911141895269,[(0, 778235915)],[2,3,7,11,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,273909683227,0,1909585423439,[(2, 1556471830),(1, 1556471830)],[3,7,11,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,273909683227,0,1909585423439,[(1, 1556471830)],[5,7,13,15,23,31,37,39,45,47,55,63,101,103,109,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,273131447312,0,1907250715694,[(5, 2334707745),(3, 2334707745)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,273909683227,0,1909585423439,[(1, 2509813686166)],[9,11,13,15,27,31,45,47,63,109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,273131447312,0,1907250715694,[(9, 2334707745),(3, 2510591922081)],[11,15,27,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,273131447312,0,1907250715694,[(9, 2334707745),(5, 2334707745)],[13,15,31,45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,272353211397,0,1904137772034,[(13, 3112943660),(11, 3112943660),(7, 3112943660)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,273131447312,0,1637232212042,[(3, 2514443623088)],[19,23,27,31,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,272353211397,0,1634119268382,[(19, 3112943660),(7, 2515221859003)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,272353211397,0,1904137772034,[(19, 2511370157996),(11, 3112943660)],[27,31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,271574975482,0,1900246592459,[(27, 3891179575),(23, 3891179575),(15, 3891179575)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,273131447312,0,1097195204738,[(5, 4711950074414)],[37,39,45,47,55,63,101,103,109,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,272353211397,0,1364100764730,[(37, 3112943660),(7, 4712728310329)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,272353211397,0,1364100764730,[(37, 3112943660),(13, 4712728310329)],[45,47,63,109,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,271574975482,0,1630228088807,[(45, 3891179575),(39, 3891179575),(15, 4713506546244)],[47,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,271574975482,0,1630228088807,[(39, 2516000094918),(23, 3891179575)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,270796739567,0,1895577176969,[(55, 4669415490),(47, 4669415490),(31, 4669415490)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 37 (default : Site)) (HAppend.hAppend [⟨20,2334707745,0,14008246470,[(37, 1083186958268)],[101,103,109,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,1556471830,0,10117066895,[(101, 3891179575),(39, 1353983697835)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨22,1556471830,0,10117066895,[(101, 3891179575),(45, 1353983697835)],[109,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,778235915,0,5447651405,[(109, 4669415490),(103, 4669415490),(47, 1624780437402)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,778235915,0,5447651405,[(103, 2516778330833),(55, 1624780437402)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 5447651405),(111, 5447651405),(63, 1895577176969)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,101,103,109,111,119]⟩
def initial : Sparse.Cells := [(25, 80, 76871843564778),(24, 14, 23305954751185),(23, 24, 34887255960084),(22, 4, 4940806403156),(21, 5, 3108191111938),(20, 1, 401732239891),(19, 42, -61142619332579),(18, 9, -7009151951536),(17, 15, 2424527144550),(16, 3, 473231890185),(15, 4, -2713367098868),(14, 1, -681454718377),(13, 18, -56754109976173),(12, 5, -9374281804564),(11, 5, -14379241130215),(10, 2, -5757922339406),(9, 8, -33070628273744),(8, 2, -8273882955756),(7, 3, -8648438612130),(6, 1, -2885147578455),(5, 3, -16173210255138),(4, 1, -5393404792791),(3, 2, -10786809585582),(2, 1, -5394961264621),(1, 1, -5394961264621),(0, 1, -5395739500536)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,104,[]⟩]
def batchB001 : List Choice := [⟨2,54,[]⟩,⟨3,33,[]⟩]
def batchB003 : List Choice := [⟨5,38,[]⟩,⟨7,12,[]⟩,⟨9,21,[]⟩,⟨11,10,[]⟩,⟨13,10,[]⟩]
def batchB008 : List Choice := [⟨15,6,[]⟩,⟨19,9,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R00628

namespace NOTTKernel.R00628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00628

namespace NOTTKernel.R00628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00628

namespace NOTTKernel.R00628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00628

namespace NOTTKernel.R00628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 24, 11249717168525961037719606728979841537551420440639788483172376535670565822289799640353285580249799097792398757491055152076131595367670986956721788392729152842972474595272162986850331615600737167971182851845419622132801775090596961947296116657650209318373270483756980896318940011193018695764560652073037134985235226985849701869297175254711575407941294050565993191084100617116383465352747457777198515352087097218972516961278362369174795978379049797742473034231928354331657752504326012594012794846658895230129890560932823973642955014854553839065722860317129587268794405078801014269954222645020338286628330045591810283336205379072531367855409408541343471818836233197286089181597312604547164232887212737672485163415425778718639879023534907508821945798433450353189631942557573039977277270688260434446036964164375073112089)] 12 82447198326324279713311236525094082561)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 8, 5006198577076719494141410013168676014159331674732841995318142433569711034115009362226622053202829367453834540367061438070939666516710700746867633917489919252370640646492580046376533858858151806914877527213546039042994415976883669479746818586667836459775707748515865)] 3 230733843),(Sparse.frame 127 [(2251799813685248, 24, 11249717168525961037719606728979841537551420440639788483172376535670565822289799640353285580249799097792398757491055152076131595367670986956721788392729152842972474595272162986850331615600737167971182851845419622132801775090596961947296116657650209318373270483756980896318940011193018695764560652073037134985235226985849701869297175254711575407941294050565993191084100617116383465352747457777198515352087097218972516961278362369174795978379049797742473034231928354331657752504326012594012794846658895230129890560932823973642955014854553839065722860317129587268794405078801014269954222645020338286628330045591810283336205379072531367855409408541343471818836233197286089181597312604547164232887212737672485163415425778718639879023534907508821945798433450353189631942557573039977277270688260434446036964164375073112089)] 3 130078743)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 104 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 8 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00628

namespace NOTTKernel.R00628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00628

namespace NOTTKernel.R00628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00628

namespace NOTTKernel.R00628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00628

namespace NOTTKernel.R00628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00628

namespace NOTTKernel.R00628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB008))
end NOTTKernel.R00628

namespace NOTTKernel.R00628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,37],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00628
