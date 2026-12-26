import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,15,95],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039754080288,[],[[419806196745500000,4,5,6],[956216809849000000000,5,3,6],[1603876065089000000000,5,6,7],[162092257880350000000,25,7,20,173],[49692600360000000,1,0],[49692600360000000,1,1],[49692600360000000,1,2],[49692600360000000,1,3],[49692600360000000,1,4],[49692600360000000,1,5],[49692600360000000,1,6],[49692600360000000,1,7]]⟩
def wire : List Int := (([8,4,-26642293234685,19,0,0,0,3281599237893,0,0,1,1,1,4232846787706,0,1,0,-951247549813,2,1,1,3276629977857,0,1,0,4969260036,3,2,1,4227877527670,0,2,2,-1902495099626,1,9938520072,5,2,1,4227877527670,0,1,1,9938520072,7,3,1,4222908267634] ++ [0,2,5,14907780108,3,14907780108,9,2,1,2315443907972,0,1,1,3834805759468,11,3,1,2310474647936,0,2,9,14907780108,3,5752208639202,13,3,1,2310474647936,0,2,9,14907780108,5,5752208639202,15,4,1,4215000364220,0,3,13,-7618102865136,11,-7618102865136,7,31631613656,23,4]) ++ ([1,4523557918829,0,1,7,-1202598604780,31,5,1,4515650015415,0,2,23,39539517070,15,-1503248255975,55,5,1,14907780108,0,1,23,22543250693605,63,6,1,6999876694,0,2,55,47447420484,31,27051900832326,79,5,1,5850938840080,0,1,15,-8179692379300,95,6,1,6151588491275,0,2] ++ [79,-1803897907170,31,-9815630855160,127,7,1,1642938352554,0,2,95,31560550971047,63,-11451569331020,223,7,1,4508650138721,0,1,95,11500568467878,255,8,1,0,0,2,223,36069201109768,127,13143506820432]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,223,255],19,255,-26642293234685,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3281599237893,0,21197418939239,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,223,255]⟩] [⟨1,4232846787706,0,23104883298901,[(0, -951247549813)],[1,3,5,7,9,11,13,15,23,31,55,63,79,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,3276629977857,0,21192449679203,[(0, 4969260036)],[2,3,7,11,15,23,31,55,63,79,95,127,223,255]⟩] [⟨3,4227877527670,0,23094944778829,[(2, -1902495099626),(1, 9938520072)],[3,7,11,15,23,31,55,63,79,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4227877527670,0,23094944778829,[(1, 9938520072)],[5,7,13,15,23,31,55,63,79,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4222908267634,0,23080036998721,[(5, 14907780108),(3, 14907780108)],[7,15,23,31,55,63,79,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2315443907972,0,19637394980735,[(1, 3834805759468)],[9,11,13,15,31,63,79,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2310474647936,0,19622487200627,[(9, 14907780108),(3, 5752208639202)],[11,15,31,63,79,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2310474647936,0,19622487200627,[(9, 14907780108),(5, 5752208639202)],[13,15,31,63,79,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4215000364220,0,27240590065763,[(13, -7618102865136),(11, -7618102865136),(7, 31631613656)],[15,31,63,79,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4523557918829,0,24282635603501,[(7, -1202598604780)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4515650015415,0,28743838321738,[(23, 39539517070),(15, -1503248255975)],[31,63,95,127,223,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,14907780108,0,1739384909896,[(23, 22543250693605)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,6999876694,0,1691937489412,[(55, 47447420484),(31, 27051900832326)],[63,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5850938840080,0,42900159884309,[(15, -8179692379300)],[79,95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,6151588491275,0,44704057791479,[(79, -1803897907170),(31, -9815630855160)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1642938352554,0,13143506820432,[(95, 31560550971047),(63, -11451569331020)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨17,4508650138721,0,36069201109768,[(95, 11500568467878)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 36069201109768),(127, 13143506820432)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,223]⟩
def initial : Sparse.Cells := [(18, 52, 203769178553214),(17, 19, -539699268228331),(16, 33, -375582099378303),(15, 19, -758210069118013),(14, 8, -301033510957280),(13, 14, -56700528075903),(12, 3, -19640343996328),(11, 11, -334773435496613),(10, 3, -87270096077143),(9, 8, -235595971922880),(8, 2, -45575220870146),(7, 3, -68362831305219),(6, 1, -23758735025030),(5, 3, -83662300262803),(4, 1, -27583602264426),(3, 2, -56123421338701),(2, 1, -26637323974649),(1, 1, -27593540784498),(0, 1, -26642293234685)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,9,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨9,3,[]⟩,⟨11,1,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01291

namespace NOTTKernel.R01291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01291

namespace NOTTKernel.R01291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01291

namespace NOTTKernel.R01291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01291

namespace NOTTKernel.R01291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01291

namespace NOTTKernel.R01291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01291

namespace NOTTKernel.R01291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,15,95],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01291
