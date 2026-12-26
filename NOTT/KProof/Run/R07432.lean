import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,3,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004360629889,[],[[224904982423100000,0,3,4],[331684073314900000,0,4,5],[390275482493000000,0,5,6],[418463949060000,7,4,5],[7291630176400000,4,5,6],[20829596051000000000,25,6,20,157],[6229471270000000,1,0],[6229471270000000,1,1],[6229471270000000,1,2],[6229471270000000,1,3],[6229471270000000,1,4],[6229471270000000,1,5],[6229471270000000,1,6]]⟩
def wire : List Int := (([7,1,-6411008254075,25,0,0,0,420952550906,0,0,1,1,1,420329603779,0,1,0,622947127,2,1,1,420329603779,0,1,0,622947127,3,2,1,435415884875,0,2,2,-30172562192,1,-30172562192,5,2,1,419706656652,0,1,1,1245894254,7,3,1,440101244517] ++ ([0,2,5,-61183763595,3,-14056078926,13,3,1,419083709525,0,1,5,1868841381,15,4,1,439478297390,0,2,13,-81578351460,7,2491788508,19,3,1,382545621389,0,1,3,2407660614689,23,4,1,387230981031,0,2,19,-18741438568,7,2460530878175,31,5,1,386608033904,0,2] ++ [23,3114735635,15,264351317430,35,3,1,398414724122,0,1,3,3427844215408,39,4,1,403100083764,0,2,35,-18741438568,7,3464845376161,47,5,1,402477136637,0,2,39,3114735635,15,3501846536914,51,4,1,345544460636,0,2,35,2460530878175,19,148004643012,55,5,1,350229820278,0,3])) ++ ([51,-23426798210,39,2513401141661,23,185005803765,63,6,1,349606873151,0,3,55,3737682762,47,317221580916,31,222006964518,71,4,1,90494371366,0,1,7,5301182317534,79,5,1,89871424239,0,2,71,3114735635,15,5650789190685,87,5,1,37624107880,0,2,71,2513401141661,23,5650789190685,95,6] ++ ([1,37001160753,0,3,87,3737682762,79,317221580916,31,6000396063836,103,5,1,53493210613,0,2,71,3501846536914,39,1748034365755,111,6,1,52870263486,0,3,103,3737682762,79,3538847697667,47,2097641238906,119,6,1,622947127,0,3,103,2566271405147,87,222006964518,55,2097641238906,127,7,1,0] ++ [0,4,119,4360629889,111,370091844402,95,259008125271,63,2447248112057])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,71,79,87,95,103,111,119,127],25,127,-6411008254075,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,420952550906,0,2855765725307,[],[0,1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,71,79,87,95,103,111,119,127]⟩] [⟨1,420329603779,0,2855142778180,[(0, 622947127)],[1,3,5,7,13,15,19,23,31,35,39,47,51,55,63,71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,420329603779,0,2891869541395,[(0, 622947127)],[2,3,7,15,19,23,31,35,39,47,51,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨3,435415884875,0,2922042103587,[(2, -30172562192),(1, -30172562192)],[3,7,15,19,23,31,35,39,47,51,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,419706656652,0,2853896883926,[(1, 1245894254)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,440101244517,0,2936098182513,[(5, -61183763595),(3, -14056078926)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨6,419083709525,0,2852028042545,[(5, 1868841381)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,439478297390,0,2933606394005,[(13, -81578351460),(7, 2491788508)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,382545621389,0,2226579713597,[(3, 2407660614689)],[19,23,31,51,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,387230981031,0,2287007672560,[(19, -18741438568),(7, 2460530878175)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,386608033904,0,2669255076575,[(23, 3114735635),(15, 264351317430)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,398414724122,0,2103122454351,[(3, 3427844215408)],[35,39,47,51,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,403100083764,0,2121863892919,[(35, -18741438568),(7, 3464845376161)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,402477136637,0,2467733083308,[(39, 3114735635),(15, 3501846536914)],[47,63,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,345544460636,0,2078575070585,[(35, 2460530878175),(19, 148004643012)],[51,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,350229820278,0,2102001868795,[(51, -23426798210),(39, 2513401141661),(23, 185005803765)],[55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,349606873151,0,2447248112057,[(55, 3737682762),(47, 317221580916),(31, 222006964518)],[63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,90494371366,0,579344441822,[(7, 5301182317534)],[71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,89871424239,0,576229706187,[(71, 3114735635),(15, 5650789190685)],[79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,37624107880,0,226367594407,[(71, 2513401141661),(23, 5650789190685)],[87,95,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,37001160753,0,259008125271,[(87, 3737682762),(79, 317221580916),(31, 6000396063836)],[95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,53493210613,0,373829527164,[(71, 3501846536914),(39, 1748034365755)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,52870263486,0,370091844402,[(103, 3737682762),(79, 3538847697667),(47, 2097641238906)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,622947127,0,4360629889,[(103, 2566271405147),(87, 222006964518),(55, 2097641238906)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,0,0,0,[(119, 4360629889),(111, 370091844402),(95, 259008125271),(63, 2447248112057)],[127]⟩]))))))).toArray,[1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,71,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(24, 110, 57682786554597),(23, 30, 33986911735645),(22, 24, 10792070974858),(21, 8, 721782191160),(20, 24, 16857317252134),(19, 8, 12216909434655),(18, 7, -6724427779844),(17, 3, -3476004119819),(16, 32, -97494671162686),(15, 14, -30624984192174),(14, 4, -8874150773992),(13, 9, -26885889932377),(12, 5, -15047925128538),(11, 2, -6025427307464),(10, 9, -44889181505709),(9, 5, -20101235823934),(8, 2, -8065794508902),(7, 4, -25860924629670),(6, 1, -6407270571313),(5, 3, -19379551072421),(4, 1, -6409139412694),(3, 2, -12881115738280),(2, 1, -6410385306948),(1, 1, -6410385306948),(0, 1, -6411008254075)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,90,[]⟩]
def batchB001 : List Choice := [⟨2,47,[]⟩,⟨3,26,[]⟩]
def batchB003 : List Choice := [⟨5,38,[]⟩,⟨7,16,[]⟩,⟨13,19,[12,14,17]⟩,⟨15,12,[10]⟩]
def batchB007 : List Choice := [⟨19,11,[10]⟩,⟨23,5,[4]⟩,⟨31,3,[2]⟩,⟨35,6,[]⟩,⟨39,2,[]⟩,⟨47,2,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨71,5,[4]⟩,⟨79,2,[1]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R07432

namespace NOTTKernel.R07432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07432

namespace NOTTKernel.R07432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07432

namespace NOTTKernel.R07432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07432

namespace NOTTKernel.R07432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07432

namespace NOTTKernel.R07432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07432

namespace NOTTKernel.R07432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07432

namespace NOTTKernel.R07432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07432

namespace NOTTKernel.R07432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R07432

namespace NOTTKernel.R07432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,3,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07432
