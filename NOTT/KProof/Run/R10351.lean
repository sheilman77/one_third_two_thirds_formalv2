import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10351
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,23,47,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009691167726,[],[[145379291353300000,0,6,7],[28487356954890000,7,3,4],[142436784774450000,2,6,7],[14243678477445000000,32,8,200,1849,9245,3],[10767964140000000,1,0],[10767964140000000,1,1],[10767964140000000,1,2],[10767964140000000,1,3],[10767964140000000,1,4],[10767964140000000,1,5],[10767964140000000,1,6],[10767964140000000,1,7],[10767964140000000,1,8]]⟩
def wire : List Int := (([9,7,-24040859559830,20,0,0,0,2858426863214,0,0,1,1,0,2857350066800,0,1,0,1076796414,2,1,0,2857350066800,0,1,0,1076796414,3,2,1,2856273270386,0,2,2,2153592828,1,2153592828,5,2,1,2856273270386,0,1,1,2153592828,7,3,1,3563249731086] ++ [0,2,5,-2120929382100,3,-2120929382100,15,4,1,5383982070,0,1,7,14231462996064,23,4,1,6410908630161,0,1,7,-11390635596300,31,5,1,2853042881145,0,2,23,17789328745080,15,-14238294495375,47,5,1,4307185656,0,1,15,5383982070,63,6,1,2851966084731,0,2,47,-17085953394450]) ++ ([31,6460778484,87,5,1,3561096138258,0,1,23,14249062459515,95,6,1,3230389242,0,2,87,21347194494096,31,17098874951418,127,7,1,2153592828,0,2,95,7537574898,63,19948687443321,175,6,1,2851966084731,0,1,47,-15632160480917,191,7,1,5699624983806,0,2,175,-19933612293525,63,-18479819379992] ++ [255,8,1,2849812491903,0,2,191,22798499935224,127,-22781271192600,431,7,1,2153592828,0,1,175,19948687443321,447,8,1,2849812491903,0,2,431,-22781271192600,191,22798499935224,511,9,1,0,0,2,447,25648312427127,255,25648312427127]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,431,447,511],20,511,-24040859559830,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2858426863214,0,17848923268674,[],[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩] [⟨1,2857350066800,0,17847846472260,[(0, 1076796414)],[1,3,5,7,15,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend [⟨2,2857350066800,0,17847846472260,[(0, 1076796414)],[2,3,7,15,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩] [⟨3,2856273270386,0,17845692879432,[(2, 2153592828),(1, 2153592828)],[3,7,15,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2856273270386,0,17845692879432,[(1, 2153592828)],[5,7,15,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3563249731086,0,19966622261532,[(5, -2120929382100),(3, -2120929382100)],[7,15,23,31,47,63,87,95,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5383982070,0,5735159265468,[(7, 14231462996064)],[15,31,47,63,95,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,6410908630161,0,37762782505923,[(7, -11390635596300)],[23,31,63,87,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2853042881145,0,19973453760843,[(23, 17789328745080),(15, -14238294495375)],[31,63,95,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,4307185656,0,5729775283398,[(15, 5383982070)],[47,63,127,175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,2851966084731,0,22815728677848,[(47, -17085953394450),(31, 6460778484)],[63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨11,3561096138258,0,24221773303521,[(23, 14249062459515)],[87,95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,3230389242,0,2874578809425,[(87, 21347194494096),(31, 17098874951418)],[95,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,2153592828,0,2867041234527,[(95, 7537574898),(63, 19948687443321)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨14,2851966084731,0,22815728677848,[(47, -15632160480917)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5699624983806,0,48446812362351,[(175, -19933612293525),(63, -18479819379992)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,2849812491903,0,25648312427127,[(191, 22798499935224),(127, -22781271192600)],[255,511]⟩] (List.replicate 175 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2153592828,0,2867041234527,[(175, 19948687443321)],[431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,2849812491903,0,25648312427127,[(431, -22781271192600),(191, 22798499935224)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 25648312427127),(255, 25648312427127)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,87,95,127,175,191,255,431,447]⟩
def initial : Sparse.Cells := [(19, 45, 46838860958349),(18, 15, -351118192262307),(17, 3, -22815553836450),(16, 30, -756217006000059),(15, 12, -533540824070745),(14, 3, -82661616166413),(13, 18, -86195299685202),(12, 9, -41041328245344),(11, 3, -69900395068419),(10, 9, -224759996603829),(9, 3, -35765134723662),(8, 6, -137775766367721),(7, 3, -112647582446964),(6, 3, -35781286669872),(5, 3, -78475675658064),(4, 1, -24037629170588),(3, 2, -48075258341176),(2, 1, -24039782763416),(1, 1, -24039782763416),(0, 1, -24040859559830)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,26,[]⟩,⟨5,26,[]⟩,⟨7,19,[]⟩]
def batchB003 : List Choice := [⟨15,32,[]⟩,⟨23,0,[]⟩,⟨31,6,[]⟩,⟨47,10,[]⟩,⟨63,2,[]⟩,⟨87,5,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨175,2,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨431,1,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R10351

namespace NOTTKernel.R10351
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10351

namespace NOTTKernel.R10351
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10351

namespace NOTTKernel.R10351
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10351

namespace NOTTKernel.R10351
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10351

namespace NOTTKernel.R10351
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10351

namespace NOTTKernel.R10351
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R10351

namespace NOTTKernel.R10351
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,23,47,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10351
