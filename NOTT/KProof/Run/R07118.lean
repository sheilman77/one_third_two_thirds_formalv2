import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,7,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10094975605064,[],[[50000000000000000,7,5,6],[1566715412104000000000,5,6,7],[171664229394800000000,25,7,20,173],[118719506330000000,1,0],[118719506330000000,1,1],[118719506330000000,1,2],[118719506330000000,1,3],[118719506330000000,1,4],[118719506330000000,1,5],[118719506330000000,1,6],[118719506330000000,1,7]]⟩
def wire : List Int := (([8,1,-28588718741071,21,0,0,0,3528260192960,0,0,1,1,1,3516388242327,0,1,0,11871950633,2,1,1,3516388242327,0,1,0,11871950633,3,2,1,3504516291694,0,2,2,23743901266,1,23743901266,5,2,1,3504516291694,0,1,1,23743901266,7,3,1,6302109753165] ++ [0,2,5,-8392780384413,3,-8392780384413,11,3,1,3492644341061,0,1,3,35615851899,15,4,1,6290237802532,0,2,11,-11190373845884,7,47487802532,21,3,1,3492644341061,0,1,5,35615851899,23,4,1,6290237802532,0,2,21,-11190373845884,7,47487802532,31,5,1,6278365851899,0,2]) ++ ([23,59359753165,15,59359753165,47,5,1,35615851899,0,1,15,31273109753165,63,6,1,23743901266,0,2,47,71231703798,31,37527731703798,71,4,1,8156806978324,0,1,7,-7418788900636,79,5,1,8144935027691,0,2,71,59359753165,15,-9273486125795,87,5,1,8144935027691,0,2,71,59359753165] ++ ([23,-9273486125795,95,6,1,8133063077058,0,3,87,71231703798,79,71231703798,31,-11128183350954,111,6,1,1890313077058,0,2,79,37527731703798,47,-11128183350954,127,7,1,1878441126425,0,3,111,83103654431,95,43782353654431,63,-12982880576113,223,7,1,6254621950633,0,1,95,13149087884975,255,8,1,0] ++ [0,2,223,50036975605064,127,15027529011400])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,223,255],21,255,-28588718741071,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3528260192960,0,22269847750164,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,223,255]⟩] [⟨1,3516388242327,0,22257975799531,[(0, 11871950633)],[1,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,3516388242327,0,22257975799531,[(0, 11871950633)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩] [⟨3,3504516291694,0,22234231898265,[(2, 23743901266),(1, 23743901266)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3504516291694,0,25043697310369,[(1, 23743901266)],[5,7,15,21,23,31,47,63,71,79,87,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6302109753165,0,33436477694782,[(5, -8392780384413),(3, -8392780384413)],[7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3492644341061,0,22198616046366,[(3, 35615851899)],[11,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6290237802532,0,33388989892250,[(11, -11190373845884),(7, 47487802532)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,3492644341061,0,28441366046366,[(5, 35615851899)],[21,23,31,63,87,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6290237802532,0,39631739892250,[(21, -11190373845884),(7, 47487802532)],[23,31,63,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6278365851899,0,39572380139085,[(23, 59359753165),(15, 59359753165)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,35615851899,0,2115880139085,[(15, 31273109753165)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,23743901266,0,2044648435287,[(47, 71231703798),(31, 37527731703798)],[63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,8156806978324,0,52697724122794,[(7, -7418788900636)],[71,79,87,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,8144935027691,0,52638364369629,[(71, 59359753165),(15, -9273486125795)],[79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,8144935027691,0,58881114369629,[(71, 59359753165),(23, -9273486125795)],[87,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,8133063077058,0,58809882665831,[(87, 71231703798),(79, 71231703798),(31, -11128183350954)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1890313077058,0,15110632665831,[(79, 37527731703798),(47, -11128183350954)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1878441126425,0,15027529011400,[(111, 83103654431),(95, 43782353654431),(63, -12982880576113)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨19,6254621950633,0,50036975605064,[(95, 13149087884975)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 50036975605064),(127, 15027529011400)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,223]⟩
def initial : Sparse.Cells := [(20, 75, 701043783756871),(19, 24, -813293988193800),(18, 51, -452953622152265),(17, 13, -158558698609650),(16, 24, -1128872097433200),(15, 7, -320412929062664),(14, 8, -369394276071616),(13, 3, -133094016522663),(12, 14, -35619333257780),(11, 5, -33745359413648),(10, 9, -339979717697304),(9, 4, -150403047296316),(8, 1, -28517487037273),(7, 5, -190110908179473),(6, 2, -57034974074546),(5, 3, -110837649820755),(4, 1, -28553102889172),(3, 2, -57106205778344),(2, 1, -28576846790438),(1, 1, -28576846790438),(0, 1, -28588718741071)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,9,[]⟩,⟨2,8,[]⟩,⟨3,7,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07118

namespace NOTTKernel.R07118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07118

namespace NOTTKernel.R07118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07118

namespace NOTTKernel.R07118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07118

namespace NOTTKernel.R07118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07118

namespace NOTTKernel.R07118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07118

namespace NOTTKernel.R07118
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,7,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07118
