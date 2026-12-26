import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,7,71],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10087306784944,[],[[47510619176880000,7,5,6],[27045493801640000000,1,7],[2306363967954000000000,5,6,7],[248938082312000,28,4,6,5],[109133481180000000,1,0],[109133481180000000,1,1],[109133481180000000,1,2],[109133481180000000,1,3],[109133481180000000,1,4],[109133481180000000,1,5],[109133481180000000,1,6]]⟩
def wire : List Int := (([8,7,-23801533844809,25,0,0,0,2780942816989,0,0,1,1,0,2770029468871,0,1,0,10913348118,2,1,0,2770029468871,0,1,0,10913348118,3,2,1,2759116120753,0,2,2,21826696236,1,21826696236,5,2,1,2759116120753,0,1,1,21826696236,7,3,1,6235443180231] ++ ([0,2,5,-10428981178434,3,-10428981178434,11,3,1,2748202772635,0,1,3,32740044354,15,4,1,6224529832113,0,2,11,-13905308237912,7,43653392472,21,3,1,2499264690323,0,1,5,779554291290,23,4,1,5975591749801,0,2,21,-13905308237912,7,1039405721720,31,5,1,5964678401683,0,2] ++ [23,54566740590,15,1299257152150,47,5,1,281678126666,0,1,15,29714258527235,63,6,1,21826696236,0,2,47,1559108582580,31,35657110232682,71,4,1,6611801896205,0,1,7,-1505434863896,79,5,1,6600888548087,0,2,71,54566740590,15,-1881793579870,87,5,1,6351950465775,0,2,71,1299257152150])) ++ ([23,-1881793579870,95,6,1,6341037117657,0,3,87,65480088708,79,1559108582580,31,-2258152295844,111,6,1,658036842640,0,2,79,35657110232682,47,-2258152295844,127,7,1,398185412210,0,3,111,1818960013010,95,41599961938129,63,-2634511011818,199,5,1,6213616483995,0,1,71,1990927061050,207,6,1,6202703135877] ++ ([0,2,199,65480088708,79,2389112473260,215,6,1,5953765053565,0,2,199,1559108582580,87,2389112473260,223,7,1,5942851705447,0,3,215,76393436826,207,1818960013010,95,2787297885470,239,7,1,259851430430,0,2,207,41599961938129,111,2787297885470,255,8,1,0,0,3,239,2078811443440,223,47542813643576] ++ [127,3185483297680])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255],25,255,-23801533844809,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2780942816989,0,17984511246473,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] [⟨1,2770029468871,0,17973597898355,[(0, 10913348118)],[1,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩]) (HAppend.hAppend [⟨2,2770029468871,0,17973597898355,[(0, 10913348118)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨3,2759116120753,0,17951771202119,[(2, 21826696236),(1, 21826696236)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2759116120753,0,21439011609715,[(1, 21826696236)],[5,7,15,21,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6235443180231,0,31867992788149,[(5, -10428981178434),(3, -10428981178434)],[7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2748202772635,0,17919031157765,[(3, 32740044354)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6224529832113,0,31824339395677,[(11, -13905308237912),(7, 43653392472)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2499264690323,0,22357341021222,[(5, 779554291290)],[21,23,31,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5975591749801,0,36262649259134,[(21, -13905308237912),(7, 1039405721720)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,5964678401683,0,36208082518544,[(23, 54566740590),(15, 1299257152150)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,281678126666,0,2110080868442,[(15, 29714258527235)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,21826696236,0,550972285862,[(47, 1559108582580),(31, 35657110232682)],[63,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6611801896205,0,40577786302182,[(7, -1505434863896)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,6600888548087,0,40523219561592,[(71, 54566740590),(15, -1881793579870)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6351950465775,0,44850925324517,[(71, 1299257152150),(23, -1881793579870)],[87,95,127,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,6341037117657,0,44785445235809,[(87, 65480088708),(79, 1559108582580),(31, -2258152295844)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,658036842640,0,4866109328910,[(79, 35657110232682),(47, -2258152295844)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,398185412210,0,3185483297680,[(111, 1818960013010),(95, 41599961938129),(63, -2634511011818)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 71 (default : Site)) (HAppend.hAppend [⟨19,6213616483995,0,43744253470277,[(71, 1990927061050)],[199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,6202703135877,0,43678773381569,[(199, 65480088708),(79, 2389112473260)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5953765053565,0,47619207080402,[(199, 1559108582580),(87, 2389112473260)],[215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,5942851705447,0,47542813643576,[(215, 76393436826),(207, 1818960013010),(95, 2787297885470)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,259851430430,0,2078811443440,[(207, 41599961938129),(111, 2787297885470)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 2078811443440),(223, 47542813643576),(127, 3185483297680)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(24, 120, 1021261045625238),(23, 24, 68599297902238),(22, 45, -1471105280465109),(21, 10, -326844423194614),(20, 11, -375927494246213),(19, 3, -101136848345205),(18, 51, 71989291402949),(17, 13, -49307661682078),(16, 24, -856001006786932),(15, 7, -247108687909969),(14, 8, -294099985953212),(13, 3, -107109629528355),(12, 14, -7864452646815),(11, 5, -29173796111102),(10, 9, -307400191542751),(9, 4, -136369655518584),(8, 1, -22989239509165),(7, 5, -177745088747277),(6, 2, -47472107512202),(5, 3, -102593324936667),(4, 1, -23768793800455),(3, 2, -47537587600910),(2, 1, -23790620496691),(1, 1, -23790620496691),(0, 1, -23801533844809)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,5,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09145

namespace NOTTKernel.R09145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09145

namespace NOTTKernel.R09145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09145

namespace NOTTKernel.R09145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09145

namespace NOTTKernel.R09145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09145

namespace NOTTKernel.R09145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09145

namespace NOTTKernel.R09145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,7,71],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09145
