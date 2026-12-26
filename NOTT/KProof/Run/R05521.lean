import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,13,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037313488801,[],[[311119224663400000,4,1,2],[32841166403930000,7,4,5],[13846680816800000,4,6,7],[3466224304806000000,27,8688],[46641861000000000,1,0],[46641861000000000,1,1],[46641861000000000,1,2],[46641861000000000,1,3],[46641861000000000,1,4],[46641861000000000,1,5],[46641861000000000,1,6],[46641861000000000,1,7]]⟩
def wire : List Int := (([8,6,-27975317949401,26,0,0,0,3730032589156,-20797345828836,0,1,1,0,3951863198611,-20797345828836,1,0,-221830609455,2,1,1,387681360868,0,1,0,3342351228288,3,2,1,609511970323,0,2,2,-443661218910,1,6684702456576,5,2,1,7648163654561,-20797345828836,1,1,-7392600911900,7,3,1,4305812426273] ++ ([0,2,5,10027053684864,3,-11088901367850,9,2,1,3947199012511,-20797345828836,1,1,9328372200,11,3,1,604847784223,0,2,9,10027053684864,3,13992558300,13,3,1,7653579852096,-20797345828836,2,9,-11119142518755,5,-16248592605,15,4,1,4311228623808,0,3,13,13369404913152,11,-14825523358340,7,-21664790140,23,4] ++ [1,200764408811,0,1,7,16420192069848,31,5,1,206180606346,0,2,23,-27080987675,15,20525240087310,37,3,1,10927616108854,-20797345828836,1,5,-9838357362879,39,4,1,7585264880566,0,2,37,13369404913152,7,-13117809817172,45,4,1,10933032306389,-20797345828836,2,37,-21664790140,13,-13117809817172,47,5,1,7590681078101])) ++ ([0,3,45,16711756141440,39,-27080987675,15,-16397262271465,55,5,1,3480216863104,0,2,39,20525240087310,23,-16397262271465,63,6,1,3495713444274,0,3,55,-92979487020,47,24569805802962,31,-19737197027568,77,4,1,7500368474194,-20797345828836,1,13,612845511608,79,5,1,4158017245906,0,2,77,16711756141440,15,766056889510] ++ ([95,6,1,52969228444,0,2,79,24630288104772,31,919268267412,109,5,1,10779820928487,-20797345828836,2,77,-16397262271465,45,766056889510,111,6,1,7437469700199,0,3,109,20054107369728,79,-19676714725758,47,919268267412,127,7,1,3342502066372,0,3,111,28664773436789,95,-23026729865496,63,1072479645314,191,7,1,153211377902] ++ [0,1,63,23397514464604,255,8,1,0,0,2,191,1225691023216,127,26740016530976])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,191,255],26,255,-27975317949401,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3730032589156,-20797345828836,12835454656593,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,191,255]⟩] (HAppend.hAppend [⟨1,3951863198611,-20797345828836,16621467103791,[(0, -221830609455)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,191,255]⟩] [⟨2,387681360868,0,9493103428305,[(0, 3342351228288)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend [⟨3,609511970323,0,9936764647215,[(2, -443661218910),(1, 6684702456576)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,7648163654561,-20797345828836,31052719699929,[(1, -7392600911900)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4305812426273,0,21025666015065,[(5, 10027053684864),(3, -11088901367850)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3947199012511,-20797345828836,20359325346726,[(1, 9328372200)],[9,11,13,15,31,45,47,63,77,79,95,109,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,604847784223,0,10332271661862,[(9, 10027053684864),(3, 13992558300)],[11,15,31,47,63,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,7653579852096,-20797345828836,38527199933354,[(9, -11119142518755),(5, -16248592605)],[13,15,31,45,47,63,77,79,95,109,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4311228623808,0,25157795020202,[(13, 13369404913152),(11, -14825523358340),(7, -21664790140)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,200764408811,0,4605473945217,[(7, 16420192069848)],[23,31,55,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,206180606346,0,4632554932892,[(23, -27080987675),(15, 20525240087310)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,10927616108854,-20797345828836,58424871001262,[(5, -9838357362879)],[37,39,45,47,55,63,109,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,7585264880566,0,45055466088110,[(37, 13369404913152),(7, -13117809817172)],[39,47,55,63,111,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,10933032306389,-20797345828836,65904767432222,[(37, -21664790140),(13, -13117809817172)],[45,47,63,109,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,7590681078101,0,49193011290782,[(45, 16711756141440),(39, -27080987675),(15, -16397262271465)],[47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3480216863104,0,24530226000800,[(39, 20525240087310),(23, -16397262271465)],[55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3495713444274,0,24623205487820,[(55, -92979487020),(47, 24569805802962),(31, -19737197027568)],[63,127,191,255]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend [⟨18,7500368474194,-20797345828836,45055330911692,[(13, 612845511608)],[77,79,95,109,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,4158017245906,0,28343574770252,[(77, 16711756141440),(15, 766056889510)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,52969228444,0,3713286665480,[(79, 24630288104772),(31, 919268267412)],[95,127,255]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend [⟨21,10779820928487,-20797345828836,75458897337493,[(77, -16397262271465),(45, 766056889510)],[109,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,7437469700199,0,55404789967765,[(109, 20054107369728),(79, -19676714725758),(47, 919268267412)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,3342502066372,0,26740016530976,[(111, 28664773436789),(95, -23026729865496),(63, 1072479645314)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,153211377902,0,1225691023216,[(63, 23397514464604)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 1225691023216),(127, 26740016530976)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,191]⟩
def initial : Sparse.Cells := [(25, 117, 433470880454670),(24, 33, -32970301129803),(23, 84, -1820168010783639),(22, 30, -1264650360810684),(21, 5, -354768704791027),(20, 21, -162203075734836),(19, 10, -285902445725894),(18, 2, -115281961403228),(17, 33, -805088278461735),(16, 7, -177901526755400),(15, 15, -645258353040183),(14, 3, -208990389513399),(13, 4, -165741703935894),(12, 1, -66225452662471),(11, 11, -132715461998194),(10, 3, -45068996354351),(9, 8, -251767143379298),(8, 2, -116507652426444),(7, 3, -64721855427495),(6, 1, -48985166015492),(5, 3, -94329572563895),(4, 1, -56387095299592),(3, 2, -46589074042303),(2, 1, -24632966721113),(1, 1, -48994494387692),(0, 1, -48772663778237)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,160,[]⟩]
def batchB001 : List Choice := [⟨3,65,[]⟩]
def batchB002 : List Choice := [⟨5,66,[]⟩,⟨7,25,[]⟩]
def batchB004 : List Choice := [⟨9,46,[]⟩,⟨11,14,[]⟩,⟨13,11,[]⟩,⟨15,6,[]⟩,⟨23,14,[]⟩]
def batchB009 : List Choice := [⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB009)))⟩
end NOTTKernel.R05521

namespace NOTTKernel.R05521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05521

namespace NOTTKernel.R05521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05521

namespace NOTTKernel.R05521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05521

namespace NOTTKernel.R05521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 17, 2592499958144521560174471817451890630784578629246134334687995334442306492632914308472462582877205144161915447543005344398865199499793128971609959165325499656463031506136543204457159887735377329771318063515042240328588417472796422513213406589551895583168650572381271736807435043165328132172579776807388067679404518482703922756421998109142236323610402590423711926308544413171415954927757628788514175993238233573447418027570548047861388988155468611866619416830894098071973244167406601746626661762565311628605921423075423672836043566581356887448567772070728195363895688756378991939304447034159297186263848509465)] 9 29413016363721667440684308482)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(72057594037927936, 6, 273054155870353937752609155385718681383710610273659697056006424635696648086702301040743086648772169974139980547055728632012631118548775201063293111360178318823223879449073189781902462409988645456677911510869133929709593)] 2 194591),(Sparse.frame 126 [(36028797018963968, 16, 631764667446708433556174692831093918830720536559470184162148497211727924565974226638186350067919145218792851218087315842700101021907198412713749944262585229570104671544853158046890671979260338488102953885940729911167552893283987626882705323125350779589464764622829577093014758690486813344731256231341888642903674288295680012516053347355444647123466858786986082290167862694691603278977925567179917263426758653356613454142821548183028671214140996481497538264613283685327918131555636292154808226399557852994514384594867585079979239194221142812332146149443347881158428655472629862425)] 6 3424125765883557899),(Sparse.frame 127 [(18014398509481984, 17, 2592499958144521560174471817451890630784578629246134334687995334442306492632914308472462582877205144161915447543005344398865199499793128971609959165325499656463031506136543204457159887735377329771318063515042240328588417472796422513213406589551895583168650572381271736807435043165328132172579776807388067679404518482703922756421998109142236323610402590423711926308544413171415954927757628788514175993238233573447418027570548047861388988155468611866619416830894098071973244167406601746626661762565311628605921423075423672836043566581356887448567772070728195363895688756378991939304447034159297186263848509465)] 7 7012609568529526577159)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 160 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 64 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05521

namespace NOTTKernel.R05521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05521

namespace NOTTKernel.R05521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05521

namespace NOTTKernel.R05521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05521

namespace NOTTKernel.R05521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05521

namespace NOTTKernel.R05521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05521

namespace NOTTKernel.R05521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB009)))
end NOTTKernel.R05521

namespace NOTTKernel.R05521
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,13,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05521
