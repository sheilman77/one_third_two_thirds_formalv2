import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,47,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028820009052,[],[[212696047471100000,4,4,5],[39365197626440000,7,5,6],[20193747220680000000,1,8],[1920347263805000000000,5,6,8],[32022232280000000,1,0],[32022232280000000,1,1],[32022232280000000,1,2],[32022232280000000,1,3],[32022232280000000,1,4],[32022232280000000,1,5],[32022232280000000,1,6],[32022232280000000,1,7]]⟩
def wire : List Int := (([9,7,-18932215868042,26,0,0,0,2044992507890,0,0,1,1,0,2041790284662,0,1,0,3202223228,2,1,0,2041790284662,0,1,0,3202223228,3,2,1,2038588061434,0,2,2,6404446456,1,6404446456,5,2,1,5092200034804,0,1,1,-6100819500284,7,3,1,5088997811576] ++ ([0,2,5,9606669684,3,-9151229250426,11,3,1,2035385838206,0,1,3,9606669684,15,4,1,5240638310907,0,2,11,-12821009890804,7,-606561997324,21,3,1,2807194614307,0,1,5,6855016261491,23,4,1,2803992391079,0,2,21,12808892912,7,9140021681988,31,5,1,2955632890410,0,2] ++ [23,-758202496655,15,11425027102485,47,5,1,2294612090182,0,1,15,14730131103625,63,6,1,9606669685,0,2,47,13710032522982,31,17676157324350,69,3,1,5184823046610,0,1,5,-277869035418,71,4,1,5181620823382,0,2,69,12808892912,7,-370492047224,79,5,1,5333261322713,0,2,71,-758202496655])) ++ ([15,-463115059030,85,4,1,2899817626113,0,2,69,9140021681988,21,-370492047224,87,5,1,2896615402885,0,3,85,16011116140,71,11425027102485,23,-463115059030,95,6,1,3048255902216,0,3,87,-909842995986,79,13710032522982,31,-555738070836,111,6,1,2387235101988,0,2,79,17676157324350,47,-555738070836,127,7] ++ ([1,102229681491,0,3,111,15995037943479,95,20622183545075,63,-648361082642,175,6,1,2291409866954,0,1,47,19213339368,191,7,1,6404446457,0,2,175,15995037943479,63,22415562596,239,7,1,2384032878760,0,2,175,-648361082642,111,22415562596,255,8,1,99027458263,0,3,239,18280043363976,191,-740984094448] ++ [127,25617785824,511,9,1,0,0,1,255,891247124367])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,511],26,511,-18932215868042,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2044992507890,0,15811045667686,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,511]⟩] (HAppend.hAppend [⟨1,2041790284662,0,15807843444458,[(0, 3202223228)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,511]⟩] [⟨2,2041790284662,0,15807843444458,[(0, 3202223228)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,511]⟩])) (HAppend.hAppend [⟨3,2038588061434,0,15801438998002,[(2, 6404446456),(1, 6404446456)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5092200034804,0,23958458574613,[(1, -6100819500284)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5088997811576,0,26230655102198,[(5, 9606669684),(3, -9151229250426)],[7,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,2035385838206,0,15791832328318,[(3, 9606669684)],[11,15,31,47,63,79,95,111,127,175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5240638310907,0,28612842219122,[(11, -12821009890804),(7, -606561997324)],[15,31,47,63,79,95,111,127,175,191,239,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2807194614307,0,17103442313122,[(5, 6855016261491)],[21,23,31,63,85,87,95,127,191,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2803992391079,0,17090633420210,[(21, 12808892912),(7, 9140021681988)],[23,31,63,87,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2955632890410,0,17848835916865,[(23, -758202496655),(15, 11425027102485)],[31,63,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,2294612090182,0,13882711115497,[(15, 14730131103625)],[47,63,111,127,175,191,239,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,9606669685,0,172678592515,[(47, 13710032522982),(31, 17676157324350)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,5184823046610,0,29785238257408,[(5, -277869035418)],[69,71,79,85,87,95,111,127,239,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,5181620823382,0,32054232561765,[(69, 12808892912),(7, -370492047224)],[71,79,87,95,111,127,239,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,5333261322713,0,34588060178020,[(71, -758202496655),(15, -463115059030)],[79,95,111,127,239,255,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,2899817626113,0,20645216575420,[(69, 9140021681988),(21, -370492047224)],[85,87,95,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,2896615402885,0,20629205459280,[(85, 16011116140),(71, 11425027102485),(23, -463115059030)],[87,95,127,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,3048255902216,0,21539048455266,[(87, -909842995986),(79, 13710032522982),(31, -555738070836)],[95,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,2387235101988,0,16911902853670,[(79, 17676157324350),(47, -555738070836)],[111,127,239,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,102229681491,0,916864910191,[(111, 15995037943479),(95, 20622183545075),(63, -648361082642)],[127,255,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨21,2291409866954,0,16145300973398,[(47, 19213339368)],[175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6404446457,0,150263029919,[(175, 15995037943479),(63, 22415562596)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨23,2384032878760,0,19171290488343,[(175, -648361082642),(111, 22415562596)],[239,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,99027458263,0,891247124367,[(239, 18280043363976),(191, -740984094448),(127, 25617785824)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨25,0,0,0,[(255, 891247124367)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255]⟩
def initial : Sparse.Cells := [(25, 94, 287355136780351),(24, 94, 203577907089853),(23, 19, -251513384934564),(22, 19, -1862399542749),(21, 5, -72708891988945),(20, 56, 122276969439990),(19, 14, -175876505408753),(18, 28, -484678625317532),(17, 10, -170317438143230),(16, 2, -34712989429359),(15, 9, -259378272287938),(14, 4, -107574272802258),(13, 1, -25307702180516),(12, 14, -9442515147543),(11, 5, -72804958685785),(10, 9, -164273134995818),(9, 4, -71909846317713),(8, 1, -18174816883607),(7, 5, -146455614203910),(6, 2, -37826005057348),(5, 3, -81167903372982),(4, 1, -25029833145098),(3, 2, -37845218396716),(2, 1, -18929013644814),(1, 1, -18929013644814),(0, 1, -18932215868042)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09083

namespace NOTTKernel.R09083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09083

namespace NOTTKernel.R09083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09083

namespace NOTTKernel.R09083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09083

namespace NOTTKernel.R09083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09083

namespace NOTTKernel.R09083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09083

namespace NOTTKernel.R09083
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,47,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09083
