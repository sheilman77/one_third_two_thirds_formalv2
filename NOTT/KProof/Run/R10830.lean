import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,0,3,3,15,63],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006890610433,[],[[441860465116300000,0,1,2],[27906976744190000,8,1,2],[1395348837209000000000,5,2,5],[13963332101280000000,1,6],[9843729190000000,1,0],[9843729190000000,1,1],[9843729190000000,1,2],[9843729190000000,1,3],[9843729190000000,1,4],[9843729190000000,1,5]]⟩
def wire : List Int := ([7,3,-9930956937739,15,0,0,0,2797588284851,0,0,1,1,1,2796603911932,0,1,0,984372919,3,2,1,4921864594,0,1,1,5583364094676,4,1,1,2796603911933,0,1,0,4419589024081,5,2,1,2795619539014,0,2,4,1968745838,1,4420573396999,7,3,1,3937491676] ++ ([0,2,5,8375046142014,3,2953118754,11,3,1,3937491675,0,1,3,2953118757,15,4,1,2953118757,0,2,11,3937491672,7,3937491676,19,3,1,3937491675,0,1,3,2953118757,23,4,1,2953118757,0,2,19,3937491672,7,3937491676,27,4,1,2953118756,0,2] ++ [19,3937491676,11,3937491676,31,5,1,1968745838,0,3,27,4921864590,23,4921864595,15,4921864595,47,5,1,1397317583047,0,1,15,-6971822321450,63,6,1,1396333210128,0,2,47,5906237514,31,-8366186785740,127,7,1,0,0,1,63,9774332470896]))
def view : Image := ⟨[0,1,3,4,5,7,11,15,19,23,27,31,47,63,127],15,127,-9930956937739,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2797588284851,0,7004306627774,[],[0,1,3,4,5,7,11,15,19,23,27,31,47,63,127]⟩] (HAppend.hAppend [⟨1,2796603911932,0,7003322254855,[(0, 984372919)],[1,3,5,7,11,15,19,23,27,31,47,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨2,4921864594,0,1419958160179,[(1, 5583364094676)],[3,7,11,15,19,23,27,31,47,63,127]⟩] (HAppend.hAppend [⟨3,2796603911933,0,9794019929279,[(0, 4419589024081)],[4,5,7,15,23,31,47,63,127]⟩] [⟨4,2795619539014,0,9792051183441,[(4, 1968745838),(1, 4420573396999)],[5,7,15,23,31,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3937491676,0,1417005041427,[(5, 8375046142014),(3, 2953118754)],[7,15,23,31,47,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3937491675,0,1417005041422,[(3, 2953118757)],[11,15,27,31,47,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,2953118757,0,1413067549751,[(11, 3937491672),(7, 3937491676)],[15,31,47,63,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3937491675,0,1417005041422,[(3, 2953118757)],[19,23,27,31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,2953118757,0,1413067549751,[(19, 3937491672),(7, 3937491676)],[23,31,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,2953118756,0,1413067549746,[(19, 3937491676),(11, 3937491676)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1968745838,0,1408145685156,[(27, 4921864590),(23, 4921864595),(15, 4921864595)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1397317583047,0,9780238708410,[(15, -6971822321450)],[47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1396333210128,0,9774332470896,[(47, 5906237514),(31, -8366186785740)],[63,127]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,0,0,0,[(63, 9774332470896)],[127]⟩])))))).toArray,[1,3,4,5,7,11,15,19,23,27,31,47,63]⟩
def initial : Sparse.Cells := [(14, 14, 7864104962848),(13, 14, -128976549629696),(12, 4, -30827556073490),(11, 10, -14510750648862),(10, 2, -8679435719422),(9, 4, -2940266787690),(8, 1, -4343655351387),(7, 4, -2940266787690),(6, 1, -4343655351387),(5, 3, 1387638596997),(4, 2, -11018798335641),(3, 1, -5511367913658),(2, 1, -4346608470144),(1, 1, -9929972564820),(0, 1, -9930956937739)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,136,[]⟩]
def batchB001 : List Choice := [⟨3,122,[]⟩]
def batchB002 : List Choice := [⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,20,[]⟩,⟨15,0,[]⟩,⟨19,20,[]⟩,⟨23,0,[]⟩,⟨27,4,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10830

namespace NOTTKernel.R10830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10830

namespace NOTTKernel.R10830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10830

namespace NOTTKernel.R10830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10830

namespace NOTTKernel.R10830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 13, 103480499444104778771402902632530840705805009186928779863254906757773312710403535263652123689918269420533642118401459795479172705577292555078919389708489638494509499413994223222222839044423044806487074365510248079478071512548753839084796206191876300833314534708629166691568411694009913919873515281303999733886676286819801836417777826919364601602112755088479799651388074309187236958850504573426378719665173736444308720412279970075810474618894)] 5 475152278099969)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(1125899906842624, 6, 943493493329797597897411629550799158639143844883322802947789810201128514349861065408392635450273624244134992129961829341934467979297902227113926388425291806435355181070)] 1 31),(Sparse.frame 125 [(2251799813685248, 6, 8771763647250611312804891607261327076061513127340050358032162160261185973338276390380865527723555541864585900785162394683273896136456230420216920363713156690762964580745421372435368269739280739442702)] 3 130078743),(Sparse.frame 126 [(4503599627370496, 11, 2776990495503200851498743987881947532723835878258294725024859964931595832146027371695063803109361732832190491605785503097534276648586965230708717785329853303992005378797742837181449899655685054019721358215028609043343823679681436956386003012038029745919493077057584885696441511761097823552124130917981080510688221971330125583268002671303137500326980808503842487735941692653582)] 1 27),(Sparse.frame 127 [(2251799813685248, 13, 103480499444104778771402902632530840705805009186928779863254906757773312710403535263652123689918269420533642118401459795479172705577292555078919389708489638494509499413994223222222839044423044806487074365510248079478071512548753839084796206191876300833314534708629166691568411694009913919873515281303999733886676286819801836417777826919364601602112755088479799651388074309187236958850504573426378719665173736444308720412279970075810474618894)] 3 113285131)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 136 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 40 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10830

namespace NOTTKernel.R10830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10830

namespace NOTTKernel.R10830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 11, 584040950185306637754824802364889002896276361228805158143455807206796612313784047822262314060183477910365890560411048785843983206485105672389508615506274103363918621410993796693224732794010714687356254945269102468904034489255031940930172504711417758994111372122459908903668366120316856753921294308828233089266373592092760967204103312377170049312923938551465841397950898190)] 8 4686580628363360549746691)]
theorem rootB001 : Sparse.beginGate view 3 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 4, 3723481712723224196372266845155534205816242836584770718439010277324059721743045058681722051366273692918403945816905566797594638)] 2 63515),(Sparse.frame 126 [(2251799813685248, 7, 91091201658858702015090310887582313207949383175598019628892543294236828319967519883856452736756759202797362232259609006850612941857204489154343026810543490553426933070418654288241020449834046962708452497379971959335121316262969942030)] 1 31),(Sparse.frame 127 [(2251799813685248, 11, 584040950185306637754824802364889002896276361228805158143455807206796612313784047822262314060183477910365890560411048785843983206485105672389508615506274103363918621410993796693224732794010714687356254945269102468904034489255031940930172504711417758994111372122459908903668366120316856753921294308828233089266373592092760967204103312377170049312923938551465841397950898190)] 5 545589792118799)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 122 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 26 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10830

namespace NOTTKernel.R10830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10830

namespace NOTTKernel.R10830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10830

namespace NOTTKernel.R10830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10830

namespace NOTTKernel.R10830
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,0,3,3,15,63],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10830
