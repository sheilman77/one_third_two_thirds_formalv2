import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,15,143],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[5857373192920000,7,5,6],[39776733628770000,7,6,7],[183608271714000000000,5,7,8],[729457977477000,28,5,7,3],[22617615343200000000,32,8,200,1849,9245,3],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,7,-39053884611532,21,0,0,0,4614432159547,0,0,1,1,0,4604331149446,0,1,0,10101010101,2,1,0,4604331149446,0,1,0,10101010101,3,2,1,4594230139345,0,2,2,20202020202,1,20202020202,5,2,1,4594230139345,0,1,1,20202020202,7,3,1,4584129129244] ++ [0,2,5,30303030303,3,30303030303,15,4,1,5746287105201,0,1,7,-4648631903828,31,5,1,5881771105811,0,1,15,-677420003050,63,6,1,4410889788231,0,1,31,8825287905480,95,6,1,1491083337782,0,1,31,26344126608174,127,7,1,20202020202,0,2,95,10296169223060,63,30734814376203]) ++ ([143,5,1,10076100892026,0,1,15,-21649068934125,159,6,1,10211584892636,0,2,143,-812904003660,31,-25978882720950,191,7,1,8740703575056,0,2,159,10296169223060,63,-30308696507775,223,7,1,5820897124607,0,2,159,30734814376203,95,-30308696507775,255,8,1,4350015807027,0,3,223,11767050540640,191,35125502144232] ++ ([127,-34638510294600,399,6,1,5726085084999,0,1,143,26100094842162,415,7,1,5861569085609,0,2,399,-948388004270,159,30450110649189,447,8,1,4390687768029,0,2,415,11767050540640,191,34800126456216,479,8,1,1470881317580,0,2,415,35125502144232,223,34800126456216,511,9,1,0,0,3,479,13237931858220] ++ [447,39516189912261,255,39150142263243])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,399,415,447,479,511],21,511,-39053884611532,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4614432159547,0,35886481953605,[],[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,399,415,447,479,511]⟩] [⟨1,4604331149446,0,35876380943504,[(0, 10101010101)],[1,3,5,7,15,31,63,95,127,143,159,191,223,255,399,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,4604331149446,0,35876380943504,[(0, 10101010101)],[2,3,7,15,31,63,95,127,143,159,191,223,255,399,415,447,479,511]⟩] [⟨3,4594230139345,0,35856178923302,[(2, 20202020202),(1, 20202020202)],[3,7,15,31,63,95,127,143,159,191,223,255,399,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4594230139345,0,35856178923302,[(1, 20202020202)],[5,7,15,31,63,95,127,143,159,191,223,255,399,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4584129129244,0,35825875892999,[(5, 30303030303),(3, 30303030303)],[7,15,31,63,95,127,143,159,191,223,255,399,415,447,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5746287105201,0,40474507796827,[(7, -4648631903828)],[15,31,63,95,127,143,159,191,223,255,399,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5881771105811,0,41151927799877,[(15, -677420003050)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,4410889788231,0,35246446344846,[(31, 8825287905480)],[63,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,1491083337782,0,14807801191703,[(31, 26344126608174)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,20202020202,0,4511631968643,[(95, 10296169223060),(63, 30734814376203)],[127,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,10076100892026,0,73515140840344,[(15, -21649068934125)],[143,159,191,223,255,399,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,10211584892636,0,78772872690639,[(143, -812904003660),(31, -25978882720950)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,8740703575056,0,74275644407475,[(159, 10296169223060),(63, -30308696507775)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,5820897124607,0,48038058314436,[(159, 30734814376203),(95, -30308696507775)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,4350015807027,0,39150142263243,[(223, 11767050540640),(191, 35125502144232),(127, -34638510294600)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 143 (default : Site)) [⟨16,5726085084999,0,47415045998182,[(143, 26100094842162)],[399,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,5861569085609,0,48363434002452,[(399, -948388004270),(159, 30450110649189)],[415,447,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4390687768029,0,39516189912261,[(415, 11767050540640),(191, 34800126456216)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,1470881317580,0,13237931858220,[(415, 35125502144232),(223, 34800126456216)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(479, 13237931858220),(447, 39516189912261),(255, 39150142263243)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,143,159,191,223,255,399,415,447,479]⟩
def initial : Sparse.Cells := [(20, 60, 591679901437605),(19, 18, -87241890596550),(18, 18, -472656342055818),(17, 9, -346923443471706),(16, 3, -117572653640151),(15, 24, -737599472096517),(14, 9, -369649104528876),(13, 9, -544837491555816),(12, 6, -409206289713879),(11, 3, -195872938166637),(10, 6, -37314788408073),(9, 3, -53925611548890),(8, 3, -106482127656972),(7, 3, -132957991373412),(6, 3, -130925731364262),(5, 3, -116979835652778),(4, 1, -39023581581229),(3, 2, -78047163162458),(2, 1, -39043783601431),(1, 1, -39043783601431),(0, 1, -39053884611532)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10722

namespace NOTTKernel.R10722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10722

namespace NOTTKernel.R10722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10722

namespace NOTTKernel.R10722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10722

namespace NOTTKernel.R10722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10722

namespace NOTTKernel.R10722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10722

namespace NOTTKernel.R10722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,15,143],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10722
