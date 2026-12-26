import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,21,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005676382611,[],[[444821063397300000,0,3,4],[182062653554200000,0,5,6],[264709289230900000,0,6,7],[56271473562200000,4,1,2],[5219859117330000000,1,8],[6307091790000000,1,0],[6307091790000000,1,1],[6307091790000000,1,2],[6307091790000000,1,3],[6307091790000000,1,4],[6307091790000000,1,5],[6307091790000000,1,6],[6307091790000000,1,7]]⟩
def wire : List Int := (([9,7,-8193747802819,33,0,0,0,567997217917,0,0,1,1,0,608332141492,0,1,0,-40334923575,2,1,0,-36313859637,0,1,0,604311077554,3,2,1,4021063938,0,2,2,-80669847150,1,1208622155108,5,2,1,1129450535182,0,1,1,-1042236787380,7,3,1,525139457628] ++ ([0,2,5,1812933232662,3,-1563355181070,11,3,1,3390354759,0,1,3,1892127537,15,4,1,524508748449,0,2,11,-2084473574760,7,2522836716,21,3,1,1128819826003,0,1,5,4450102761510,23,4,1,524508748449,0,2,21,2417244310216,7,4450733470689,31,5,1,523878039270,0,2] ++ [23,3153545895,15,3153545895,37,3,1,1128819826003,0,1,5,1892127537,39,4,1,524508748449,0,2,37,2417244310216,7,2522836716,47,5,1,523878039270,0,2,39,3153545895,15,3153545895,53,4,1,1128189116824,0,2,37,4450733470689,21,2522836716,55,5,1,523878039270,0,3])) ++ (([53,3021555387770,39,4451364179868,23,3153545895,63,6,1,523247330091,0,3,55,3784255074,47,3784255074,31,3784255074,79,5,1,523878039270,0,1,15,1823780081437,95,6,1,523247330091,0,2,79,3784255074,31,1824410790616,111,6,1,523247330091,0,2,79,3784255074,47,3784255074,127,7] ++ [1,522616620912,0,3,111,4414964253,95,4414964253,63,4414964253,149,4,1,1128189116824,0,1,21,2649615729025,151,5,1,523878039270,0,2,149,3021555387770,23,2650246438204,159,6,1,523247330091,0,2,151,3784255074,31,2650877147383,181,5,1,1127558407645,0,2,149,3153545895,53,2650246438204]) ++ ([183,6,1,523247330091,0,3,181,3625866465324,151,3784255074,55,2650877147383,191,7,1,522616620912,0,3,183,4414964253,159,4414964253,63,2651507856562,223,7,1,522616620912,0,2,159,1825041499795,95,4414964253,255,8,1,521985911733,0,3,223,5045673432,191,5045673432,127,5045673432,415,7] ++ [1,1261418358,0,1,159,3653901382131,447,8,1,630709179,0,2,415,5045673432,191,4175887293864,479,8,1,630709179,0,2,415,1825672208974,223,4175887293864,511,9,1,0,0,3,479,5676382611,447,5676382611,255,4697873205597])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,149,151,159,181,183,191,223,255,415,447,479,511],33,511,-8193747802819,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,567997217917,0,3155331427432,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,149,151,159,181,183,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,608332141492,0,3840312352136,[(0, -40334923575)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,149,151,159,181,183,191,223,255,415,447,479,511]⟩] [⟨2,-36313859637,0,2551020349878,[(0, 604311077554)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4021063938,0,2631690197028,[(2, -80669847150),(1, 1208622155108)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1129450535182,0,6529727713629,[(1, -1042236787380)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,149,151,159,181,183,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,525139457628,0,4716794480967,[(5, 1812933232662),(3, -1563355181070)],[7,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,3390354759,0,2629798069491,[(3, 1892127537)],[11,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,524508748449,0,4714271644251,[(11, -2084473574760),(7, 2522836716)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,1128819826003,0,7131515954467,[(5, 4450102761510)],[21,23,31,53,55,63,95,127,149,151,159,181,183,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,524508748449,0,4714271644251,[(21, 2417244310216),(7, 4450733470689)],[23,31,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,523878039270,0,4711118098356,[(23, 3153545895),(15, 3153545895)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,1128819826003,0,7131515954467,[(5, 1892127537)],[37,39,47,53,55,63,111,127,181,183,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨12,524508748449,0,4714271644251,[(37, 2417244310216),(7, 2522836716)],[39,47,55,63,111,127,183,191,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,523878039270,0,4711118098356,[(39, 3153545895),(15, 3153545895)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,1128189116824,0,7732673486126,[(37, 4450733470689),(21, 2522836716)],[53,55,63,127,181,183,191,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,523878039270,0,4711118098356,[(53, 3021555387770),(39, 4451364179868),(23, 3153545895)],[55,63,127,183,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,523247330091,0,4707333843282,[(55, 3784255074),(47, 3784255074),(31, 3784255074)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,523878039270,0,4189762895802,[(15, 1823780081437)],[79,95,111,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,523247330091,0,4185978640728,[(79, 3784255074),(31, 1824410790616)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,523247330091,0,4707333843282,[(79, 3784255074),(47, 3784255074)],[111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,522616620912,0,4702918879029,[(111, 4414964253),(95, 4414964253),(63, 4414964253)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨21,1128189116824,0,6689963081018,[(21, 2649615729025)],[149,151,159,181,183,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,523878039270,0,3668407693248,[(149, 3021555387770),(23, 2650246438204)],[151,159,183,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,523247330091,0,3664623438174,[(151, 3784255074),(31, 2650877147383)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨24,1127558407645,0,7811845106052,[(149, 3153545895),(53, 2650246438204)],[181,183,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,523247330091,0,4185978640728,[(181, 3625866465324),(151, 3784255074),(55, 2650877147383)],[183,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,522616620912,0,4181563676475,[(183, 4414964253),(159, 4414964253),(63, 2651507856562)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,522616620912,0,4181563676475,[(159, 1825041499795),(95, 4414964253)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,521985911733,0,4697873205597,[(223, 5045673432),(191, 5045673432),(127, 5045673432)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨29,1261418358,0,10722056043,[(159, 3653901382131)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,630709179,0,5676382611,[(415, 5045673432),(191, 4175887293864)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,630709179,0,5676382611,[(415, 1825672208974),(223, 4175887293864)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(479, 5676382611),(447, 5676382611),(255, 4697873205597)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,149,151,159,181,183,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(32, 260, 297263967270840),(31, 42, 67271960631448),(30, 74, 130084848153895),(29, 14, 13682060033233),(28, 144, -577245043503347),(27, 28, -88894354555613),(26, 60, -134221088939226),(25, 18, -4275466308711),(24, 3, -6520342432032),(23, 14, -37472559316601),(22, 5, -2896495699587),(21, 1, -2176601023239),(20, 56, -354856176982716),(19, 14, -111212667091454),(18, 14, -77034185735684),(17, 5, -35019924907767),(16, 28, -166856562153746),(15, 10, -32263920322264),(14, 2, -9647387831096),(13, 9, -76245721754723),(12, 4, -32135278352826),(11, 1, -9274427386237),(10, 9, -58452879218831),(9, 4, -14342435816934),(8, 1, -4826216752264),(7, 5, -44138825314952),(6, 2, -14691782888627),(5, 3, -25285663786953),(4, 1, -9276319513774),(3, 2, -14695567143701),(2, 1, -7589436725265),(1, 1, -8234082726394),(0, 1, -8193747802819)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,164,[]⟩]
def batchB001 : List Choice := [⟨5,49,[]⟩,⟨7,42,[]⟩]
def batchB003 : List Choice := [⟨11,90,[1,2]⟩]
def batchB004 : List Choice := [⟨15,24,[]⟩,⟨21,8,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨37,22,[]⟩,⟨39,16,[]⟩,⟨47,8,[]⟩]
def batchB011 : List Choice := [⟨53,4,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨79,8,[]⟩,⟨95,2,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB011)))⟩
end NOTTKernel.R08251

namespace NOTTKernel.R08251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08251

namespace NOTTKernel.R08251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08251

namespace NOTTKernel.R08251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08251

namespace NOTTKernel.R08251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 24, 639170421573586736840435054269330484105482046797038921442508995286944221997887904114503162352917321501453036147714525311547247523100969576558732462429205632590208234450696660599236427619133357705346681889036776058747833030353198316287965444108901698365927541537910027279590041904074928197856316232924356229289239914535149713769444100391889396606877182755407117516916693586914821067933790929323905903974366775548041948018639181500026316358495036924317475463251993579229443487354724687747772733391231090621581119471935626176126746401042829744441405517448902367357642191183422478533119516494199424745478537027764112629720346378051126745689653054768443788399302952606141499842301517759654096629254345077119807270129184386678518370244555331136556528756356479956892735491683053254107686782391776500258994511638597630726250984245196798899629185138720)] 14 1416701914246253166311395808402523359608322051)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 24, 639170421573586736840435054269330484105482046797038921442508995286944221997887904114503162352917321501453036147714525311547247523100969576558732462429205632590208234450696660599236427619133357705346681889036776058747833030353198316287965444108901698365927541537910027279590041904074928197856316232924356229289239914535149713769444100391889396606877182755407117516916693586914821067933790929323905903974366775548041948018639181500026316358495036924317475463251993579229443487354724687747772733391231090621581119471935626176126746401042829744441405517448902367357642191183422478533119516494199424745478537027764112629720346378051126745689653054768443788399302952606141499842301517759654096629254345077119807270129184386678518370244555331136556528756356479956892735491683053254107686782391776500258994511638597630726250984245196798899629185138720)] 12 337768057405055324151848747349387016203)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 164 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 68 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08251

namespace NOTTKernel.R08251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R08251

namespace NOTTKernel.R08251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08251

namespace NOTTKernel.R08251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08251

namespace NOTTKernel.R08251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08251

namespace NOTTKernel.R08251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08251

namespace NOTTKernel.R08251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB004 passB011)))
end NOTTKernel.R08251

namespace NOTTKernel.R08251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,21,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08251
