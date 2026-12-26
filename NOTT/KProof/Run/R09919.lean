import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09919
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003979483361,[],[[272295400561400000,0,1,2],[683005830274200000,0,3,4],[11174692291100000,2,1,2],[2240623434450000000,1,6],[5684976230000000,1,0],[5684976230000000,1,1],[5684976230000000,1,2],[5684976230000000,1,3],[5684976230000000,1,4],[5684976230000000,1,5]]⟩
def wire : List Int := (([7,7,-4929033614564,16,0,0,0,227473329183,0,0,1,1,0,226904831560,0,1,0,568497623,2,1,0,3410985738,0,1,0,224062343445,3,2,1,2842488115,0,2,2,1136995246,1,448124686890,5,2,1,449830179759,0,1,1,2277103309216,7,3,1,225767836314] ++ [0,2,5,672187030335,3,-668776044597,13,3,1,449261682136,0,1,5,1705492869,15,4,1,225199338691,0,2,13,896249373780,7,2273990492,19,3,1,2273990492,0,1,3,6831763795611,23,4,1,225199338691,0,2,19,-891701392796,7,6832332293234,31,5,1,224630841068,0,2]) ++ ([23,2842488115,15,2842488115,47,5,1,224630841068,0,1,15,2842488115,63,6,1,224062343445,0,2,47,3410985738,31,3410985738,87,5,1,1136995246,0,1,23,1120311717225,95,6,1,568497623,0,2,87,3410985738,31,1344374060670,127,7,1,0,0,2,95,3979483361] ++ [63,1568436404115]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,87,95,127],16,127,-4929033614564,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,227473329183,0,909893316732,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,87,95,127]⟩] (HAppend.hAppend [⟨1,226904831560,0,1132818664931,[(0, 568497623)],[1,3,5,7,13,15,19,23,31,47,63,87,95,127]⟩] [⟨2,3410985738,0,685830973287,[(0, 224062343445)],[2,3,7,15,19,23,31,47,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2842488115,0,684693978041,[(2, 1136995246),(1, 448124686890)],[3,7,15,19,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,449830179759,0,2025657052973,[(1, 2277103309216)],[5,7,13,15,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,225767836314,0,1353470022638,[(5, 672187030335),(3, -668776044597)],[7,15,23,31,47,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,449261682136,0,2247445405926,[(5, 1705492869)],[13,15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,225199338691,0,1351196032146,[(13, 896249373780),(7, 2273990492)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,2273990492,0,236000793528,[(3, 6831763795611)],[19,23,31,63,87,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,225199338691,0,1127702186324,[(19, -891701392796),(7, 6832332293234)],[23,31,63,87,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,224630841068,0,1348353544031,[(23, 2842488115),(15, 2842488115)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,224630841068,0,1571847389853,[(15, 2842488115)],[47,63,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,224062343445,0,1568436404115,[(47, 3410985738),(31, 3410985738)],[63,127]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,1136995246,0,7390469099,[(23, 1120311717225)],[87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,568497623,0,3979483361,[(87, 3410985738),(31, 1344374060670)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,0,0,[(95, 3979483361),(63, 1568436404115)],[127]⟩])))))).toArray,[3,5,7,13,15,19,23,31,47,63,87,95]⟩
def initial : Sparse.Cells := [(15, 27, 27603920228894),(14, 14, 24880166725572),(13, 5, 16293603993025),(12, 13, -17721632517227),(11, 4, -14236116589648),(10, 9, -3529858742173),(9, 5, 10692045406900),(8, 2, 4479352885298),(7, 4, -14247486542108),(6, 1, -2649656314856),(5, 3, -12500901572508),(4, 1, -2651361807725),(3, 2, -9184174705924),(2, 1, -4704971271119),(1, 1, -4928465116941),(0, 1, -4929033614564)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,3,27,28,35,46,47,48,57,61,71,72,81,85,86,87,96]
def hB000P00000_2 : List Nat := [98,99,101,111,112,113,119,121,122,124,125,126,127,136,140,141,142]
def batchB000 : List Choice := [⟨3,145,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,24,[11,18,19,23]⟩,⟨7,23,[11,12,13,19,21,22]⟩,⟨13,35,[1,3,9,13,14,15,23,28,29,30]⟩]
def batchB004 : List Choice := [⟨15,40,[1,2,3,4,10,15,16,22,23,24,31,32,33,34]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,10,[1,2,3,4]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R09919

namespace NOTTKernel.R09919
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09919

namespace NOTTKernel.R09919
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09919

namespace NOTTKernel.R09919
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09919

namespace NOTTKernel.R09919
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 11, 280734789817272078616544110701638898291633572728911882927550236998026631056533447479041520982960672574651810971643164038399087094447270751823872909784997028898817904094123591644130583059236248036641660969216632150841726764398695360305313777941809739358182031078329553560817629193338394544389561111432987575814088178502575086560361379729294948984806774877544463)] 4 403789854723)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(4503599627370496, 3, 4979812852746190402648985567180619247232223536953758584385082773676420425399589895250816694233037570063)] 1 47),(Sparse.frame 126 [(2251799813685248, 11, 1233919923476162771085280665870084129901046887466109594027099717835077187297210522738856994378438186448429751976735334305805813714121773762864425711852567455681735036756706105766894957057354106725360544059089317292376139510576412827810723027977006344302093913936545120619344592602663484511419950791512225242102220775000527852214384325528174601832756363015739965797071527951)] 1 47),(Sparse.frame 127 [(562949953421312, 11, 280734789817272078616544110701638898291633572728911882927550236998026631056533447479041520982960672574651810971643164038399087094447270751823872909784997028898817904094123591644130583059236248036641660969216632150841726764398695360305313777941809739358182031078329553560817629193338394544389561111432987575814088178502575086560361379729294948984806774877544463)] 3 197163015)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 145 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 49 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09919

namespace NOTTKernel.R09919
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09919

namespace NOTTKernel.R09919
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09919

namespace NOTTKernel.R09919
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09919

namespace NOTTKernel.R09919
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R09919

namespace NOTTKernel.R09919
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09919
