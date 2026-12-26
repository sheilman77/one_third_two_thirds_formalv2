import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,31,159],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037668172023,[],[[30584757135100000,3,3,4,3],[455151120467500000,4,6,7],[462833046421000,12,5,7],[233990408877650000000,26,8,20,177],[41853524470000000,1,0],[41853524470000000,1,1],[41853524470000000,1,2],[41853524470000000,1,3],[41853524470000000,1,4],[41853524470000000,1,5],[41853524470000000,1,6],[41853524470000000,1,7],[41853524470000000,1,8]]⟩
def wire : List Int := (([9,4,-39119144985296,28,0,0,0,4717476349573,0,0,1,1,1,4741734821262,0,1,0,-24258471689,2,1,1,4713290997126,0,1,0,4185352447,3,2,1,4737549468815,0,2,2,-48516943378,1,8370704894,5,2,1,4737549468815,0,1,1,8370704894,7,3,1,4733364116368] ++ ([0,2,5,12556057341,3,12556057341,9,2,1,4403258073329,0,1,1,676953495866,11,3,1,4399072720882,0,2,9,12556057341,3,1015430243799,13,3,1,4399072720882,0,2,9,12556057341,5,1015430243799,15,4,1,4394887368435,0,3,13,16741409788,11,16741409788,7,1353906991732,23,4] ++ [1,5366376350973,0,1,7,-2532048938420,31,5,1,5359249618741,0,2,23,35633661160,15,-4821811251530,39,4,1,4266345717500,0,1,7,1868073595472,47,5,1,3927868969567,0,2,39,1692383739665,15,2335091994340,55,5,1,4899357952105,0,2,39,-3165061173025,23,2335091994340,63,6,1,4892231219873])) ++ ([0,3,55,42760393392,47,-5786173501836,31,2802110393208,87,5,1,479329778151,0,1,23,24435232864110,95,6,1,472203045919,0,2,87,42760393392,31,29322279436932,119,6,1,12311379283,0,2,87,2802110393208,55,29322279436932,127,7,1,5184647051,0,3,119,49887125624,95,3269128792076,63,34209326009754] ++ ([159,6,1,10038058501690,0,1,31,-28072853297694,191,7,1,9571040102822,0,2,159,3269128792076,63,-32751662180643,223,7,1,5151011928868,0,2,159,34209326009754,95,-32751662180643,255,8,1,4683993530000,0,3,223,3736147190944,191,39096372582576,127,-37430471063592,415,7,1,5354064971690,0,1,159,32787954710000] ++ [447,8,1,4887046572822,0,2,415,3736147190944,191,37471948240000,479,8,1,467018398868,0,2,415,39096372582576,223,37471948240000,511,9,1,0,0,3,479,4203165589812,447,43983419155398,255,42155941770000])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,415,447,479,511],28,511,-39119144985296,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4717476349573,0,29448876617340,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,4741734821262,0,29501578913165,[(0, -24258471689)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩] [⟨2,4713290997126,0,29444691264893,[(0, 4185352447)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,4737549468815,0,29493208208271,[(2, -48516943378),(1, 8370704894)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4737549468815,0,29493208208271,[(1, 8370704894)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4733364116368,0,29480652150930,[(5, 12556057341),(3, 12556057341)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4403258073329,0,32524365151015,[(1, 676953495866)],[9,11,13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4399072720882,0,32511809093674,[(9, 12556057341),(3, 1015430243799)],[11,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4399072720882,0,32511809093674,[(9, 12556057341),(5, 1015430243799)],[13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4394887368435,0,32495067683886,[(13, 16741409788),(11, 16741409788),(7, 1353906991732)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5366376350973,0,32012701089350,[(7, -2532048938420)],[23,31,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5359249618741,0,37316878935416,[(23, 35633661160),(15, -4821811251530)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4266345717500,0,30932576095939,[(7, 1868073595472)],[39,47,55,63,119,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3927868969567,0,33148623214326,[(39, 1692383739665),(15, 2335091994340)],[47,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,4899357952105,0,34097637268964,[(39, -3165061173025),(23, 2335091994340)],[55,63,119,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,4892231219873,0,38934796716162,[(55, 42760393392),(47, -5786173501836),(31, 2802110393208)],[63,127,191,255,447,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨16,479329778151,0,7577468225240,[(23, 24435232864110)],[87,95,119,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,472203045919,0,7994599498484,[(87, 42760393392),(31, 29322279436932)],[95,127,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,12311379283,0,4775357832032,[(87, 2802110393208),(55, 29322279436932)],[119,127,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,5184647051,0,4725470706408,[(119, 49887125624),(95, 3269128792076),(63, 34209326009754)],[127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,10038058501690,0,75884439839566,[(31, -28072853297694)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,9571040102822,0,81252314352576,[(159, 3269128792076),(63, -32751662180643)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,5151011928868,0,41675113829812,[(159, 34209326009754),(95, -32751662180643)],[223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,4683993530000,0,42155941770000,[(223, 3736147190944),(191, 39096372582576),(127, -37430471063592)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,5354064971690,0,43299538172388,[(159, 32787954710000)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,4887046572822,0,43983419155398,[(415, 3736147190944),(191, 37471948240000)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,467018398868,0,4203165589812,[(415, 39096372582576),(223, 37471948240000)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 4203165589812),(447, 43983419155398),(255, 42155941770000)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(27, 201, 819996970322937),(26, 36, -105325402277200),(25, 50, -1703954043209024),(24, 11, -416138979257858),(23, 115, -4569141806743971),(22, 25, -1056045227427678),(21, 39, -2790318664411550),(20, 11, -776806481067858),(19, 51, -431986101155615),(18, 9, -106619895711771),(17, 14, -197018061938112),(16, 3, -51686322131316),(15, 28, -1132426058998524),(14, 6, -239273581381671),(13, 11, -392579250989073),(12, 3, -111791653121970),(11, 11, -468005094793224),(10, 3, -124992020723646),(9, 8, -304545485040818),(8, 2, -76573496412070),(7, 3, -114721542744498),(6, 1, -38466449961119),(5, 3, -117395873908386),(4, 1, -39135032752091),(3, 2, -78298509328318),(2, 1, -39114959632849),(1, 1, -39143403456985),(0, 1, -39119144985296)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,34,[]⟩,⟨2,31,[]⟩]
def batchB002 : List Choice := [⟨3,30,[]⟩,⟨5,30,[]⟩,⟨7,28,[]⟩]
def batchB005 : List Choice := [⟨9,11,[]⟩,⟨11,9,[]⟩,⟨13,9,[]⟩,⟨15,8,[]⟩,⟨23,24,[]⟩,⟨31,6,[]⟩,⟨39,8,[]⟩,⟨47,3,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩]
def batchB015 : List Choice := [⟨87,20,[]⟩,⟨95,4,[]⟩,⟨119,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB005 batchB015))⟩
end NOTTKernel.R01152

namespace NOTTKernel.R01152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01152

namespace NOTTKernel.R01152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01152

namespace NOTTKernel.R01152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01152

namespace NOTTKernel.R01152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01152

namespace NOTTKernel.R01152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01152

namespace NOTTKernel.R01152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01152

namespace NOTTKernel.R01152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01152

namespace NOTTKernel.R01152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB005 passB015))
end NOTTKernel.R01152

namespace NOTTKernel.R01152
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,31,159],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01152
