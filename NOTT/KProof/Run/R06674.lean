import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,2,7,5,11],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003695878570,[],[[639398961494300000,0,0,1],[30736858099400000,0,3,4],[143369092431600000,0,4,5],[157514325905800000,0,5,6],[14490381034400000000,25,6,20,157],[5279826530000000,1,0],[5279826530000000,1,1],[5279826530000000,1,2],[5279826530000000,1,3],[5279826530000000,1,4],[5279826530000000,1,5],[5279826530000000,1,6]]⟩
def wire : List Int := (([7,1,-5535090938522,21,0,0,0,293503499259,0,0,1,1,1,292975516606,0,1,0,527982653,2,1,1,292975516606,0,1,0,6394517597596,3,2,1,292447533953,0,2,2,1055965306,1,1055965306,5,2,1,292447533953,0,1,1,1055965306,7,3,1,291919551300] ++ [0,2,5,1583947959,3,1583947959,10,2,1,292447533953,0,1,2,1055965306,11,3,1,291919551300,0,2,10,1583947959,3,1583947959,15,4,1,291391568647,0,2,11,2111930612,7,2111930612,23,4,1,291391568647,0,1,7,309480511606,31,5,1,290863585994,0,2]) ++ ([23,2639913265,15,2639913265,37,3,1,291919551300,0,1,5,1435274872275,39,4,1,291391568647,0,2,37,2111930612,7,1435802854928,47,5,1,290863585994,0,2,39,2639913265,15,1436330837581,55,5,1,290863585994,0,2,39,310008494259,23,2639913265,63,6,1,290335603341,0,3] ++ ([55,3167895918,47,3167895918,31,3167895918,75,4,1,1583947959,0,1,11,2736485672422,79,5,1,1055965306,0,2,75,2639913265,15,3026821275763,95,6,1,527982653,0,2,79,3167895918,31,3317156879104,111,6,1,527982653,0,2,79,1436858820234,47,1742013620046,127,7,1,0] ++ [0,3,111,3695878571,95,3695878571,63,2032349223387])))
def view : Image := ⟨[0,1,2,3,5,7,10,11,15,23,31,37,39,47,55,63,75,79,95,111,127],21,127,-5535090938522,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,293503499259,0,2043436859100,[],[0,1,2,3,5,7,10,11,15,23,31,37,39,47,55,63,75,79,95,111,127]⟩] [⟨1,292975516606,0,2042908876447,[(0, 527982653)],[1,3,5,7,11,15,23,31,37,39,47,55,63,75,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,292975516606,0,2042908876447,[(0, 6394517597596)],[2,3,7,10,11,15,23,31,39,47,55,63,75,79,95,111,127]⟩] [⟨3,292447533953,0,2041852911141,[(2, 1055965306),(1, 1055965306)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,292447533953,0,2041852911141,[(1, 1055965306)],[5,7,15,23,31,37,39,47,55,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,291919551300,0,2040268963182,[(5, 1583947959),(3, 1583947959)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] (List.replicate 2 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,292447533953,0,2041852911141,[(2, 1055965306)],[10,11,15,31,47,63,75,79,95,111,127]⟩] [⟨7,291919551300,0,2040268963182,[(10, 1583947959),(3, 1583947959)],[11,15,31,47,63,75,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,291391568647,0,2038157032570,[(11, 2111930612),(7, 2111930612)],[15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,291391568647,0,2038157032570,[(7, 309480511606)],[23,31,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,290863585994,0,2035517119305,[(23, 2639913265),(15, 2639913265)],[31,63,95,127]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,291919551300,0,1750461342494,[(5, 1435274872275)],[37,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨12,291391568647,0,1748349411882,[(37, 2111930612),(7, 1435802854928)],[39,47,55,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,290863585994,0,1745709498617,[(39, 2639913265),(15, 1436330837581)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,290863585994,0,2035517119305,[(39, 310008494259),(23, 2639913265)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,290335603341,0,2032349223387,[(55, 3167895918),(47, 3167895918),(31, 3167895918)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,1583947959,0,9503687754,[(11, 2736485672422)],[75,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,1055965306,0,6863774489,[(75, 2639913265),(15, 3026821275763)],[79,95,111,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,527982653,0,3695878571,[(79, 3167895918),(31, 3317156879104)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,527982653,0,3695878571,[(79, 1436858820234),(47, 1742013620046)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(111, 3695878571),(95, 3695878571),(63, 2032349223387)],[127]⟩]))))))).toArray,[1,2,3,5,7,10,11,15,23,31,37,39,47,55,63,75,79,95,111]⟩
def initial : Sparse.Cells := [(20, 63, 35215697402766),(19, 19, 23566637984818),(18, 18, 15210063075999),(17, 9, 8573616686590),(16, 3, 4401667119340),(15, 26, -56538830973240),(14, 7, -18015875396981),(13, 10, -15358844284338),(12, 4, -9990491135761),(11, 1, -4098232118288),(10, 9, -23246476585789),(9, 3, -9273337978051),(8, 6, -13996897827123),(7, 3, -3807789897926),(6, 1, 860482624380),(5, 3, -10201779512869),(4, 1, -5533506990563),(3, 2, -4673024366183),(2, 1, 859426659074),(1, 1, -5534562955869),(0, 1, -5535090938522)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1]
def batchB000 : List Choice := [⟨1,117,(HAppend.hAppend hB000P00000_1 [])⟩]
def batchB001 : List Choice := [⟨2,4,[]⟩,⟨3,6,[]⟩,⟨5,33,[]⟩,⟨7,10,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨37,5,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R06674

namespace NOTTKernel.R06674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06674

namespace NOTTKernel.R06674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06674

namespace NOTTKernel.R06674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06674

namespace NOTTKernel.R06674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 267254104668046709472816477073662904257423253691115907794834971125242981378086778437356426220103397745240537895630020406107701508276020594046210987003862230602422263302877561869747035347158078648433497188435243402708792240144341984661294182567611588558388243883008288551666174236821846577592726798614788807465468352060467330422272833150723410908863364999368082616196930441175599628924833909836781162981654113702268373956589055993212393014861287981742436901617356623197387620582514119251262643740585575632072518369191678208040591279088375362055771803942825885547855168600256268708982412515243479093268)] 13 343150901970061042037424713484912404994049)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 12, 388899698717088721162207756353306879702907341769165773712558451907613634326395949811647976887340848731567438377027529284736848359569182177037459280891135422617721248377635665743885301986028430806968130600569587971486308360395042740926987032660260432283214532978586136228389536945054815709314084374456185779537439223486006577865372234280846455300486889323504105148827528363509974070901174037217095700)] 6 1982270197683222535),(Sparse.frame 127 [(1125899906842624, 18, 267254104668046709472816477073662904257423253691115907794834971125242981378086778437356426220103397745240537895630020406107701508276020594046210987003862230602422263302877561869747035347158078648433497188435243402708792240144341984661294182567611588558388243883008288551666174236821846577592726798614788807465468352060467330422272833150723410908863364999368082616196930441175599628924833909836781162981654113702268373956589055993212393014861287981742436901617356623197387620582514119251262643740585575632072518369191678208040591279088375362055771803942825885547855168600256268708982412515243479093268)] 9 19505870453148250023640725515)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 117 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 21 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06674

namespace NOTTKernel.R06674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06674

namespace NOTTKernel.R06674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06674

namespace NOTTKernel.R06674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R06674

namespace NOTTKernel.R06674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,2,7,5,11],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06674
