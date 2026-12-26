import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨324000000000,3240426957752160,[1,1,1,2,1,3,3,3,3,6,3,6,6,18,3,9,9,36],[[108593316869112000000,0,4,5],[10859331686911200000,0,6,7],[857315659496400000,2,1,2],[1086466865881320000000,1,7],[21330376493119200000,31],[533697190200000000,1,0],[533697190200000000,1,1],[533697190200000000,1,2],[533697190200000000,1,3],[533697190200000000,1,4],[533697190200000000,1,5],[533697190200000000,1,6],[1,34,3,1,959866942190364000000000],[1,34,5,1,1919733884380728000000000]]⟩
def wire : List Int := (([8,7,-4210480747441,18,0,0,0,336482329078,0,0,1,1,0,336317607723,0,1,0,164721355,2,1,0,283396888001,0,1,0,53085441077,3,2,1,283232166646,-2962552290711,2,2,329442710,1,106170882154,5,2,1,389073606090,-5925104581422,1,1,-105511996734,7,3,1,335988165013] ++ [0,2,5,159256323231,3,-158267995101,15,4,1,335823443658,0,1,7,658885420,31,5,1,335658722303,0,1,15,823606775,47,5,1,335658722303,0,1,15,3352469189155,63,6,1,335494000948,0,2,47,988328130,31,988328130,79,5,1,335658722303,0,1,15,823606775]) ++ ([95,6,1,335494000948,0,2,79,988328130,31,988328130,111,6,1,335494000948,0,2,79,3352633910510,47,988328130,127,7,1,335329279593,0,3,111,1153049485,95,1153049485,63,1153049485,175,6,1,329442710,0,1,47,2347140235796,191,7,1,164721355,0,2,175,1153049485] ++ [63,2682469515389,239,7,1,164721355,0,2,175,1153049485,111,2347304957151,255,8,1,0,0,3,239,1317770840,191,1317770840,127,2682634236744]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,175,191,239,255],18,255,-4210480747441,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,336482329078,0,2581404995240,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,175,191,239,255]⟩] [⟨1,336317607723,0,2634160993607,[(0, 164721355)],[1,3,5,7,15,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,283396888001,0,2528319554163,[(0, 53085441077)],[2,3,7,15,31,47,63,79,95,111,127,175,191,239,255]⟩] [⟨3,283232166646,-2962552290711,2527990111453,[(2, 329442710),(1, 106170882154)],[3,7,15,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,389073606090,-5925104581422,2845514429785,[(1, -105511996734)],[5,7,15,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,335988165013,0,2686258106554,[(5, 159256323231),(3, -158267995101)],[7,15,31,47,63,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,335823443658,0,2685599221134,[(7, 658885420)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,335658722303,0,2684775614359,[(15, 823606775)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,335658722303,0,2349611056121,[(15, 3352469189155)],[47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,335494000948,0,2683787286229,[(47, 988328130),(31, 988328130)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,335658722303,0,2684775614359,[(15, 823606775)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,335494000948,0,2683787286229,[(79, 988328130),(31, 988328130)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,335494000948,0,2348622727991,[(79, 3352633910510),(47, 988328130)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,335329279593,0,2682634236744,[(111, 1153049485),(95, 1153049485),(63, 1153049485)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨14,329442710,0,2470820325,[(47, 2347140235796)],[175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,164721355,0,1317770840,[(175, 1153049485),(63, 2682469515389)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨16,164721355,0,1317770840,[(175, 1153049485),(111, 2347304957151)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,0,0,0,[(239, 1317770840),(191, 1317770840),(127, 2682634236744)],[255]⟩])))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(17, 36, 20310986745684),(16, 9, 13109836146573),(15, 9, 5065886748861),(14, 3, 4366486233736),(13, 18, -46175872286262),(12, 6, -5343938978524),(11, 6, -25453812472804),(10, 3, -12729871220792),(9, 6, -15398875725664),(8, 3, -2674934473652),(7, 3, -12729871220792),(6, 3, -12732342041117),(5, 3, -12734318697377),(4, 1, -10240932604242),(3, 2, -14186315589008),(2, 1, -4157395306364),(1, 1, -4210316026086),(0, 1, -4210480747441)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,94,[1,49,50,80,81]⟩]
def hB001P00000_1 : List Nat := [1,2,45,46,78,79]
def hB001P00000_2 : List Nat := [117,118]
def batchB001 : List Choice := [⟨5,131,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨7,14,[]⟩,⟨15,8,[]⟩,⟨31,8,[1]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10585

namespace NOTTKernel.R10585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10585

namespace NOTTKernel.R10585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10585

namespace NOTTKernel.R10585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10585

namespace NOTTKernel.R10585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10585

namespace NOTTKernel.R10585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 14, 82385689144087568671948018200912984676209798063053358874627573796675405378904108265260971831758091797618889324750575367413740299044700245953140827598616044230608195909933802569389590724474525098326652228276284922459887059789649252325582717731497979252739394096790603594017887395691335245399763459319844077811772119962655494794956307052262667152578672978222741025408871345512051700749255022903391197376472518339364978982498584984450048001015881815744270188561)] 6 3424125765849987077)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 13, 7867765116838023727280940954241160852796366404651092523748408164373184438787405218489247562401986057327858699760256804879234569592099326034161140639723258467634615545271444540704558468426758929403232441761044638101419002777844012616571646935063186175593615374955915288536194813888175306157230771577700723063506311425354622668915360373303518278237628784758884888493594899278261281884788631995370233111753555985)] 2 194639),(Sparse.frame 126 [(1125899906842624, 13, 581029157344993350812825900285382598457132955594187459998446706555264270637558671798558095999974007072594424125951411138059353577127670963767790314995958342210016410078073795866328205536412307177930476561365926915179225578378677592064435739109198471029002265501510574428307890294502434379124342720451271010882271487694979254858012020399211331230631920949077058740781308292758979500545735644282049406413091195598420172199523879583761)] 4 816375199759),(Sparse.frame 127 [(562949953421312, 14, 82385689144087568671948018200912984676209798063053358874627573796675405378904108265260971831758091797618889324750575367413740299044700245953140827598616044230608195909933802569389590724474525098326652228276284922459887059789649252325582717731497979252739394096790603594017887395691335245399763459319844077811772119962655494794956307052262667152578672978222741025408871345512051700749255022903391197376472518339364978982498584984450048001015881815744270188561)] 4 816375199759)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 131 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 35 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10585

namespace NOTTKernel.R10585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10585

namespace NOTTKernel.R10585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10585

namespace NOTTKernel.R10585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10585

namespace NOTTKernel.R10585
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10585
