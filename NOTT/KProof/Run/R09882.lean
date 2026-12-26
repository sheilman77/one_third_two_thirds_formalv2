import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09882
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,13,63,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002798157195,[],[[787495141992600000,0,1,2],[175116852427600000,0,6,7],[3738800557980000000,32,8,100,997,9970,3],[3109063550000000,1,0],[3109063550000000,1,1],[3109063550000000,1,2],[3109063550000000,1,3],[3109063550000000,1,4],[3109063550000000,1,5],[3109063550000000,1,6],[3109063550000000,1,7],[3109063550000000,1,8]]⟩
def wire : List Int := (([9,7,-6957616671450,22,0,0,0,376678212993,0,0,1,1,0,376367306638,0,1,0,310906355,2,1,0,376367306638,0,1,0,310906355,3,2,1,376056400283,0,2,2,621812710,1,621812710,5,2,1,376056400283,0,1,1,7875573232636,7,3,1,375745493928] ++ [0,2,5,932719065,3,932719065,13,3,1,375745493928,0,1,5,932719065,15,4,1,375434587573,0,2,13,1243625420,7,1243625420,19,3,1,375745493928,0,1,3,932719065,23,4,1,375434587573,0,2,19,1243625420,7,1243625420,31,5,1,375123681218,0,2]) ++ ([23,1554531775,15,1554531775,47,5,1,375123681218,0,1,15,1554531775,63,6,1,374812774863,0,2,47,1865438130,31,1865438130,77,4,1,375434587573,0,1,13,1243625420,79,5,1,375123681218,0,2,77,1554531775,15,1554531775,95,6,1,374812774863,0,2,79,1865438130] ++ ([31,1865438130,111,6,1,374812774863,0,2,79,1865438130,47,1865438130,127,7,1,374501868508,0,3,111,2176344485,95,2176344485,63,2176344485,191,7,1,374501868508,0,1,63,1753344868761,255,8,1,374190962153,0,2,191,2487250840,127,2487250840,447,8,1,310906355,0,1] ++ [191,2993527697224,511,9,1,0,0,2,447,2798157195,255,3367718659377])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,191,255,447,511],22,511,-6957616671450,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,376678212993,0,3378911288157,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,191,255,447,511]⟩] [⟨1,376367306638,0,3378600381802,[(0, 310906355)],[1,3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,376367306638,0,3378600381802,[(0, 310906355)],[2,3,7,15,19,23,31,47,63,79,95,111,127,191,255,447,511]⟩] (HAppend.hAppend [⟨3,376056400283,0,3377978569092,[(2, 621812710),(1, 621812710)],[3,7,15,19,23,31,47,63,79,95,111,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,376056400283,0,3377978569092,[(1, 7875573232636)],[5,7,13,15,23,31,47,63,77,79,95,111,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,375745493928,0,3377045850027,[(5, 932719065),(3, 932719065)],[7,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,375745493928,0,3377045850027,[(5, 932719065)],[13,15,31,47,63,77,79,95,111,127,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,375434587573,0,3375802224607,[(13, 1243625420),(7, 1243625420)],[15,31,47,63,79,95,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,375745493928,0,3377045850027,[(3, 932719065)],[19,23,31,63,95,127,191,255,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,375434587573,0,3375802224607,[(19, 1243625420),(7, 1243625420)],[23,31,63,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,375123681218,0,3374247692832,[(23, 1554531775),(15, 1554531775)],[31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,375123681218,0,3374247692832,[(15, 1554531775)],[47,63,111,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,374812774863,0,3372382254702,[(47, 1865438130),(31, 1865438130)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨13,375434587573,0,3375802224607,[(13, 1243625420)],[77,79,95,111,127,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,375123681218,0,3374247692832,[(77, 1554531775),(15, 1554531775)],[79,95,111,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,374812774863,0,3372382254702,[(79, 1865438130),(31, 1865438130)],[95,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,374812774863,0,3372382254702,[(79, 1865438130),(47, 1865438130)],[111,127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,374501868508,0,3370205910217,[(111, 2176344485),(95, 2176344485),(63, 2176344485)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,374501868508,0,2996325854419,[(63, 1753344868761)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,374190962153,0,3367718659377,[(191, 2487250840),(127, 2487250840)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨20,310906355,0,2798157195,[(191, 2993527697224)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 2798157195),(255, 3367718659377)],[511]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,47,63,77,79,95,111,127,191,255,447]⟩
def initial : Sparse.Cells := [(21, 62, 23538944059712),(20, 13, 10719961163500),(19, 49, -152235607456796),(18, 13, -28195898900412),(17, 36, -124161583847544),(16, 9, -23185031642325),(15, 14, -50065518412374),(14, 5, -11139911120847),(13, 1, 920443812026),(12, 13, -50989382194305),(11, 4, -12061909464648),(10, 9, -38951723425347),(9, 5, -26897586619574),(8, 2, -13911502466640),(7, 4, -12068127591748),(6, 1, 919200186606),(5, 3, -12992302280034),(4, 1, 918267467541),(3, 2, -13913367904770),(2, 1, -6957305765095),(1, 1, -6957305765095),(0, 1, -6957616671450)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,111,[]⟩]
def batchB001 : List Choice := [⟨5,3,[]⟩,⟨7,8,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨19,32,[]⟩,⟨23,10,[]⟩,⟨31,3,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R09882

namespace NOTTKernel.R09882
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09882

namespace NOTTKernel.R09882
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09882

namespace NOTTKernel.R09882
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09882

namespace NOTTKernel.R09882
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 16, 213810822604591823926443077593461566088543168641688344422273549769385247495957045271673974735764002198248631344795845811476999436980991446832529135946900514700640285407880020874890878152205438392477678713598845349687068327712487116607161584886154251697842607602590748193836530849614594449224188081526664690878647310590625880814586888378070414622866754002822950595740046245810531976421513193360902374694336987694969787336644342237845499122283452182997378077697346635834048675162667296002278292226387484545312384747718842399346940915711802638357)] 12 337768057405055323560976194660288444419)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 9, 859365766644064803896239340357809646341737484733869276101126544250246228676621261535483237464897338413706493727900620059217590077150234470743856006602733452804826252454342499453451214319124676482479654102459446120878525477005456525013070942652573883910112782264150505188632746578116957118425506434050739896341)] 4 1091320281119),(Sparse.frame 127 [(2251799813685248, 16, 213810822604591823926443077593461566088543168641688344422273549769385247495957045271673974735764002198248631344795845811476999436980991446832529135946900514700640285407880020874890878152205438392477678713598845349687068327712487116607161584886154251697842607602590748193836530849614594449224188081526664690878647310590625880814586888378070414622866754002822950595740046245810531976421513193360902374694336987694969787336644342237845499122283452182997378077697346635834048675162667296002278292226387484545312384747718842399346940915711802638357)] 7 9374946857850100611103)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 111 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 15 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09882

namespace NOTTKernel.R09882
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09882

namespace NOTTKernel.R09882
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09882

namespace NOTTKernel.R09882
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R09882

namespace NOTTKernel.R09882
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,13,63,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09882
