import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10636
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,47,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046221003504,[],[[33101575240490000,7,4,5],[53580696716700000,4,6,7],[30770177543920000,7,7,8],[6154035508784000000,32,8,500,4721,9442,3],[51356670560000000,1,0],[51356670560000000,1,1],[51356670560000000,1,2],[51356670560000000,1,3],[51356670560000000,1,4],[51356670560000000,1,5],[51356670560000000,1,6],[51356670560000000,1,7],[51356670560000000,1,8]]⟩
def wire : List Int := (([9,7,-25729018859278,25,0,0,0,3123238757892,0,0,1,1,0,3118103090836,0,1,0,5135667056,2,1,0,3118103090836,0,1,0,5135667056,3,2,1,3112967423780,0,2,2,10271334112,1,10271334112,5,2,1,3112967423780,0,1,1,10271334112,7,3,1,3872624519579] ++ [0,2,5,-2278971287397,3,-2278971287397,15,4,1,4690228505126,0,1,7,-3270415942188,31,5,1,591202408629,0,1,15,20495130482485,47,5,1,8034257109329,0,1,15,-16720143021015,63,6,1,3935231012832,0,2,47,24594156578982,31,-20064171625218,95,6,1,11253027197,0,1,31,3479696288592]) ++ ([127,7,1,3355281631400,0,2,95,-23408200229421,63,4059645670024,175,6,1,4684111144985,0,1,47,20100875786064,191,7,1,585085048488,0,2,175,28693182675479,63,23451021750408,255,8,1,5135667056,0,2,191,4639595051456,127,26801167714752,263,4,1,3867488852523,0,1,7,20542668224,271,5] ++ ([1,4685092838070,0,2,263,-4088019927735,15,25678335280,287,6,1,586066741573,0,2,271,24594156578982,31,30814002336,303,6,1,8029121442273,0,2,271,-20064171625218,47,30814002336,319,7,1,3930095345776,0,3,303,28693182675479,287,-23408200229421,63,35949669392,351,7,1,6117360141,0,2,287,4059645670024] ++ [95,35949669392,383,8,1,3350145964344,0,3,351,-26752228833624,319,4639595051456,127,41085336448,431,7,1,4678975477929,0,2,303,23451021750408,175,35949669392,447,8,1,579949381432,0,3,431,32792208771976,319,26801167714752,191,41085336448,511,9,1,0,0,3,447,5219544432888,383,30151313679096,255,46221003504])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,263,271,287,303,319,351,383,431,447,511],25,511,-25729018859278,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3123238757892,0,21875881057524,[],[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,263,271,287,303,319,351,383,431,447,511]⟩] [⟨1,3118103090836,0,21870745390468,[(0, 5135667056)],[1,3,5,7,15,31,47,63,95,127,175,191,255,263,271,287,303,319,351,383,431,447,511]⟩]) (HAppend.hAppend [⟨2,3118103090836,0,21870745390468,[(0, 5135667056)],[2,3,7,15,31,47,63,95,127,175,191,255,263,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨3,3112967423780,0,21860474056356,[(2, 10271334112),(1, 10271334112)],[3,7,15,31,47,63,95,127,175,191,255,263,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3112967423780,0,21860474056356,[(1, 10271334112)],[5,7,15,31,47,63,95,127,175,191,255,263,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3872624519579,0,24139445343753,[(5, -2278971287397),(3, -2278971287397)],[7,15,31,47,63,95,127,175,191,255,263,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4690228505126,0,27409861285941,[(7, -3270415942188)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,591202408629,0,6914730803456,[(15, 20495130482485)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,8034257109329,0,52730994384350,[(15, -16720143021015)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,3935231012832,0,28136837805368,[(47, 24594156578982),(31, -20064171625218)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,11253027197,0,3435034514864,[(31, 3479696288592)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,3355281631400,0,26847388718256,[(95, -23408200229421),(63, 4059645670024)],[127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨12,4684111144985,0,33378998730439,[(47, 20100875786064)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,585085048488,0,4685816054960,[(175, 28693182675479),(63, 23451021750408)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨14,5135667056,0,46221003504,[(191, 4639595051456),(127, 26801167714752)],[255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3867488852523,0,27964867166743,[(7, 20542668224)],[263,271,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4685092838070,0,32052887094478,[(263, -4088019927735),(15, 25678335280)],[271,287,303,319,351,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,586066741573,0,7458730515496,[(271, 24594156578982),(31, 30814002336)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,8029121442273,0,60713894823119,[(271, -20064171625218),(47, 30814002336)],[303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,3930095345776,0,32020712147640,[(303, 28693182675479),(287, -23408200229421),(63, 35949669392)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,6117360141,0,3399084845472,[(287, 4059645670024),(95, 35949669392)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,3350145964344,0,30151313679096,[(351, -26752228833624),(319, 4639595051456),(127, 41085336448)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨22,4678975477929,0,38011753204864,[(303, 23451021750408),(175, 35949669392)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,579949381432,0,5219544432888,[(431, 32792208771976),(319, 26801167714752),(191, 41085336448)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 5219544432888),(383, 30151313679096),(255, 46221003504)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,175,191,255,263,271,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(24, 108, 529965760801566),(23, 45, 47411126378100),(22, 12, -326613911748819),(21, 45, -1143014304956796),(20, 12, -59758224718491),(19, 24, -643555062599352),(18, 9, -454134157542729),(17, 9, -74538367807029),(16, 6, -189892143472299),(15, 3, -83916121431849),(14, 18, 33048346277910),(13, 9, -19524197719521),(12, 3, -83646798967938),(11, 9, -230394320898441),(10, 3, -21864516949854),(9, 6, -162663077280468),(8, 3, -143949426326130),(7, 3, -32303605815630),(6, 3, -93788997263085),(5, 3, -83977749436521),(4, 1, -25713611858110),(3, 2, -51427223716220),(2, 1, -25723883192222),(1, 1, -25723883192222),(0, 1, -25729018859278)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,11,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨15,9,[]⟩,⟨31,18,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,2,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,1,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10636

namespace NOTTKernel.R10636
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10636

namespace NOTTKernel.R10636
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10636

namespace NOTTKernel.R10636
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10636

namespace NOTTKernel.R10636
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10636

namespace NOTTKernel.R10636
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10636

namespace NOTTKernel.R10636
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,47,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10636
