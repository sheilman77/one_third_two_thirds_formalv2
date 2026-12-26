import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,5,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005544313649,[],[[269510239326300000,0,3,4],[688409839594900000,0,4,5],[4214922499950000000,1,7],[6930392060000000,1,0],[6930392060000000,1,1],[6930392060000000,1,2],[6930392060000000,1,3],[6930392060000000,1,4],[6930392060000000,1,5],[6930392060000000,1,6]]⟩
def wire : List Int := ((([8,7,-7167749604328,33,0,0,0,426343524437,0,0,1,1,0,425650485231,0,1,0,693039206,2,1,0,425650485231,0,1,0,693039206,3,2,1,424957446025,0,2,2,1386078412,1,1386078412,5,2,1,424957446025,0,1,1,1386078412,7,3,1,424264406819] ++ [0,2,5,2079117618,3,2079117618,11,3,1,424264406819,0,1,3,2079117618,15,4,1,423571367613,0,2,11,2772156824,7,2772156824,21,3,1,424264406819,0,1,5,2697181510881,23,4,1,423571367613,0,2,21,2772156824,7,2697874550087,31,5,1,422878328407,0,2]) ++ ([23,3465196030,15,3465196030,39,4,1,423571367613,0,1,7,6886870552773,47,5,1,422878328407,0,2,39,3465196030,15,6887563591979,55,5,1,422878328407,0,2,39,2698567589293,23,3465196030,63,6,1,422185289201,0,3,55,4158235236,47,4158235236,31,4158235236,69,3,1,424264406819] ++ [0,1,5,2079117618,71,4,1,423571367613,0,2,69,2772156824,7,2772156824,79,5,1,422878328407,0,2,71,3465196030,15,3465196030,85,4,1,423571367613,0,2,69,2697874550087,21,2772156824,87,5,1,422878328407,0,3,85,3465196030,71,2698567589293,23,3465196030,95,6])) ++ (([1,422185289201,0,3,87,4158235236,79,4158235236,31,4158235236,103,5,1,422878328407,0,2,71,6887563591979,39,3465196030,111,6,1,422185289201,0,3,103,4158235236,79,6888256631185,47,4158235236,119,6,1,422185289201,0,3,103,2699260628499,87,4158235236,55,4158235236,127,7,1,421492249995] ++ [0,4,119,4851274442,111,4851274442,95,4851274442,63,4851274442,167,5,1,2079117618,0,1,39,2107461249975,175,6,1,1386078412,0,2,167,4158235236,47,2528953499970,183,6,1,1386078412,0,2,167,2699260628499,55,2528953499970,191,7,1,693039206,0,3,183,4851274442,175,4851274442]) ++ ([63,2950445749965,231,6,1,1386078412,0,2,167,4158235236,103,2528953499970,239,7,1,693039206,0,3,231,4851274442,175,4851274442,111,2950445749965,247,7,1,693039206,0,3,231,2699953667705,183,4851274442,119,2950445749965,255,8,1,0,0,4,247,5544313648,239,5544313648,191,5544313648] ++ [127,3371937999960])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,167,175,183,191,231,239,247,255],33,255,-7167749604328,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,426343524437,0,2970543886939,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩] (HAppend.hAppend [⟨1,425650485231,0,2969850847733,[(0, 693039206)],[1,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩] [⟨2,425650485231,0,2969850847733,[(0, 693039206)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,424957446025,0,2968464769321,[(2, 1386078412),(1, 1386078412)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,424957446025,0,2968464769321,[(1, 1386078412)],[5,7,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,424264406819,0,2966385651703,[(5, 2079117618),(3, 2079117618)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,424264406819,0,2966385651703,[(3, 2079117618)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,423571367613,0,2963613494879,[(11, 2772156824),(7, 2772156824)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,424264406819,0,2545586440914,[(5, 2697181510881)],[21,23,31,55,63,85,87,95,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,423571367613,0,2542814284090,[(21, 2772156824),(7, 2697874550087)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,422878328407,0,2960148298849,[(23, 3465196030),(15, 3465196030)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,423571367613,0,2122015073301,[(7, 6886870552773)],[39,47,55,63,103,111,119,127,167,175,183,191,231,239,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,422878328407,0,2539349088060,[(39, 3465196030),(15, 6887563591979)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,422878328407,0,2539349088060,[(39, 2698567589293),(23, 3465196030)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,422185289201,0,2955990063613,[(55, 4158235236),(47, 4158235236),(31, 4158235236)],[63,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,424264406819,0,3387184862492,[(5, 2079117618)],[69,71,79,85,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨16,423571367613,0,3384412705668,[(69, 2772156824),(7, 2772156824)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,422878328407,0,3380947509638,[(71, 3465196030),(15, 3465196030)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,423571367613,0,2963613494879,[(69, 2697874550087),(21, 2772156824)],[85,87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,422878328407,0,2960148298849,[(85, 3465196030),(71, 2698567589293),(23, 3465196030)],[87,95,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,422185289201,0,3376789274402,[(87, 4158235236),(79, 4158235236),(31, 4158235236)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,422878328407,0,2539349088060,[(71, 6887563591979),(39, 3465196030)],[103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,422185289201,0,2955990063613,[(103, 4158235236),(79, 6888256631185),(47, 4158235236)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,422185289201,0,2955990063613,[(103, 2699260628499),(87, 4158235236),(55, 4158235236)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,421492249995,0,3371937999960,[(119, 4851274442),(111, 4851274442),(95, 4851274442),(63, 4851274442)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨25,2079117618,0,14553823326,[(39, 2107461249975)],[167,175,183,191,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1386078412,0,10395588090,[(167, 4158235236),(47, 2528953499970)],[175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1386078412,0,10395588090,[(167, 2699260628499),(55, 2528953499970)],[183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,693039206,0,5544313648,[(183, 4851274442),(175, 4851274442),(63, 2950445749965)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨29,1386078412,0,10395588090,[(167, 4158235236),(103, 2528953499970)],[231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,693039206,0,5544313648,[(231, 4851274442),(175, 4851274442),(111, 2950445749965)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,693039206,0,5544313648,[(231, 2699953667705),(183, 4851274442),(119, 2950445749965)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨32,0,0,0,[(247, 5544313648),(239, 5544313648),(191, 5544313648),(127, 3371937999960)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,167,175,183,191,231,239,247]⟩
def initial : Sparse.Cells := [(32, 234, 324821688195392),(31, 44, 101709282752104),(30, 45, 109299097729737),(29, 10, 21294581164443),(28, 45, 48866575257127),(27, 10, 20709211513277),(26, 11, 23550279044124),(25, 3, 5492221300968),(24, 100, -272990005568408),(23, 24, -38153257346246),(22, 24, -6458337241272),(21, 7, -1912789342023),(20, 28, -162558048362374),(19, 10, -44622516229750),(18, 2, -8931433638010),(17, 9, -64416186146142),(16, 4, -28643276849072),(15, 1, -7163591369092),(14, 24, -66305490062716),(13, 7, -10583466172978),(12, 8, -2186044962312),(11, 3, -830162448957),(10, 9, -53635776573090),(9, 4, -17862867276020),(8, 1, -4468488975829),(7, 5, -35804096061340),(6, 2, -14327182738184),(5, 3, -21490774107276),(4, 1, -7165670486710),(3, 2, -14331340973420),(2, 1, -7167056565122),(1, 1, -7167056565122),(0, 1, -7167749604328)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,91,[79]⟩]
def batchB001 : List Choice := [⟨5,85,[65]⟩]
def batchB002 : List Choice := [⟨7,36,[24]⟩,⟨11,36,[21,22,23]⟩,⟨15,18,[6,7]⟩]
def batchB005 : List Choice := [⟨21,16,[8]⟩,⟨23,9,[2]⟩,⟨31,12,[1,2,3]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,18,[]⟩,⟨71,10,[]⟩,⟨79,4,[]⟩,⟨85,3,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def batchB026 : List Choice := [⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB005 batchB026)))⟩
end NOTTKernel.R08444

namespace NOTTKernel.R08444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08444

namespace NOTTKernel.R08444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08444

namespace NOTTKernel.R08444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08444

namespace NOTTKernel.R08444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08444

namespace NOTTKernel.R08444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08444

namespace NOTTKernel.R08444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08444

namespace NOTTKernel.R08444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08444

namespace NOTTKernel.R08444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB026 : batchB026.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08444

namespace NOTTKernel.R08444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB005 passB026)))
end NOTTKernel.R08444

namespace NOTTKernel.R08444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,5,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08444
