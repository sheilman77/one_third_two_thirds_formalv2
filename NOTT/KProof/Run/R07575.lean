import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,3,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000245106438,[],[[494274995572400000,0,0,1],[235533890368600000,0,3,4],[249697651925500000,0,4,5],[8318970660000000,1,4],[2041844264150000000,1,5],[408510730000000,1,0],[408510730000000,1,1],[408510730000000,1,2],[408510730000000,1,3]]⟩
def wire : List Int := ([6,1,-4777332311183,14,0,0,0,205179727773,0,0,1,1,1,205138876700,0,1,0,40851073,2,1,1,205138876700,0,1,0,4942790806797,3,2,1,205098025627,0,2,2,81702146,1,81702146,5,2,1,205098025627,0,1,1,81702146,7,3,1,205057174554] ++ ([0,2,5,122553219,3,122553219,15,4,1,205016323481,0,1,7,163404292,19,3,1,204266128561,0,1,3,2357834594884,23,4,1,204225277488,0,2,19,163404292,7,2358666491950,31,5,1,204184426415,0,2,23,204255365,15,4159485330,39,4,1,872748139,0,1] ++ [7,3313714224915,47,5,1,831897066,0,2,39,204255365,15,3517898651330,55,5,1,40851073,0,2,39,2359498389016,23,1020922132075,63,6,1,0,0,3,55,245106438,47,4991382396,31,1225106558490]))
def view : Image := ⟨[0,1,2,3,5,7,15,19,23,31,39,47,55,63],14,63,-4777332311183,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,205179727773,0,1229674554550,[],[0,1,2,3,5,7,15,19,23,31,39,47,55,63]⟩] (HAppend.hAppend [⟨1,205138876700,0,1229633703477,[(0, 40851073)],[1,3,5,7,15,19,23,31,39,47,55,63]⟩] [⟨2,205138876700,0,1229633703477,[(0, 4942790806797)],[2,3,7,15,19,23,31,39,47,55,63]⟩])) (HAppend.hAppend [⟨3,205098025627,0,1229552001331,[(2, 81702146),(1, 81702146)],[3,7,15,19,23,31,39,47,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,205098025627,0,1229552001331,[(1, 81702146)],[5,7,15,23,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,205057174554,0,1229429448112,[(5, 122553219),(3, 122553219)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,205016323481,0,1229266043820,[(7, 163404292)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,204266128561,0,1021330642805,[(3, 2357834594884)],[19,23,31,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,204225277488,0,1021167238513,[(19, 163404292),(7, 2358666491950)],[23,31,55,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨9,204184426415,0,1225106558490,[(23, 204255365),(15, 4159485330)],[31,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,872748139,0,5195637761,[(7, 3313714224915)],[39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,831897066,0,4991382396,[(39, 204255365),(15, 3517898651330)],[47,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,40851073,0,245106438,[(39, 2359498389016),(23, 1020922132075)],[55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,0,0,0,[(55, 245106438),(47, 4991382396),(31, 1225106558490)],[63]⟩])))))).toArray,[1,2,3,5,7,15,19,23,31,39,47,55]⟩
def initial : Sparse.Cells := [(13, 22, 10496523546295),(12, 8, 10527551099144),(11, 6, 1718918290684),(10, 3, 552631016234),(9, 8, -11582707457333),(8, 5, -2208185744513),(7, 2, 103999629564),(6, 3, -9388021445635),(5, 3, -9388511658511),(4, 1, -4777209757964),(3, 2, -4611669560204),(2, 1, 165458495614),(1, 1, -4777291460110),(0, 1, -4777332311183)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,3,34,38,60,61,63,65,69,71,72,73,74,75,76,77,78,91]
def hB000P00000_2 : List Nat := [103,104,106,108,111,113,114,115,116,117,118,119,120,129,130,131,133,135,136,138,142,144,145,146,147,148,149,150,151,155,163,164,166,168,173,174,186,187,189,191]
def hB000P00000_3 : List Nat := [194,196,197,198,199,206,207,211,212,214,215,218,220,221,225,229,230,232,234,237,239,240,241,243,244,246,247,249,250,254]
def batchB000 : List Choice := [⟨1,255,(HAppend.hAppend hB000P00000_1 (HAppend.hAppend hB000P00000_2 hB000P00000_3))⟩]
def batchB001 : List Choice := [⟨2,11,[]⟩,⟨3,12,[8]⟩]
def batchB003 : List Choice := [⟨5,72,[1,2,14,15,17,19,22,29,30,34,35,37,38,41,43,47,48,50,52,55,57,58,59,61,62,64,65,67,68,71]⟩,⟨7,12,[4,5,7,9]⟩]
def batchB005 : List Choice := [⟨15,12,[1,2,4,5,7,8,10,11]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB005))⟩
end NOTTKernel.R07575

namespace NOTTKernel.R07575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07575

namespace NOTTKernel.R07575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07575

namespace NOTTKernel.R07575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07575

namespace NOTTKernel.R07575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 12, 1289838843148656850865038498226511638927051113628895400567832538351114885672594149012744042383345817870306699728083866797051969195246209816180060178988192942414345525033185899707528134266761615323185717110788388539420873265689179371157884391351166011929443582874819055388190512600535505677108063167908423171538225154810269524148031986018043333358294447913627647992371013875122189)] 8 4686285336272555632236545)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(1125899906842624, 9, 5855697254452966352138948593381006731468423222714088050628527838562404300818430085908205478117739798299152239352373332812431972628755182055940151783994022354695553772562100791622373719372446655585519607056939203572327182535128871980177909267927073105783764265456941824033678491816208844426093461517)] 1 31),(Sparse.frame 125 [(1125899906842624, 9, 118824542269300248502904266596909146550955696689702459313675846830278458990413142093384494544162993737241159660124111006979779540198919699587972223501509212346252869241912559229828550954371277145407331737204024435233746211458058412988562908791248909163582181088429495861541992144322741939678176247821)] 5 686361640204295),(Sparse.frame 126 [(562949953421312, 12, 86692013840870893007537331665156865165603974435338889836124051253111561325201311807144209874325855548769717822586148274165290611072397539590612062826202513185266711314244420088014335434078069477326839906468630908899333017521283180452512707226115308230919560052424073548720633825867985711295098682489509830127371048186900018452714220595020776113958238556246548636225289417247195687575673757709)] 6 1405668639155189767),(Sparse.frame 127 [(140737488355328, 12, 1289838843148656850865038498226511638927051113628895400567832538351114885672594149012744042383345817870306699728083866797051969195246209816180060178988192942414345525033185899707528134266761615323185717110788388539420873265689179371157884391351166011929443582874819055388190512600535505677108063167908423171538225154810269524148031986018043333358294447913627647992371013875122189)] 7 2288225261851833804803)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 9, 79216750288777441129403037870314902399667797904285591499805694235837095478888713062169395268449407517393128882346532694689918964390253827599000251041019870587370941232507561446699349796039727810104093308392093142575386536557481500358085915933113452636983504738543558651307965295272117633329164140557)] 3 163641367),(Sparse.frame 126 [(562949953421312, 9, 634159457843114868399269131592896107727916035633256327021278040185490125944592780566974113676894467573362307459545186908337021893660513630334906229907509312927328527168656034037797863442043894362232023302023082876538005085084436390604109926371647718426617311528504206889897877849589635668697101)] 5 686361640204295),(Sparse.frame 127 [(140737488355328, 12, 1289838843148656850865038498226511638927051113628895400567832538351114885672594149012744042383345817870306699728083866797051969195246209816180060178988192942414345525033185899707528134266761615323185717110788388539420873265689179371157884391351166011929443582874819055388190512600535505677108063167908423171538225154810269524148031986018043333358294447913627647992371013875122189)] 5 545555415595015)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 192 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 hB000P00000_3 [] 255 :=
  FilterStep.segment view sB000P00000_2 192 hB000P00000_3 [] 63 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07575

namespace NOTTKernel.R07575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R07575

namespace NOTTKernel.R07575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07575

namespace NOTTKernel.R07575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07575

namespace NOTTKernel.R07575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07575

namespace NOTTKernel.R07575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB005))
end NOTTKernel.R07575

namespace NOTTKernel.R07575
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,3,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07575
