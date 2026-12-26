import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07907
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042289038561,[],[[29438861467090000,7,4,5],[25579089341440000,7,5,6],[22491024595740000,7,6,7],[112455122978700000000,25,7,20,173],[52861298200000000,1,0],[52861298200000000,1,1],[52861298200000000,1,2],[52861298200000000,1,3],[52861298200000000,1,4],[52861298200000000,1,5],[52861298200000000,1,6],[52861298200000000,1,7]]⟩
def wire : List Int := (([8,1,-16651850493397,24,0,0,0,2291391498131,0,0,1,1,1,2286105368311,0,1,0,5286129820,2,1,1,2286105368311,0,1,0,5286129820,3,2,1,2839833654819,0,2,2,-1107456573016,1,-1107456573016,5,2,1,2280819238491,0,1,1,10572259640,7,3,1,2834547524999] ++ [0,2,5,-1661184859524,3,15858389460,15,4,1,4196732562526,0,1,7,-5448740150108,31,5,1,515857384233,0,1,15,18404375891465,47,5,1,3941655379690,0,1,15,1275385914180,63,6,1,260780201397,0,2,47,22085251069758,31,1530463097016,79,5,1,3941238490949,0,1,15,1277470357885]) ++ ([95,6,1,260363312656,0,2,79,22085251069758,31,1532964429462,111,6,1,3686161308113,0,2,79,1530463097016,47,1532964429462,127,7,1,5286129820,0,3,111,25766126248051,95,1785540279852,63,1788458501039,131,3,1,2834547524999,0,1,3,15858389460,135,4,1,2829261395179,0,2,131,21144519280] ++ ([7,21144519280,143,5,1,4191446432706,0,2,135,-6810925187635,15,26430649100,159,6,1,510571254413,0,2,143,22085251069758,31,31716778920,175,6,1,3936369249870,0,2,143,1530463097016,47,31716778920,191,7,1,255494071577,0,3,175,25766126248051,159,1785540279852,63,37002908740,207,6,1,3935952361129] ++ [0,2,143,1532964429462,79,31716778920,223,7,1,255077182836,0,3,207,25766126248051,159,1788458501039,95,37002908740,239,7,1,3680875178293,0,3,207,1785540279852,175,1788458501039,111,37002908740,255,8,1,0,0,4,239,29447001426344,223,2040617462688,191,2043952572616,127,42289038560])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,131,135,143,159,175,191,207,223,239,255],24,255,-16651850493397,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2291391498131,0,14671103019167,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,131,135,143,159,175,191,207,223,239,255]⟩] [⟨1,2286105368311,0,14665816889347,[(0, 5286129820)],[1,3,5,7,15,31,47,63,79,95,111,127,131,135,143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2286105368311,0,15224831305675,[(0, 5286129820)],[2,3,7,15,31,47,63,79,95,111,127,131,135,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨3,2839833654819,0,16332287878691,[(2, -1107456573016),(1, -1107456573016)],[3,7,15,31,47,63,79,95,111,127,131,135,143,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2280819238491,0,14655244629707,[(1, 10572259640)],[5,7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2834547524999,0,16316429489231,[(5, -1661184859524),(3, 15858389460)],[7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4196732562526,0,21765169639339,[(7, -5448740150108)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,515857384233,0,3360793747874,[(15, 18404375891465)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,3941655379690,0,23915998609357,[(15, 1275385914180)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,260780201397,0,1830747539599,[(47, 22085251069758),(31, 1530463097016)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,3941238490949,0,23913080388170,[(15, 1277470357885)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,260363312656,0,1827829318412,[(79, 22085251069758),(31, 1532964429462)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3686161308113,0,25808415286611,[(79, 1530463097016),(47, 1532964429462)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,5286129820,0,42289038560,[(111, 25766126248051),(95, 1785540279852),(63, 1788458501039)],[127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,2834547524999,0,19124546365130,[(3, 15858389460)],[131,135,143,159,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,2829261395179,0,19103401845850,[(131, 21144519280),(7, 21144519280)],[135,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4191446432706,0,25914327033485,[(135, -6810925187635),(15, 26430649100)],[143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,510571254413,0,3829075963727,[(143, 22085251069758),(31, 31716778920)],[159,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,3936369249870,0,27810078820667,[(143, 1530463097016),(47, 31716778920)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,255494071577,0,2043952572616,[(175, 25766126248051),(159, 1785540279852),(63, 37002908740)],[191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,3935952361129,0,27806743710739,[(143, 1532964429462),(79, 31716778920)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,255077182836,0,2040617462688,[(207, 25766126248051),(159, 1788458501039),(95, 37002908740)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,3680875178293,0,29447001426344,[(207, 1785540279852),(175, 1788458501039),(111, 37002908740)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 29447001426344),(223, 2040617462688),(191, 2043952572616),(127, 42289038560)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,79,95,111,127,131,135,143,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(23, 102, 422208866974596),(22, 28, -578216067001833),(21, 28, 14446986212228),(20, 11, -247167606716459),(19, 28, 14374864460035),(18, 11, -247193870707142),(17, 11, -31368596993351),(16, 8, -193239161054519),(15, 5, -89144104555593),(14, 2, -35476325094266),(13, 18, 31957879683942),(12, 6, -123390593620473),(11, 6, -10339259770392),(10, 3, -66287311434396),(9, 6, -10353017098845),(8, 3, -66293564765511),(7, 3, -14906594833656),(6, 3, -70119722508051),(5, 3, -53773502057727),(4, 1, -16635992103937),(3, 2, -35508041873186),(2, 1, -16646564363577),(1, 1, -16646564363577),(0, 1, -16651850493397)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,6,[1]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07907

namespace NOTTKernel.R07907
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07907

namespace NOTTKernel.R07907
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07907

namespace NOTTKernel.R07907
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07907

namespace NOTTKernel.R07907
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07907

namespace NOTTKernel.R07907
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07907

namespace NOTTKernel.R07907
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07907
