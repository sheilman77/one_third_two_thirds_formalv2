import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,23,151],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013711897322,[],[[29779294253990000,7,5,6],[351103528730000000,4,6,7],[35110352873000000000,32,8,100,997,9970,5],[15235441470000000,1,0],[15235441470000000,1,1],[15235441470000000,1,2],[15235441470000000,1,3],[15235441470000000,1,4],[15235441470000000,1,5],[15235441470000000,1,6],[15235441470000000,1,7],[15235441470000000,1,8]]⟩
def wire : List Int := (([9,7,-32734690680067,27,0,0,0,3524747184620,0,0,1,1,0,3523223640473,0,1,0,1523544147,2,1,0,3523223640473,0,1,0,1523544147,3,2,1,3521700096326,0,2,2,3047088294,1,3047088294,5,2,1,3521700096326,0,1,1,3047088294,7,3,1,3520176552179] ++ ([0,2,5,4570632441,3,4570632441,11,3,1,3520176552179,0,1,3,4570632441,15,4,1,4514420735631,0,2,11,-3976976733808,7,-3976976733808,21,3,1,3520176552179,0,1,5,4570632441,23,4,1,3774256376948,0,2,21,-1016319299076,7,-1016319299076,31,5,1,4768500560400,0,2] ++ [23,-4971220917260,15,-1270399123845,47,5,1,794803407403,0,1,15,18598086641140,63,6,1,1048883232172,0,2,47,-1524478948614,31,22317703969368,79,5,1,3724187960668,0,1,15,3951163874815,95,6,1,3978267785437,0,2,79,-1524478948614,31,4741396649778,111,6,1,4570632440,0,2,79,22317703969368])) ++ ([47,4741396649778,127,7,1,258650457209,0,3,111,-1778558773383,95,26037321297596,63,5531629424741,151,5,1,7028164751186,0,1,23,-16269541871190,159,6,1,8022408934638,0,2,151,-5965465100712,31,-19523450245428,191,7,1,4302791606410,0,2,159,26037321297596,63,-22777358619666,223,7,1,7232176159675,0,2] ++ ([159,5531629424741,95,-22777358619666,255,8,1,3512558831447,0,3,223,29756938625824,191,6321862199704,127,-26031266993904,407,6,1,3515605919739,0,1,151,21075352988682,415,7,1,4509850103191,0,2,407,-6959709284164,159,24587911820129,447,8,1,790232774963,0,2,415,29756938625824,191,28100470651576,479,8,1,3719617328228] ++ [0,2,415,6321862199704,223,28100470651576,511,9,1,0,0,3,479,33476555954052,447,7112094974667,255,31613029483023])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511],27,511,-32734690680067,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3524747184620,0,23174851537728,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3523223640473,0,23173327993581,[(0, 1523544147)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] [⟨2,3523223640473,0,23173327993581,[(0, 1523544147)],[2,3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3521700096326,0,23170280905287,[(2, 3047088294),(1, 3047088294)],[3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3521700096326,0,23170280905287,[(1, 3047088294)],[5,7,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3520176552179,0,23165710272846,[(5, 4570632441),(3, 4570632441)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3520176552179,0,23165710272846,[(3, 4570632441)],[11,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4514420735631,0,27142687006654,[(11, -3976976733808),(7, -3976976733808)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3520176552179,0,27443555666892,[(5, 4570632441)],[21,23,31,63,95,127,151,159,191,223,255,407,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3774256376948,0,28459874965968,[(21, -1016319299076),(7, -1016319299076)],[23,31,63,95,127,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4768500560400,0,33431095883228,[(23, -4971220917260),(15, -1270399123845)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,794803407403,0,8544600365514,[(15, 18598086641140)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1048883232172,0,11113391913860,[(47, -1524478948614),(31, 22317703969368)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,3724187960668,0,26120907685104,[(15, 3951163874815)],[79,95,111,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3978267785437,0,31619083786715,[(79, -1524478948614),(31, 4741396649778)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,4570632440,0,3803203715736,[(79, 22317703969368),(47, 4741396649778)],[111,127,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,258650457209,0,5581762489119,[(111, -1778558773383),(95, 26037321297596),(63, 5531629424741)],[127,255,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,7028164751186,0,50984677305009,[(23, -16269541871190)],[151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,8022408934638,0,61249886923839,[(151, -5965465100712),(31, -19523450245428)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,4302791606410,0,35212565626243,[(159, 26037321297596),(63, -22777358619666)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,7232176159675,0,61369968108847,[(159, 5531629424741),(95, -22777358619666)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,3512558831447,0,31613029483023,[(223, 29756938625824),(191, 6321862199704),(127, -26031266993904)],[255,511]⟩])) (HAppend.hAppend (List.replicate 151 (default : Site)) (HAppend.hAppend [⟨22,3515605919739,0,29909324316327,[(151, 21075352988682)],[407,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4509850103191,0,36869033600491,[(407, -6959709284164),(159, 24587911820129)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,790232774963,0,7112094974667,[(415, 29756938625824),(191, 28100470651576)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,3719617328228,0,33476555954052,[(415, 6321862199704),(223, 28100470651576)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(479, 33476555954052),(447, 7112094974667),(255, 31613029483023)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479]⟩
def initial : Sparse.Cells := [(26, 180, 400289457085300),(25, 44, -1166822387872014),(24, 44, -270430714572924),(23, 17, -568275753705833),(22, 4, -115744230387076),(21, 92, -2856756793771514),(20, 27, -1464730999153701),(19, 27, -966735625098651),(18, 13, -744335539843778),(17, 4, -200045642341804),(16, 38, -410229646040066),(15, 10, -118983505814425),(14, 14, -473423621156232),(13, 5, -163756811370890),(12, 14, -242002241448297),(11, 5, -90522197539265),(10, 9, -344716984890274),(9, 4, -134967474857044),(8, 1, -32725549415185),(7, 5, -183512630744965),(6, 2, -65451098830370),(5, 3, -98176648245555),(4, 1, -32730120047626),(3, 2, -65460240095252),(2, 1, -32733167135920),(1, 1, -32733167135920),(0, 1, -32734690680067)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,49,[]⟩,⟨5,41,[]⟩]
def batchB002 : List Choice := [⟨7,33,[]⟩,⟨11,32,[]⟩,⟨15,26,[]⟩]
def batchB005 : List Choice := [⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,18,[]⟩,⟨63,4,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R09278

namespace NOTTKernel.R09278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09278

namespace NOTTKernel.R09278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09278

namespace NOTTKernel.R09278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09278

namespace NOTTKernel.R09278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09278

namespace NOTTKernel.R09278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09278

namespace NOTTKernel.R09278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09278

namespace NOTTKernel.R09278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB005))
end NOTTKernel.R09278

namespace NOTTKernel.R09278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,23,151],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09278
