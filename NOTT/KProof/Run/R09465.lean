import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09465
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,15,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070808398074,[],[[5388138005100000,7,6,7],[2388070585195000000000,5,7,8],[4461186199490000,28,5,7,5],[26119294148050000000,32,8,100,953,9530,5],[78675997860000000,1,0],[78675997860000000,1,1],[78675997860000000,1,2],[78675997860000000,1,3],[78675997860000000,1,4],[78675997860000000,1,5],[78675997860000000,1,6],[78675997860000000,1,7],[78675997860000000,1,8]]⟩
def wire : List Int := (([9,7,-19074788239450,23,0,0,0,2682737812878,0,0,1,1,0,2674870213092,0,1,0,7867599786,2,1,0,2674870213092,0,1,0,7867599786,3,2,1,2667002613306,0,2,2,15735199572,1,15735199572,5,2,1,2667002613306,0,1,1,15735199572,7,3,1,2659135013520] ++ [0,2,5,23602799358,3,23602799358,11,3,1,2659135013520,0,1,3,23602799358,15,4,1,5173260169046,0,2,11,-10056500622104,7,-10056500622104,21,3,1,2659135013520,0,1,5,23602799358,23,4,1,2651267413734,0,2,21,31470399144,7,31470399144,31,5,1,5165392569260,0,2]) ++ ([23,-12570625777630,15,39337998930,47,5,1,704206369770,0,1,15,22345268996380,63,6,1,696338769984,0,2,47,47205598716,31,26814322795656,95,6,1,4484788998848,0,1,31,4083621422472,127,7,1,15735199572,0,2,95,31283376594932,63,4764224992884,143,5,1,5389251398870,0,1,15,-1079956149120] ++ ([159,6,1,5381383799084,0,2,143,47205598716,31,-1295947378944,175,6,1,920197599594,0,2,143,26814322795656,47,-1295947378944,191,7,1,912329999808,0,3,175,55073198502,159,31283376594932,63,-1511938608768,223,7,1,4700780228672,0,2,159,4764224992884,95,-1511938608768,255,8,1,231726429396,0,3] ++ [223,35752430394208,191,5444828563296,127,-1727929838592,479,8,1,4469053799276,0,1,223,1853811435168,511,9,1,0,0,2,479,40221484193484,255,2085537864564])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,479,511],23,511,-19074788239450,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2682737812878,0,17505012590564,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] [⟨1,2674870213092,0,17497144990778,[(0, 7867599786)],[1,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,2674870213092,0,17497144990778,[(0, 7867599786)],[2,3,7,11,15,23,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend [⟨3,2667002613306,0,17481409791206,[(2, 15735199572),(1, 15735199572)],[3,7,11,15,23,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2667002613306,0,17481409791206,[(1, 15735199572)],[5,7,15,21,23,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2659135013520,0,17457806991848,[(5, 23602799358),(3, 23602799358)],[7,15,23,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2659135013520,0,17457806991848,[(3, 23602799358)],[11,15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5173260169046,0,27514307613952,[(11, -10056500622104),(7, -10056500622104)],[15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2659135013520,0,19397000436026,[(5, 23602799358)],[21,23,31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2651267413734,0,19365530036882,[(21, 31470399144),(7, 31470399144)],[23,31,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5165392569260,0,31936155814512,[(23, -12570625777630),(15, 39337998930)],[31,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,704206369770,0,5169038617572,[(15, 22345268996380)],[47,63,127,175,191,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,696338769984,0,5121833018856,[(47, 47205598716),(31, 26814322795656)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,4484788998848,0,31640984620904,[(31, 4083621422472)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,15735199572,0,357608025972,[(95, 31283376594932),(63, 4764224992884)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5389251398870,0,34399762422018,[(15, -1079956149120)],[143,159,175,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,5381383799084,0,38813743022792,[(143, 47205598716),(31, -1295947378944)],[159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,920197599594,0,7585439626362,[(143, 26814322795656),(47, -1295947378944)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,912329999808,0,7530366427860,[(175, 55073198502),(159, 31283376594932),(63, -1511938608768)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,4700780228672,0,37837968258772,[(159, 4764224992884),(95, -1511938608768)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,231726429396,0,2085537864564,[(223, 35752430394208),(191, 5444828563296),(127, -1727929838592)],[255,511]⟩] (List.replicate 223 (default : Site)))) (HAppend.hAppend [⟨21,4469053799276,0,40221484193484,[(223, 1853811435168)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(479, 40221484193484),(255, 2085537864564)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,479]⟩
def initial : Sparse.Cells := [(22, 107, 814576383296930),(21, 23, -572747094036970),(20, 84, 287044160260392),(19, 23, -615384757045834),(18, 38, -136929717964556),(17, 10, -56922391308520),(16, 14, -433738373873126),(15, 5, -150820197059790),(14, 23, 49891637086366),(13, 9, -234738085594172),(12, 14, -63619816574226),(11, 5, -33694071332290),(10, 9, -271490678396420),(9, 4, -75984448966360),(8, 1, -19027582640734),(7, 5, -145420416314190),(6, 2, -38055165281468),(5, 3, -57082747922202),(4, 1, -19051185440092),(3, 2, -38102370880184),(2, 1, -19066920639664),(1, 1, -19066920639664),(0, 1, -19074788239450)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09465

namespace NOTTKernel.R09465
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09465

namespace NOTTKernel.R09465
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09465

namespace NOTTKernel.R09465
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09465

namespace NOTTKernel.R09465
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09465

namespace NOTTKernel.R09465
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09465

namespace NOTTKernel.R09465
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,15,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09465
