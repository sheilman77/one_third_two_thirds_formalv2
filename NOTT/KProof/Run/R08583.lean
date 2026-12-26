import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,7,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041289484680,[],[[265008713053200000,4,5,6],[30891996979950000000,1,7],[1818570785543000000000,5,6,7],[2447303571515000,28,4,6,5],[51611855850000000,1,0],[51611855850000000,1,1],[51611855850000000,1,2],[51611855850000000,1,3],[51611855850000000,1,4],[51611855850000000,1,5],[51611855850000000,1,6]]⟩
def wire : List Int := (([8,7,-24738347527671,24,0,0,0,3125327997088,0,0,1,1,0,3120166811503,0,1,0,5161185585,2,1,0,3120166811503,0,1,0,5161185585,3,2,1,3115005625918,0,2,2,10322371170,1,10322371170,5,2,1,3115005625918,0,1,1,10322371170,7,3,1,5121341568979] ++ [0,2,5,-6019007829183,3,-6019007829183,11,3,1,3302770783436,0,1,3,-563295472554,15,4,1,5309106726497,0,2,11,-8025343772244,7,-751060630072,21,3,1,662540868818,0,1,5,7357394271300,23,4,1,2668876811879,0,2,21,-8025343772244,7,9809859028400,31,5,1,2856641969397,0,2]) ++ ([23,-938825787590,15,12262323785500,43,4,1,454596124217,0,1,11,11392698636876,47,5,1,2460932067278,0,2,43,-10031679715305,15,14240873296095,63,6,1,8467310178,0,2,47,14714788542600,31,17089047955314,71,4,1,6383503171253,0,1,7,-5048646409096,79,5,1,6571268328771,0,2,71,-938825787590] ++ ([15,-6310808011370,87,5,1,3931038414153,0,2,71,12262323785500,23,-6310808011370,95,6,1,4118803571671,0,3,87,-1126590945108,79,14714788542600,31,-7572969613644,111,6,1,3723093669552,0,2,79,17089047955314,47,-7572969613644,127,7,1,1270628912452,0,3,111,17167253299700,95,19937222614533,63,-8835131215918,207,6] ++ [1,5300639416319,0,1,79,7623773474712,223,7,1,2848174659219,0,2,207,17167253299700,95,8894402387164,239,7,1,2452464757100,0,2,207,19937222614533,111,8894402387164,255,8,1,0,0,3,239,19619718056800,223,22785397273752,127,10165031299616])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,207,223,239,255],24,255,-24738347527671,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3125327997088,0,16827656307233,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,207,223,239,255]⟩] [⟨1,3120166811503,0,16822495121648,[(0, 5161185585)],[1,3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,3120166811503,0,16852734446485,[(0, 5161185585)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,3115005625918,0,16842412075315,[(2, 10322371170),(1, 10322371170)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3115005625918,0,16812172750478,[(1, 10322371170)],[5,7,15,21,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5121341568979,0,27289981279822,[(5, -6019007829183),(3, -6019007829183)],[7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,3302770783436,0,17405707547869,[(3, -563295472554)],[11,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5309106726497,0,30285561922393,[(11, -8025343772244),(7, -751060630072)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,662540868818,0,9454778479178,[(5, 7357394271300)],[21,23,31,63,87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2668876811879,0,17480122251422,[(21, -8025343772244),(7, 9809859028400)],[23,31,63,87,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2856641969397,0,18418948039012,[(23, -938825787590),(15, 12262323785500)],[31,63,95,127,223,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨11,454596124217,0,6013008910993,[(11, 11392698636876)],[43,47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2460932067278,0,16044688626298,[(43, -10031679715305),(15, 14240873296095)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,8467310178,0,1329900083698,[(47, 14714788542600),(31, 17089047955314)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,6383503171253,0,41237986754541,[(7, -5048646409096)],[71,79,87,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,6571268328771,0,44421332554630,[(71, -938825787590),(15, -6310808011370)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3931038414153,0,28975662969041,[(71, 12262323785500),(23, -6310808011370)],[87,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4118803571671,0,30102253914149,[(87, -1126590945108),(79, 14714788542600),(31, -7572969613644)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,3723093669552,0,27332284599316,[(79, 17089047955314),(47, -7572969613644)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,1270628912452,0,10165031299616,[(111, 17167253299700),(95, 19937222614533),(63, -8835131215918)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨20,5300639416319,0,39556940671333,[(79, 7623773474712)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,2848174659219,0,22785397273752,[(207, 17167253299700),(95, 8894402387164)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,2452464757100,0,19619718056800,[(207, 19937222614533),(111, 8894402387164)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 19619718056800),(223, 22785397273752),(127, 10165031299616)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(23, 110, 433827139965144),(22, 23, -305829868955132),(21, 32, -527965441684092),(20, 8, -241853687971450),(19, 55, -471840498940976),(18, 15, -356889997707406),(17, 24, -636915437402178),(16, 7, -184014667103522),(15, 8, -302843875769146),(14, 3, -107371554627585),(13, 16, -72675106620996),(12, 7, -137747718285264),(11, 2, -27786921613188),(10, 9, -191732339731758),(9, 4, -88186851786957),(8, 1, -17365469699616),(7, 5, -161101803721941),(6, 2, -50572318886940),(5, 3, -92225615400297),(4, 1, -24722863970916),(3, 2, -49445727941832),(2, 1, -24733186342086),(1, 1, -24733186342086),(0, 1, -24738347527671)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,14,[]⟩,⟨5,10,[]⟩,⟨7,6,[]⟩,⟨11,8,[]⟩,⟨15,4,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,8,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08583

namespace NOTTKernel.R08583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08583

namespace NOTTKernel.R08583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08583

namespace NOTTKernel.R08583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08583

namespace NOTTKernel.R08583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08583

namespace NOTTKernel.R08583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08583

namespace NOTTKernel.R08583
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,7,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08583
