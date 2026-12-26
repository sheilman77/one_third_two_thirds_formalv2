import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,23,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013659564357,[],[[29663162316610000,7,5,6],[326875049384000000,4,6,7],[37649332744990000000,32,8,100,997,9970,5],[15177293730000000,1,0],[15177293730000000,1,1],[15177293730000000,1,2],[15177293730000000,1,3],[15177293730000000,1,4],[15177293730000000,1,5],[15177293730000000,1,6],[15177293730000000,1,7],[15177293730000000,1,8]]⟩
def wire : List Int := (([9,7,-35363814266447,26,0,0,0,3778592838854,0,0,1,1,0,3777075109481,0,1,0,1517729373,2,1,0,3777075109481,0,1,0,1517729373,3,2,1,3775557380108,0,2,2,3035458746,1,3035458746,5,2,1,3775557380108,0,1,1,3035458746,7,3,1,3774039650735] ++ ([0,2,5,4553188119,3,4553188119,11,3,1,3774039650735,0,1,3,4553188119,15,4,1,4747764856693,0,2,11,-3894900823832,7,-3894900823832,21,3,1,3774039650735,0,1,5,4553188119,23,4,1,4010486957314,0,2,21,-945789226316,7,-945789226316,31,5,1,4984212163272,0,2] ++ [23,-4868626029790,15,-1182236532895,47,5,1,1042652996280,0,1,15,18525559302065,63,6,1,1279100302859,0,2,47,-1418683839474,31,22230671162478,79,5,1,4205847829190,0,1,15,2709585137515,95,6,1,4442295135769,0,2,79,-1418683839474,31,3251502165018,111,6,1,500735968777,0,2,79,22230671162478])) ++ ([47,3251502165018,127,7,1,737183275356,0,3,111,-1655131146053,95,25935783022891,63,3793419192521,151,5,1,7039754685830,0,1,23,-15146338642580,159,6,1,8013479891788,0,2,151,-5842351235748,31,-18175606371096,191,7,1,4308368031375,0,2,159,25935783022891,63,-21204874099612,223,7,1,7471562864285,0,2] ++ ([159,3793419192521,95,-21204874099612,255,8,1,3766451003872,0,3,223,29640894883304,191,4335336220024,127,-24234141828128,415,7,1,4247028887916,0,1,159,26365157027104,447,8,1,541917027503,0,2,415,29640894883304,191,30131608030976,479,8,1,3705111860413,0,2,415,4335336220024,223,30131608030976,511,9,1,0] ++ [0,3,479,33346006743717,447,4877253247527,255,33898059034848])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511],26,511,-35363814266447,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3778592838854,0,25900053080156,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3777075109481,0,25898535350783,[(0, 1517729373)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] [⟨2,3777075109481,0,25898535350783,[(0, 1517729373)],[2,3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3775557380108,0,25895499892037,[(2, 3035458746),(1, 3035458746)],[3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3775557380108,0,25895499892037,[(1, 3035458746)],[5,7,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3774039650735,0,25890946703918,[(5, 4553188119),(3, 4553188119)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3774039650735,0,25890946703918,[(3, 4553188119)],[11,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4747764856693,0,29785847527750,[(11, -3894900823832),(7, -3894900823832)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3774039650735,0,29873592305613,[(5, 4553188119)],[21,23,31,63,95,127,151,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4010486957314,0,30819381531929,[(21, -945789226316),(7, -945789226316)],[23,31,63,95,127,151,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4984212163272,0,35688007561719,[(23, -4868626029790),(15, -1182236532895)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,1042652996280,0,11260288225685,[(15, 18525559302065)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,1279100302859,0,13457336399241,[(47, -1418683839474),(31, 22230671162478)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4205847829190,0,30239457223145,[(15, 2709585137515)],[79,95,111,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,4442295135769,0,35599700229611,[(79, -1418683839474),(31, 3251502165018)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨15,500735968777,0,8008786060667,[(79, 22230671162478),(47, 3251502165018)],[111,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,737183275356,0,9663917206720,[(111, -1655131146053),(95, 25935783022891),(63, 3793419192521)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨17,7039754685830,0,55040953922187,[(23, -15146338642580)],[151,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,8013479891788,0,60883305157935,[(151, -5842351235748),(31, -18175606371096)],[159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,4308368031375,0,35008861278503,[(159, 25935783022891),(63, -21204874099612)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,7471562864285,0,63477614774693,[(159, 3793419192521),(95, -21204874099612)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,3766451003872,0,33898059034848,[(223, 29640894883304),(191, 4335336220024),(127, -24234141828128)],[255,511]⟩] (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨22,4247028887916,0,34518148130831,[(159, 26365157027104)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,541917027503,0,4877253247527,[(415, 29640894883304),(191, 30131608030976)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,3705111860413,0,33346006743717,[(415, 4335336220024),(223, 30131608030976)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 33346006743717),(447, 4877253247527),(255, 33898059034848)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(25, 172, 252584143245794),(24, 40, -1081405543535989),(23, 40, -214690159318649),(22, 13, -416825882786864),(21, 92, -3098871984755344),(20, 27, -1534492448445789),(19, 27, -996749326851089),(18, 13, -759572924139216),(17, 4, -205787343036420),(16, 38, -564091059779458),(15, 10, -158909498305030),(14, 14, -527365736414778),(13, 5, -182700117882630),(12, 14, -277473344614888),(11, 5, -103620247059880),(10, 9, -366835718819940),(9, 4, -145201988466100),(8, 1, -35354707890209),(7, 5, -196248043570205),(6, 2, -70709415780418),(5, 3, -106064123670627),(4, 1, -35359261078328),(3, 2, -70718522156656),(2, 1, -35362296537074),(1, 1, -35362296537074),(0, 1, -35363814266447)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,39,[]⟩,⟨5,33,[]⟩]
def batchB002 : List Choice := [⟨7,25,[]⟩,⟨11,24,[]⟩,⟨15,18,[]⟩,⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨47,14,[]⟩,⟨63,5,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R09279

namespace NOTTKernel.R09279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09279

namespace NOTTKernel.R09279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09279

namespace NOTTKernel.R09279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09279

namespace NOTTKernel.R09279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09279

namespace NOTTKernel.R09279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09279

namespace NOTTKernel.R09279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09279

namespace NOTTKernel.R09279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB008))
end NOTTKernel.R09279

namespace NOTTKernel.R09279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,23,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09279
