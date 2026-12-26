import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,15,31,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1900080000000000,19005132359274647040,[1,1,1,2,1,3,2,5,3,8,5,13,8,21,8,21,16,58],[[598062843287735280000000,15],[5402443121540992800000000,1,5],[5139456747683731200000000,1,6],[63493491734618400000000,1,7],[5415449093308800000000,1,0],[5415449093308800000000,1,1],[5415449093308800000000,1,2],[5415449093308800000000,1,3],[5415449093308800000000,1,4],[1,33,5,0,17941885298632058400000000000],[1,34,5,1,17941885298632058400000000000],[1,33,7,0,17941885298632058400000000000],[1,34,7,1,5980628432877352800000000000],[1,33,15,0,17941885298632058400000000000],[1,34,15,1,3588377059726411680000000000],[1,33,23,0,17941885298632058400000000000],[1,34,23,1,5980628432877352800000000000],[1,33,31,0,35883770597264116800000000000],[1,34,31,1,4485471324658014600000000000],[1,33,47,0,17941885298632058400000000000],[1,34,47,1,3588377059726411680000000000],[1,33,63,0,53825655895896175200000000000],[1,34,63,1,4140435068915090400000000000],[1,33,95,0,35883770597264116800000000000],[1,34,95,1,4485471324658014600000000000],[1,33,127,0,89709426493160292000000000000],[1,34,127,1,4271877452055252000000000000],[1,33,159,0,35883770597264116800000000000],[1,34,159,1,4485471324658014600000000000],[1,33,191,0,89709426493160292000000000000],[1,34,191,1,4271877452055252000000000000],[1,33,223,0,71767541194528233600000000000],[1,34,223,1,4485471324658014600000000000],[1,33,255,0,251186394180848817600000000000],[1,34,255,1,4330799899669807200000000000]]⟩
def wire : List Int := (([8,7,-1250762354472,18,0,0,0,559580154858,0,0,1,1,0,559295143222,0,1,0,285011636,2,1,0,559295143222,0,1,0,285011636,3,2,1,559010131586,0,2,2,570023272,1,570023272,5,2,1,559010131586,-9442699938230,1,1,570023272,7,3,1,558725119950] ++ [-3147566646077,2,5,855034908,3,855034908,11,3,1,558725119950,0,1,3,855034908,15,4,1,558440108314,-1888539987646,2,11,1140046544,7,1140046544,23,4,1,558440108314,-3147566646077,1,7,1140046544,31,5,1,558155096678,-2360674984558,2,23,1425058180,15,1425058180,47,5,1,274112968323,-1888539987646,1]) ++ ([15,1421635699955,63,6,1,273827956687,-2179084601130,2,47,1710069816,31,1705962839946,95,6,1,287668762014,-2360674984558,1,31,1622918007984,127,7,1,3341622023,-2248261890055,2,95,1990289979937,63,1893404342648,159,6,1,554813474655,-2360674984558,1,31,20049732138,191,7,1,270486334664,-2248261890055,2,159,1990289979937,63,23391354161] ++ [223,7,1,284327139991,-2360674984558,2,159,1893404342648,95,23391354161,255,8,1,0,-2279272398884,3,223,2274617119928,191,2163890677312,127,26732976184]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,47,63,95,127,159,191,223,255],18,255,-1250762354472,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,559580154858,0,3346333204963,[],[0,1,2,3,5,7,11,15,23,31,47,63,95,127,159,191,223,255]⟩] [⟨1,559295143222,0,3346048193327,[(0, 285011636)],[1,3,5,7,11,15,23,31,47,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend [⟨2,559295143222,0,3346048193327,[(0, 285011636)],[2,3,7,11,15,23,31,47,63,95,127,159,191,223,255]⟩] [⟨3,559010131586,0,3345478170055,[(2, 570023272),(1, 570023272)],[3,7,11,15,23,31,47,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,559010131586,-9442699938230,3345478170055,[(1, 570023272)],[5,7,15,23,31,47,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,558725119950,-3147566646077,3344623135147,[(5, 855034908),(3, 855034908)],[7,15,23,31,47,63,95,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,558725119950,0,3344623135147,[(3, 855034908)],[11,15,31,47,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,558440108314,-1888539987646,3343483088603,[(11, 1140046544),(7, 1140046544)],[15,31,47,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,558440108314,-3147566646077,3627525216958,[(7, 1140046544)],[23,31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,558155096678,-2360674984558,3626100158778,[(23, 1425058180),(15, 1425058180)],[31,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,274112968323,-1888539987646,1921847388648,[(15, 1421635699955)],[47,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,273827956687,-2179084601130,1920137318832,[(47, 1710069816),(31, 1705962839946)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,287668762014,-2360674984558,2017022956121,[(31, 1622918007984)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,3341622023,-2248261890055,26732976184,[(95, 1990289979937),(63, 1893404342648)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,554813474655,-2360674984558,4154180657249,[(31, 20049732138)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,270486334664,-2248261890055,2163890677312,[(159, 1990289979937),(63, 23391354161)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,284327139991,-2360674984558,2274617119928,[(159, 1893404342648),(95, 23391354161)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,-2279272398884,0,[(223, 2274617119928),(191, 2163890677312),(127, 26732976184)],[255]⟩])))))).toArray,[3,5,7,11,15,23,31,47,63,95,127,159,191,223]⟩
def initial : Sparse.Cells := [(17, 58, 17802360779915),(16, 16, -29236487136392),(15, 21, -36245618891511),(14, 8, -28696899458816),(13, 21, 887496165588),(12, 8, -15873953252048),(11, 13, -23775126876283),(10, 5, -8574082629015),(9, 8, -28857297315920),(8, 3, -13186436652567),(7, 5, -15682261128790),(6, 2, -2498104569312),(5, 3, -13189856792199),(4, 1, -10692607257794),(3, 2, -2499814639128),(2, 1, -1250477342836),(1, 1, -1250477342836),(0, 1, -1250762354472)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,88,[1,2,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,80,81,82,83,84,85,86,87]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]
def batchB005 : List Choice := [⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09765

namespace NOTTKernel.R09765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09765

namespace NOTTKernel.R09765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09765

namespace NOTTKernel.R09765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09765

namespace NOTTKernel.R09765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09765

namespace NOTTKernel.R09765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09765

namespace NOTTKernel.R09765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09765

namespace NOTTKernel.R09765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,15,31,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09765
