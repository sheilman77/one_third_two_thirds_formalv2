import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03551
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,31,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008435689152,[],[[517511147239200000,0,1,2],[194636884855400000,4,1,2],[93215083050000000,3,5,6,5],[1946368848554000000,27,8688],[10544611440000000,1,0],[10544611440000000,1,1],[10544611440000000,1,2],[10544611440000000,1,3],[10544611440000000,1,4],[10544611440000000,1,5],[10544611440000000,1,6],[10544611440000000,1,7]]⟩
def wire : List Int := (([8,6,-17517839751063,22,0,0,0,2096500189878,-11678213091324,0,1,1,0,2237141380909,-11678213091324,1,0,-140641191031,2,1,1,7381228006,0,1,0,2089118961872,3,2,1,148022419037,0,2,2,-281282382062,1,4178237923744,5,2,1,4040760116145,-11678213091324,1,1,1567874001920,7,3,1,2038331181510] ++ [0,2,5,6007286803905,3,-5670926287419,9,2,1,2236086919765,-11678213091324,1,1,2108922288,11,3,1,146967957893,0,2,9,6267356885616,3,3163383432,13,3,1,4039705655001,-11678213091324,2,9,-235744733316,5,3163383432,15,4,1,2037276720366,0,3,13,8009715738540,11,-7561235049892,7,4217844576,21,3]) ++ ([1,4039705655001,-11678213091324,1,5,3163383432,23,4,1,2037276720366,0,2,21,8009715738540,7,4217844576,29,4,1,4038651193857,-11678213091324,2,21,4217844576,13,4217844576,31,5,1,2036222259222,0,3,29,10012144673175,23,5272305720,15,5272305720,39,4,1,1018435862630,0,1,7,4079581275520,47,5] ++ ([1,1017381401486,0,2,39,5272305720,15,5099476594400,55,5,1,1017381401486,0,2,39,5272305720,23,5099476594400,63,6,1,1016326940342,0,3,55,6326766864,47,6326766864,31,6119371913280,95,6,1,2967318628578,0,1,31,-5586578216136,127,7,1,1947423309698,0,2,95,7139267232160,63,-6517674585492] ++ [223,7,1,1019895318880,0,1,95,13631963167886,255,8,1,0,0,2,223,8159162551040,127,15579386477584])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,223,255],22,255,-17517839751063,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2096500189878,-11678213091324,8417280166706,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,223,255]⟩] [⟨1,2237141380909,-11678213091324,10787681510640,[(0, -140641191031)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,7381228006,0,6328161204834,[(0, 2089118961872)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩] (HAppend.hAppend [⟨3,148022419037,0,6609443586896,[(2, -281282382062),(1, 4178237923744)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4040760116145,-11678213091324,19160179044101,[(1, 1567874001920)],[5,7,13,15,21,23,29,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2038331181510,0,13152892240196,[(5, 6007286803905),(3, -5670926287419)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2236086919765,-11678213091324,12873637089080,[(1, 2108922288)],[9,11,13,15,29,31,47,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,146967957893,0,6606280203464,[(9, 6267356885616),(3, 3163383432)],[11,15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4039705655001,-11678213091324,22177230991896,[(9, -235744733316),(5, 3163383432)],[13,15,29,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2037276720366,0,14167515253356,[(13, 8009715738540),(11, -7561235049892),(7, 4217844576)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨10,4039705655001,-11678213091324,22177230991896,[(5, 3163383432)],[21,23,29,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,2037276720366,0,14167515253356,[(21, 8009715738540),(7, 4217844576)],[23,31,55,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,4038651193857,-11678213091324,25193228478547,[(21, 4217844576),(13, 4217844576)],[29,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,2036222259222,0,15181083805372,[(29, 10012144673175),(23, 5272305720),(15, 5272305720)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,1018435862630,0,9073310964676,[(7, 4079581275520)],[39,47,55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,1017381401486,0,9068038658956,[(39, 5272305720),(15, 5099476594400)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1017381401486,0,9068038658956,[(39, 5272305720),(23, 5099476594400)],[55,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1016326940342,0,9061711892092,[(55, 6326766864),(47, 6326766864),(31, 6119371913280)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,2967318628578,0,21791125718926,[(31, -5586578216136)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1947423309698,0,15579386477584,[(95, 7139267232160),(63, -6517674585492)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,1019895318880,0,8159162551040,[(95, 13631963167886)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 8159162551040),(127, 15579386477584)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,223]⟩
def initial : Sparse.Cells := [(21, 63, 53598246406219),(20, 15, -89773901460018),(19, 48, -726825841323395),(18, 15, -294253348978308),(17, 33, -324578239506251),(16, 7, -76643444964574),(15, 11, -129384579308161),(14, 3, -38376675074150),(13, 15, -210454675736268),(12, 3, -85088989606850),(11, 4, -58680493185184),(10, 1, -27765656648066),(9, 8, -131819533906371),(8, 2, -57335986492512),(7, 3, -40572934556929),(6, 1, -29334585111130),(5, 3, -50615418900710),(4, 1, -27768820031498),(3, 2, -29190246189603),(2, 1, -15428720789191),(1, 1, -29336694033418),(0, 1, -29196052842387)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,75,[]⟩]
def batchB001 : List Choice := [⟨3,27,[]⟩,⟨5,12,[]⟩,⟨7,6,[]⟩,⟨9,16,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨21,3,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def batchB018 : List Choice := [⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB018))⟩
end NOTTKernel.R03551

namespace NOTTKernel.R03551
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03551

namespace NOTTKernel.R03551
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03551

namespace NOTTKernel.R03551
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03551

namespace NOTTKernel.R03551
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03551

namespace NOTTKernel.R03551
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03551

namespace NOTTKernel.R03551
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03551

namespace NOTTKernel.R03551
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB018))
end NOTTKernel.R03551

namespace NOTTKernel.R03551
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,31,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03551
