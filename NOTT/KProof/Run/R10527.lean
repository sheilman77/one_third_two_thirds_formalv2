import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005628926528,[],[[166416076256900000,0,5,6],[76591552019550000,2,1,2],[19450842094210000,7,4,5],[181309117209300000,4,5,6],[15140017751350000,7,6,7],[153183104039100000,6,7],[7036158160000000,1,0],[7036158160000000,1,1],[7036158160000000,1,2],[7036158160000000,1,3],[7036158160000000,1,4],[7036158160000000,1,5],[7036158160000000,1,6],[7036158160000000,1,7]]⟩
def wire : List Int := (([8,7,-11870097623022,22,0,0,0,1537459966916,0,0,1,1,0,1536756351100,0,1,0,703615816,2,1,0,4925310709,0,1,0,1532534656207,3,2,1,4221694893,0,2,2,1407231632,1,3065069312414,5,2,1,3586649203642,0,1,1,-4099785705084,7,3,1,2669558265015] ++ [0,2,5,2751272815881,3,-7996009710366,15,4,1,2668854649199,0,1,7,2814463264,31,5,1,371609181040,0,1,15,11486227340795,39,4,1,2668854649199,0,1,7,2814463264,47,5,1,2668151033383,0,2,39,3518079080,15,3518079080,63,6,1,370905565224,0,2,47,13783472808954]) ++ ([31,4221694896,95,6,1,161696783644,0,1,31,2923635146945,127,7,1,160993167828,0,2,95,4925310712,63,1469386781772,133,3,1,3425656035814,0,1,5,482979503484,135,4,1,2508565097187,0,2,133,3668363754508,7,643972671312,143,5,1,2507861481371,0,2,135,3518079080,15,804965839140] ++ ([159,6,1,210616013212,0,2,143,13783472808954,31,965959006968,167,5,1,2507861481371,0,2,135,3518079080,39,804965839140,175,6,1,2507157865555,0,3,167,4221694896,143,4221694896,47,965959006968,191,7,1,209912397396,0,3,175,16080718277113,159,4925310712,63,1126952174796,223,7,1,703615816] ++ [0,2,159,3133547544341,95,1126952174796,255,8,1,0,0,3,223,5628926528,191,1679299179168,127,1287945342624])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,133,135,143,159,167,175,191,223,255],22,255,-11870097623022,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1537459966916,0,7677157478380,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,133,135,143,159,167,175,191,223,255]⟩] [⟨1,1536756351100,0,9208284902955,[(0, 703615816)],[1,3,5,7,15,31,39,47,63,95,127,133,135,143,159,167,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,4925310709,0,6144622822173,[(0, 1532534656207)],[2,3,7,15,31,39,47,63,95,127,135,143,159,167,175,191,223,255]⟩] (HAppend.hAppend [⟨3,4221694893,0,6143215590541,[(2, 1407231632),(1, 3065069312414)],[3,7,15,31,39,47,63,95,127,135,143,159,167,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3586649203642,0,16890498116788,[(1, -4099785705084)],[5,7,15,31,39,47,63,95,127,133,135,143,159,167,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2669558265015,0,14139225300907,[(5, 2751272815881),(3, -7996009710366)],[7,15,31,39,47,63,95,127,135,143,159,167,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,2668854649199,0,14136410837643,[(7, 2814463264)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,371609181040,0,2650183496848,[(15, 11486227340795)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,2668854649199,0,16544323012430,[(7, 2814463264)],[39,47,63,127,167,175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2668151033383,0,16540804933350,[(39, 3518079080),(15, 3518079080)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,370905565224,0,2757332124396,[(47, 13783472808954),(31, 4221694896)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,161696783644,0,1132581101324,[(31, 2923635146945)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,160993167828,0,1287945342624,[(95, 4925310712),(63, 1469386781772)],[127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨13,3425656035814,0,19139579132422,[(5, 482979503484)],[133,135,143,159,167,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,2508565097187,0,15471215377914,[(133, 3668363754508),(7, 643972671312)],[135,143,159,167,175,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,2507861481371,0,15467697298834,[(135, 3518079080),(15, 804965839140)],[143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,210616013212,0,1684224489880,[(143, 13783472808954),(31, 965959006968)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,2507861481371,0,17764239151177,[(135, 3518079080),(39, 804965839140)],[167,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,2507157865555,0,17760017456281,[(167, 4221694896),(143, 4221694896),(47, 965959006968)],[175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,209912397396,0,1679299179168,[(175, 16080718277113),(159, 4925310712),(63, 1126952174796)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,703615816,0,5628926528,[(159, 3133547544341),(95, 1126952174796)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 5628926528),(191, 1679299179168),(127, 1287945342624)],[255]⟩]))))))).toArray,[3,5,7,15,31,39,47,63,95,127,133,135,143,159,167,175,191,223]⟩
def initial : Sparse.Cells := [(21, 64, 58485593623954),(20, 13, 10953542711275),(19, 39, -13783420668510),(18, 20, -299106597891940),(17, 7, -104149318711062),(16, 10, -18650413362419),(15, 7, -104149318711062),(14, 4, -58236325187478),(13, 1, -15486200208806),(12, 12, -19705716562715),(11, 3, -5112375894104),(10, 9, -27832597636695),(9, 6, -96662818240168),(8, 3, -48341963357324),(7, 3, -13883281334939),(6, 3, -48341963357324),(5, 3, -48350406747116),(4, 1, -15969179712290),(3, 2, -19140480429975),(2, 1, -10337562966815),(1, 1, -11869394007206),(0, 1, -11870097623022)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,3,[]⟩,⟨15,2,[]⟩,⟨31,10,[5,8]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨95,6,[1,2,5]⟩,⟨127,2,[1]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10527

namespace NOTTKernel.R10527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10527

namespace NOTTKernel.R10527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10527

namespace NOTTKernel.R10527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10527

namespace NOTTKernel.R10527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10527

namespace NOTTKernel.R10527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10527

namespace NOTTKernel.R10527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10527
