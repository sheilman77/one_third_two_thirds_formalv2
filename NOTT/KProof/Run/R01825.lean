import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,15],5)
def packet : Insertion.Rows.Replay.Packet := ⟨35112000000000,351166566689374128,[1,1,1,2,1,3,1,3,2,8,3,11,3,14,8,19,33],[[9874346518258068000000,0,3,4],[4781517935476867200000,0,5,6],[2662173720803520000000,1,5],[51317448063290640000000,1,6],[16103474279661753600000,22],[3814195525601630400000,23],[66523841963040000000,1,0],[66523841963040000000,1,1],[66523841963040000000,1,2],[66523841963040000000,1,3],[66523841963040000000,1,4],[1,33,7,0,161034742796617536000000000],[1,34,7,1,53678247598872512000000000],[1,33,11,0,114425865768048912000000000],[1,34,11,1,38141955256016304000000000],[1,33,13,1,635672049413917824000000000],[1,34,13,0,317836024706958912000000000],[1,33,15,1,360211440849251376000000000],[1,34,15,0,45026430106156422000000000],[1,33,23,0,161034742796617536000000000],[1,34,23,1,53678247598872512000000000],[1,33,31,1,199176698052633840000000000],[1,34,31,0,18106972550239440000000000],[1,33,55,0,161034742796617536000000000],[1,34,55,1,53678247598872512000000000],[1,33,63,1,38141955256016304000000000],[1,34,63,0,2724425375429736000000000],[1,33,79,1,360211440849251376000000000],[1,34,79,0,45026430106156422000000000],[1,33,95,1,559388138901885216000000000],[1,34,95,0,29441480994836064000000000],[1,33,127,1,597530094157901520000000000],[1,34,127,0,18106972550239440000000000]]⟩
def wire : List Int := (([7,5,-2680892082936,17,0,0,0,154682846303,0,0,1,1,0,154493384461,0,1,0,189461842,2,1,0,154493384461,0,1,0,189461842,3,2,0,154303922619,0,2,2,378923684,1,378923684,5,2,1,154303922619,0,1,1,378923684,7,3,1,154114460777] ++ [-1528772146243,2,5,568385526,3,568385526,9,2,1,154303922619,0,1,1,378923684,11,3,1,154114460777,-1086294009342,2,9,568385526,3,568385526,13,3,1,154114460777,9052062676776,2,9,568385526,5,568385526,15,4,1,153924998935,1282365860849,3,13,757847368,11,757847368,7,757847368,23,4]) ++ ([1,153924998935,-1528772146243,1,7,2813000533133,31,5,1,153735537093,515691858915,2,23,947309210,15,947309210,55,5,1,146343050539,-1528772146243,1,23,37909741980,63,6,1,146153588697,77592429238,2,55,1136771052,31,45491690376,79,5,1,7771410238,1282365860849,1,15,2092558196241,95,6,1,7581948396,838501964993,2] ++ [79,1136771052,31,2238711784938,127,7,1,0,515691858915,2,95,53073638772,63,1023075120879]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127],17,127,-2680892082936,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,154682846303,0,1071408738885,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127]⟩] (HAppend.hAppend [⟨1,154493384461,0,1071219277043,[(0, 189461842)],[1,3,5,7,9,11,13,15,23,31,55,63,79,95,127]⟩] [⟨2,154493384461,0,1071219277043,[(0, 189461842)],[2,3,7,11,15,23,31,55,63,79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,154303922619,0,1070840353359,[(2, 378923684),(1, 378923684)],[3,7,11,15,23,31,55,63,79,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,154303922619,0,1070840353359,[(1, 378923684)],[5,7,13,15,23,31,55,63,79,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,154114460777,-1528772146243,1070271967833,[(5, 568385526),(3, 568385526)],[7,15,23,31,55,63,79,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,154303922619,0,1070840353359,[(1, 378923684)],[9,11,13,15,31,63,79,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,154114460777,-1086294009342,1070271967833,[(9, 568385526),(3, 568385526)],[11,15,31,63,79,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,154114460777,9052062676776,1070271967833,[(9, 568385526),(5, 568385526)],[13,15,31,63,79,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,153924998935,1282365860849,1069514120465,[(13, 757847368),(11, 757847368),(7, 757847368)],[15,31,63,79,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,153924998935,-1528772146243,1062121633911,[(7, 2813000533133)],[23,31,55,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,153735537093,515691858915,1068566811255,[(23, 947309210),(15, 947309210)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,146343050539,-1528772146243,1024211891931,[(23, 37909741980)],[55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,146153588697,77592429238,1023075120879,[(55, 1136771052),(31, 45491690376)],[63,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,7771410238,1282365860849,54210409824,[(15, 2092558196241)],[79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,7581948396,838501964993,53073638772,[(79, 1136771052),(31, 2238711784938)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,515691858915,0,[(95, 53073638772),(63, 1023075120879)],[127]⟩])))))).toArray,[5,7,9,11,13,15,23,31,55,63,79,95]⟩
def initial : Sparse.Cells := [(16, 33, 11266328324540),(15, 19, 14853123340330),(14, 8, 5567412740592),(13, 14, -18918245844760),(12, 3, -4072851549042),(11, 11, -15349213203006),(10, 3, -4186580774982),(9, 8, -11173052829336),(8, 2, 12744614729784),(7, 3, -11298147963678),(6, 1, -2680323697410),(5, 3, -12625582374381),(4, 1, -2680323697410),(3, 2, -5360647394820),(2, 1, -2680702621094),(1, 1, -2680702621094),(0, 1, -2680892082936)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,17,[5,6]⟩]
def hB001P00000_1 : List Nat := [1,2,3,4,5,6,16,17,18,19,20,27,28,29,30,31,33,37,38,39,47,48,49,50,52,58,65,67,69,75,80,83,85,91]
def hB001P00000_2 : List Nat := [97,100,101,103,109,110,120,121,124,126,127]
def batchB001 : List Choice := [⟨7,128,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨9,19,[5]⟩]
def hB003P00000_1 : List Nat := [1,2,3,4,5,6,17,18,25,26,28,34,35,40,41,43,44,47,48,53,54,59,60,61,63,64,70,71,76,77,79,81,82,84,85,86,88,89,95,96]
def hB003P00000_2 : List Nat := [101,102,104,106,107,109,110,112,118,119,124,125]
def batchB003 : List Choice := [⟨11,126,(HAppend.hAppend hB003P00000_1 hB003P00000_2)⟩]
def batchB004 : List Choice := [⟨13,0,[]⟩,⟨15,4,[3]⟩,⟨23,7,[3,6]⟩,⟨31,3,[2]⟩,⟨55,5,[1,4]⟩,⟨63,2,[1]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB004)))⟩
end NOTTKernel.R01825

namespace NOTTKernel.R01825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01825

namespace NOTTKernel.R01825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01825

namespace NOTTKernel.R01825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01825

namespace NOTTKernel.R01825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01825

namespace NOTTKernel.R01825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 9, 51406181123166657164666243866320435144830817321031934681053013385613478801762634160484630211573860590928474682482482873573466593493973706748399561764764432603842571214439786432657705395487159004553946729964912359399378621860539155707526171652242087604172402389543555579984326022488080)] 6 2270782048811644935)]
theorem rootB001 : Sparse.beginGate view 7 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(562949953421312, 9, 849581524218011150502427142424700487152905194247992427347799512374608952401660279625350033265909239954635622670357344868023262972323393830813618300691549289215535192588208488385372970250062596151114386717347869529690081152904236316577197716110224573219225007381127156640725218003871845804818448)] 2 129079),(Sparse.frame 127 [(140737488355328, 9, 51406181123166657164666243866320435144830817321031934681053013385613478801762634160484630211573860590928474682482482873573466593493973706748399561764764432603842571214439786432657705395487159004553946729964912359399378621860539155707526171652242087604172402389543555579984326022488080)] 5 1108780297271311)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 128 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 32 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01825

namespace NOTTKernel.R01825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 7 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01825

namespace NOTTKernel.R01825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01825

namespace NOTTKernel.R01825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 7, 27830959326417513541380598816571905965303733389165187719448595017390568664570653821711530848264120992012764107338664099209257350867869542062899191734860713320890662260963687321588236369215766303337937283985378889467170832)] 4 541295933451)]
theorem rootB003 : Sparse.beginGate view 11 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 122 [(562949953421312, 2, 296131015477033894871292900485413621435556189120413259610189934608)] 1 63),(Sparse.frame 125 [(562949953421312, 6, 7249567942816577678279643635882869175393425043201762619985781481314426530255411276774041394910030411304567706228184121515131415824211561155236071618805533999636496536844670321739304415708712689680)] 2 129055),(Sparse.frame 126 [(281474976710656, 7, 218263262705041874821591815751467866533805139278595054711143477439515228443344532197197791607061033168396783958590813395518948634114310987143278096633922380849688268631648854253700945946855717855745218915327933712844044148752)] 2 129055),(Sparse.frame 127 [(140737488355328, 7, 27830959326417513541380598816571905965303733389165187719448595017390568664570653821711530848264120992012764107338664099209257350867869542062899191734860713320890662260963687321588236369215766303337937283985378889467170832)] 3 264304655)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 hB003P00000_2 [] 126 :=
  FilterStep.segment view sB003P00000_1 96 hB003P00000_2 [] 30 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01825

namespace NOTTKernel.R01825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R01825

namespace NOTTKernel.R01825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01825

namespace NOTTKernel.R01825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB004)))
end NOTTKernel.R01825

namespace NOTTKernel.R01825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,15],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01825
