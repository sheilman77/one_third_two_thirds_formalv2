import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,3,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10099986582336,[],[[50000000000000000,7,5,6],[25124983227920000000,1,7],[2500000000000000000000,5,6,7],[124983227920000000,1,0],[124983227920000000,1,1],[124983227920000000,1,2],[124983227920000000,1,3],[124983227920000000,1,4],[124983227920000000,1,5],[124983227920000000,1,6]]⟩
def wire : List Int := (([8,7,-21278671382589,21,0,0,0,2599986582336,0,0,1,1,0,2587488259544,0,1,0,12498322792,2,1,0,2587488259544,0,1,0,12498322792,3,2,1,6317739936752,0,2,2,-7460503354416,1,-7460503354416,5,2,1,2574989936752,0,1,1,24996645584,7,3,1,6305241613960] ++ [0,2,5,-11190755031624,3,37494968376,15,4,1,6292743291168,0,1,7,49993291168,23,4,1,6292743291168,0,1,7,49993291168,31,5,1,6280244968376,0,2,23,62491613960,15,62491613960,47,5,1,37494968376,0,1,15,31276241613960,63,6,1,24996645584,0,2,47,74989936752]) ++ ([31,37531489936752,67,3,1,6305241613960,0,1,3,37494968376,71,4,1,6292743291168,0,2,67,49993291168,7,49993291168,79,5,1,6280244968376,0,2,71,62491613960,15,62491613960,87,5,1,6280244968376,0,2,71,62491613960,23,62491613960,95,6,1,6267746645584,0,3,87,74989936752] ++ ([79,74989936752,31,74989936752,111,6,1,24996645584,0,2,79,37531489936752,47,74989936752,127,7,1,12498322792,0,3,111,87488259544,95,43786738259544,63,87488259544,215,6,1,6267746645584,0,1,87,74989936752,223,7,1,6255248322792,0,2,215,87488259544,95,87488259544,255,8,1,0] ++ [0,2,223,50041986582336,127,99986582336])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,215,223,255],21,255,-21278671382589,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2599986582336,0,20435439620512,[],[0,1,2,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,215,223,255]⟩] [⟨1,2587488259544,0,20422941297720,[(0, 12498322792)],[1,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,2587488259544,0,24165691297720,[(0, 12498322792)],[2,3,7,15,23,31,47,63,67,71,79,87,95,111,127,215,223,255]⟩] [⟨3,6317739936752,0,31626194652136,[(2, -7460503354416),(1, -7460503354416)],[3,7,15,23,31,47,63,67,71,79,87,95,111,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2574989936752,0,20397944652136,[(1, 24996645584)],[5,7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6305241613960,0,31588699683760,[(5, -11190755031624),(3, 37494968376)],[7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6292743291168,0,31538706392592,[(7, 49993291168)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,6292743291168,0,37781456392592,[(7, 49993291168)],[23,31,63,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6280244968376,0,37718964778632,[(23, 62491613960),(15, 62491613960)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,37494968376,0,262464778632,[(15, 31276241613960)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,24996645584,0,187474841880,[(47, 74989936752),(31, 37531489936752)],[63,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,6305241613960,0,37831449683760,[(3, 37494968376)],[67,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,6292743291168,0,37781456392592,[(67, 49993291168),(7, 49993291168)],[71,79,87,95,111,127,215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6280244968376,0,37718964778632,[(71, 62491613960),(15, 62491613960)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,6280244968376,0,43961714778632,[(71, 62491613960),(23, 62491613960)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6267746645584,0,43886724841880,[(87, 74989936752),(79, 74989936752),(31, 74989936752)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,24996645584,0,187474841880,[(79, 37531489936752),(47, 74989936752)],[111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,12498322792,0,99986582336,[(111, 87488259544),(95, 43786738259544),(63, 87488259544)],[127,255]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,6267746645584,0,50129474841880,[(87, 74989936752)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,6255248322792,0,50041986582336,[(215, 87488259544),(95, 87488259544)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 50041986582336),(127, 99986582336)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,215,223]⟩
def initial : Sparse.Cells := [(20, 72, 1057837313130456),(19, 30, -882368550332390),(18, 8, -235499152831656),(17, 42, 434746829534654),(16, 11, 68546227356473),(15, 22, -649494045287054),(14, 8, -236099072325672),(13, 8, -236099072325672),(12, 5, -146938690773345),(11, 2, -57378362891674),(10, 9, 50636640564387),(9, 3, 4168410377873),(8, 6, -178945679244254),(7, 3, -89660314464007),(6, 3, -89660314464007),(5, 3, -89810294337511),(4, 1, -21241176414213),(3, 2, -57453352828426),(2, 1, -21266173059797),(1, 1, -21266173059797),(0, 1, -21278671382589)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10196

namespace NOTTKernel.R10196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10196

namespace NOTTKernel.R10196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10196

namespace NOTTKernel.R10196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10196

namespace NOTTKernel.R10196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10196

namespace NOTTKernel.R10196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10196

namespace NOTTKernel.R10196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,3,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10196
