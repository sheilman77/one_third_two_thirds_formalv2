import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007275578974,[],[[441582336706500000,0,4,5],[529898804047800000,0,5,6],[2862279608810000000,1,6],[10393684250000000,1,0],[10393684250000000,1,1],[10393684250000000,1,2],[10393684250000000,1,3],[10393684250000000,1,4],[10393684250000000,1,5]]⟩
def wire : List Int := (([7,7,-5665006312943,17,0,0,0,292464171431,0,0,1,1,0,291424803006,0,1,0,1039368425,2,1,0,291424803006,0,1,0,1039368425,3,2,1,290385434581,0,2,2,2078736850,1,2078736850,5,2,1,290385434581,0,1,1,2078736850,7,3,1,289346066156] ++ [0,2,5,3118105275,3,3118105275,15,4,1,288306697731,0,1,7,4157473700,31,5,1,287267329306,0,1,15,5196842125,39,4,1,288306697731,0,1,7,4419980840765,47,5,1,287267329306,0,2,39,5196842125,15,4421020209190,63,6,1,286227960881,0,2,47,6236210550]) ++ ([31,6236210550,71,4,1,3118105275,0,1,7,6443899884002,79,5,1,2078736850,0,2,71,5196842125,15,6730127844883,95,6,1,1039368425,0,2,79,6236210550,31,7016355805764,103,5,1,2078736850,0,2,71,4421020209190,39,1431139804405,111,6,1,1039368425,0,3,103,6236210550] ++ [79,4422059577615,47,1717367765286,127,7,1,0,0,3,111,7275578975,95,7275578975,63,2003595726167]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,71,79,95,103,111,127],17,127,-5665006312943,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,292464171431,0,2025422463092,[],[0,1,2,3,5,7,15,31,39,47,63,71,79,95,103,111,127]⟩] (HAppend.hAppend [⟨1,291424803006,0,2024383094667,[(0, 1039368425)],[1,3,5,7,15,31,39,47,63,71,79,95,103,111,127]⟩] [⟨2,291424803006,0,2024383094667,[(0, 1039368425)],[2,3,7,15,31,39,47,63,71,79,95,103,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,290385434581,0,2022304357817,[(2, 2078736850),(1, 2078736850)],[3,7,15,31,39,47,63,71,79,95,103,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,290385434581,0,2022304357817,[(1, 2078736850)],[5,7,15,31,39,47,63,71,79,95,103,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,289346066156,0,2019186252542,[(5, 3118105275),(3, 3118105275)],[7,15,31,39,47,63,71,79,95,103,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,288306697731,0,2015028778842,[(7, 4157473700)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,287267329306,0,2009831936717,[(15, 5196842125)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,288306697731,0,1444651593930,[(7, 4419980840765)],[39,47,63,103,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,287267329306,0,1724643344261,[(39, 5196842125),(15, 4421020209190)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,286227960881,0,2003595726167,[(47, 6236210550),(31, 6236210550)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3118105275,0,18708631650,[(7, 6443899884002)],[71,79,95,103,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2078736850,0,13511789525,[(71, 5196842125),(15, 6730127844883)],[79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1039368425,0,7275578975,[(79, 6236210550),(31, 7016355805764)],[95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2078736850,0,13511789525,[(71, 4421020209190),(39, 1431139804405)],[103,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1039368425,0,7275578975,[(103, 6236210550),(79, 4422059577615),(47, 1717367765286)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,0,0,0,[(111, 7275578975),(95, 7275578975),(63, 2003595726167)],[127]⟩])))))).toArray,[3,5,7,15,31,39,47,63,71,79,95,103,111]⟩
def initial : Sparse.Cells := [(16, 36, 54936342950904),(15, 18, 51265453924188),(14, 6, 16195501600728),(13, 9, 9735762840660),(12, 6, 5597525519772),(11, 3, 2355389344827),(10, 9, -24293675981772),(9, 6, -7401554517018),(8, 3, -3716367784884),(7, 3, -16948247359704),(6, 3, -16963837886079),(5, 3, -16976310307179),(4, 1, -5661888207668),(3, 2, -11323776415336),(2, 1, -5663966944518),(1, 1, -5663966944518),(0, 1, -5665006312943)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,29,30,48,49,50,52,54,56,61,76,77,81,83,88,92,93]
def hB000P00000_2 : List Nat := [97,99,103,104,105,109,110,112,113,115,116,120]
def batchB000 : List Choice := [⟨3,121,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def hB001P00000_1 : List Nat := [1,32,33,37,39,44,59,60,64,66,71,75,76,80,82,86,87,88,92,93,95,96]
def hB001P00000_2 : List Nat := [98,99,103]
def batchB001 : List Choice := [⟨5,104,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨7,59,[1,14,15,19,21,26,30,31,35,37,41,42,43,47,48,50,51,53,54,58]⟩,⟨15,28,[8,9,10,14,15,16,18,19,20,22,23,26,27]⟩]
def batchB004 : List Choice := [⟨31,26,[1,2,3,7,8,9,10,12,13,14,15,17,18,19,20,22,23,24,25]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,2,[1]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R10524

namespace NOTTKernel.R10524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10524

namespace NOTTKernel.R10524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10524

namespace NOTTKernel.R10524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10524

namespace NOTTKernel.R10524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 13, 4644508430530778013808215644570202439635204996374871815182824045220686943174001791675086039183945399016850943767960189521446367116844797395126844734945882766482243707662184236082165450459618229078178545838860693838993052704764635806769898694866731834652033758510435566862451100126986347172786730988629653081668645035482179430532195663325952506193172948887486941863256478034357032654087096191922936846848960845429340648423295227314192)] 7 4650273546396304947203)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(4503599627370496, 4, 112997055883705306849258923145889568831954386417746424564621831781751278430480676449756875828502473788076975517368088139631157014217818128)] 1 63),(Sparse.frame 125 [(2251799813685248, 4, 939165997073434254316363065930051850777308756137163825300218437868491086485440290637227445584858900005406841713697876550619639241957392)] 1 63),(Sparse.frame 126 [(2251799813685248, 8, 4878891137112238524584800432017716792666086656875515960261876641717004395861998100784070791962300688979383007826967764906556111369247058619524853235554405943666693312428013457556344832696004865920140560678427828206955648533446472044482540849394014632167754832866170707984)] 2 129071),(Sparse.frame 127 [(1125899906842624, 13, 4644508430530778013808215644570202439635204996374871815182824045220686943174001791675086039183945399016850943767960189521446367116844797395126844734945882766482243707662184236082165450459618229078178545838860693838993052704764635806769898694866731834652033758510435566862451100126986347172786730988629653081668645035482179430532195663325952506193172948887486941863256478034357032654087096191922936846848960845429340648423295227314192)] 4 541363091487)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 121 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 25 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10524

namespace NOTTKernel.R10524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10524

namespace NOTTKernel.R10524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 13, 2322254215265280924756831423378514692696634003353829220886965013251705522591061296997679798140504334433923134495151893791161341998382562962408911071508246892365276805931530841761668032226116010531179765386699958400342435249146914453380844426735257413099265483416238867627802944529840831794951088992111658272605979315190409814271526090798366713009848438108135738417749053829817794741404980150378415173262601960498091822691641918750736)] 7 4650273546396304947205)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 123 [(1125899906842624, 2, 1598984624694415611076186033463906930297645080408552798881327407120)] 1 63),(Sparse.frame 126 [(1125899906842624, 4, 4094184525994785212419828851752797826954458960371362478130087893146447947419085057610020125734898694457602435098856222498404267335696)] 1 63),(Sparse.frame 127 [(1125899906842624, 13, 2322254215265280924756831423378514692696634003353829220886965013251705522591061296997679798140504334433923134495151893791161341998382562962408911071508246892365276805931530841761668032226116010531179765386699958400342435249146914453380844426735257413099265483416238867627802944529840831794951088992111658272605979315190409814271526090798366713009848438108135738417749053829817794741404980150378415173262601960498091822691641918750736)] 3 264337447)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  Sparse.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 104 :=
  Sparse.segment view sB001P00000_1 96 hB001P00000_2 [] 8 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10524

namespace NOTTKernel.R10524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10524

namespace NOTTKernel.R10524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10524

namespace NOTTKernel.R10524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10524

namespace NOTTKernel.R10524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R10524

namespace NOTTKernel.R10524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10524
