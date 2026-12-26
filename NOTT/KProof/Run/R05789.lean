import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014079887521,[],[[32980109867310000,7,4,5],[335099450663500000,4,5,6],[3350994506635000000,27,8688],[17599859400000000,1,0],[17599859400000000,1,1],[17599859400000000,1,2],[17599859400000000,1,3],[17599859400000000,1,4],[17599859400000000,1,5],[17599859400000000,1,6],[17599859400000000,1,7]]⟩
def wire : List Int := (([8,6,-26794014300667,21,0,0,0,3365074394152,-20105967039810,0,1,1,0,3363314408212,-20105967039810,1,0,1759985940,2,1,1,3363314408212,0,1,0,1759985940,3,2,1,3361554422272,0,2,2,3519971880,1,3519971880,5,2,1,3361554422272,-20105967039810,1,1,3519971880,7,3,1,4423467467168] ++ [0,2,5,-3185739134688,3,-3185739134688,9,2,1,3361554422272,-20105967039810,1,1,3519971880,11,3,1,3359794436332,0,2,9,5279957820,3,5279957820,13,3,1,3359794436332,-20105967039810,2,9,5279957820,5,5279957820,15,4,1,4665659881312,0,3,13,-5223461779920,11,-5223461779920,7,-968769656576,23,4]) ++ ([1,303975863746,0,1,7,16477966413688,31,5,1,546168277890,0,2,23,-1210962070720,15,20597458017110,39,4,1,4124771561241,0,1,7,1194783623708,47,5,1,4366963975385,0,2,39,-1210962070720,15,1493479529635,55,5,1,5279957819,0,2,39,20597458017110,23,1493479529635,63,6,1,247472371963] ++ ([0,3,55,-1453154484864,47,24716949620532,31,1792175435562,79,5,1,7770942001924,0,1,15,-15526410603060,95,6,1,3651450398502,0,2,79,24716949620532,31,-18631692723672,111,6,1,7472246095997,0,2,79,1792175435562,47,-18631692723672,127,7,1,3352754492575,0,3,111,28836441223954,95,2090871341489,63,-21736974844284] ++ [255,8,1,0,0,1,127,26822035940600])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,255],21,255,-26794014300667,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3365074394152,-20105967039810,18422893377907,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,255]⟩] [⟨1,3363314408212,-20105967039810,18421133391967,[(0, 1759985940)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,3363314408212,0,18421133391967,[(0, 1759985940)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,255]⟩] [⟨3,3361554422272,0,18417613420087,[(2, 3519971880),(1, 3519971880)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3361554422272,-20105967039810,18417613420087,[(1, 3519971880)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4423467467168,0,21603352554775,[(5, -3185739134688),(3, -3185739134688)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3361554422272,-20105967039810,22256512726888,[(1, 3519971880)],[9,11,13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3359794436332,0,22251232769068,[(9, 5279957820),(3, 5279957820)],[11,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3359794436332,-20105967039810,22251232769068,[(9, 5279957820),(5, 5279957820)],[13,15,31,47,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4665659881312,0,27474694548988,[(13, -5223461779920),(11, -5223461779920),(7, -968769656576)],[15,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,303975863746,0,5125386141087,[(7, 16477966413688)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,546168277890,0,6877236531878,[(23, -1210962070720),(15, 20597458017110)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,4124771561241,0,24229364628562,[(7, 1194783623708)],[39,47,55,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4366963975385,0,29802010716848,[(39, -1210962070720),(15, 1493479529635)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,5279957819,0,3631906611452,[(39, 20597458017110),(23, 1493479529635)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,247472371963,0,5085061096316,[(55, -1453154484864),(47, 24716949620532),(31, 1792175435562)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,7770942001924,0,53629856902621,[(15, -15526410603060)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,3651450398502,0,28912907282089,[(79, 24716949620532),(31, -18631692723672)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,7472246095997,0,55658477164554,[(79, 1792175435562),(47, -18631692723672)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,3352754492575,0,26822035940600,[(111, 28836441223954),(95, 2090871341489),(63, -21736974844284)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(127, 26822035940600)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(20, 66, 93397289687964),(19, 66, -1676857082391636),(18, 19, -898575241291073),(17, 19, -516495671541573),(16, 8, -377075595051548),(15, 28, -240769812662455),(14, 6, -60555778112787),(13, 11, -330888429763629),(12, 3, -86339069561481),(11, 11, -132207053493889),(10, 3, -40489521191541),(9, 8, -252864310227068),(8, 2, -93778842849674),(7, 3, -80350363155081),(6, 1, -46894701382657),(5, 3, -89923420432605),(4, 1, -46894701382657),(3, 2, -53577468685694),(2, 1, -26792254314727),(1, 1, -46898221354537),(0, 1, -46899981340477)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,34,[]⟩,⟨3,27,[]⟩]
def batchB002 : List Choice := [⟨5,79,[]⟩]
def batchB003 : List Choice := [⟨7,22,[]⟩,⟨9,30,[]⟩,⟨11,7,[]⟩,⟨13,10,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R05789

namespace NOTTKernel.R05789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05789

namespace NOTTKernel.R05789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05789

namespace NOTTKernel.R05789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05789

namespace NOTTKernel.R05789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05789

namespace NOTTKernel.R05789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05789

namespace NOTTKernel.R05789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05789

namespace NOTTKernel.R05789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05789

namespace NOTTKernel.R05789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB008))
end NOTTKernel.R05789

namespace NOTTKernel.R05789
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05789
