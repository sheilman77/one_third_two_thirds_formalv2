import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,5,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000987723352,[],[[541755970162800000,0,0,1],[209197749800200000,0,3,4],[140887452443100000,0,4,5],[85519008974800000,0,5,6],[11319909309550000000,25,6,20,157],[1411033360000000,1,0],[1411033360000000,1,1],[1411033360000000,1,2],[1411033360000000,1,3],[1411033360000000,1,4],[1411033360000000,1,5],[1411033360000000,1,6]]⟩
def wire : List Int := (([7,1,-5043970894036,19,0,0,0,227385909543,0,0,1,1,1,227244806207,0,1,0,141103336,2,1,1,227244806207,0,1,0,5417700804964,3,2,1,227103702871,0,2,2,282206672,1,282206672,5,2,1,227103702871,0,1,1,282206672,7,3,1,226962599535] ++ [0,2,5,423310008,3,423310008,11,3,1,226962599535,0,1,3,423310008,15,4,1,226821496199,0,2,11,564413344,7,564413344,23,4,1,226821496199,0,1,7,2092541911346,31,5,1,226680392863,0,2,23,705516680,15,705516680,37,3,1,226962599535,0,1]) ++ ([5,1409297834439,39,4,1,226821496199,0,2,37,564413344,7,1409438937775,47,5,1,226680392863,0,2,39,705516680,15,1409580041111,55,5,1,226680392863,0,2,39,2092683014682,23,705516680,63,6,1,226539289527,0,3,55,846620016,47,846620016,31,846620016,87,5,1,282206672] ++ [0,1,23,1987886537383,95,6,1,141103336,0,2,87,846620016,31,2214425826910,119,6,1,141103336,0,2,87,846620016,55,1359235737162,127,7,1,0,0,3,119,987723352,95,987723352,63,1585775026689]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,37,39,47,55,63,87,95,119,127],19,127,-5043970894036,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,227385909543,0,1588738196745,[],[0,1,2,3,5,7,11,15,23,31,37,39,47,55,63,87,95,119,127]⟩] [⟨1,227244806207,0,1588597093409,[(0, 141103336)],[1,3,5,7,11,15,23,31,37,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,227244806207,0,1588597093409,[(0, 5417700804964)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩] [⟨3,227103702871,0,1588314886737,[(2, 282206672),(1, 282206672)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,227103702871,0,1588314886737,[(1, 282206672)],[5,7,15,23,31,37,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,226962599535,0,1587891576729,[(5, 423310008),(3, 423310008)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,226962599535,0,1587891576729,[(3, 423310008)],[11,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,226821496199,0,1587327163385,[(11, 564413344),(7, 564413344)],[15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,226821496199,0,1360928977194,[(7, 2092541911346)],[23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,226680392863,0,1586621646705,[(23, 705516680),(15, 705516680)],[31,63,95,127]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,226962599535,0,1587891576729,[(5, 1409297834439)],[37,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,226821496199,0,1587327163385,[(37, 564413344),(7, 1409438937775)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,226680392863,0,1586621646705,[(39, 705516680),(15, 1409580041111)],[47,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,226680392863,0,1360223460514,[(39, 2092683014682),(23, 705516680)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,226539289527,0,1585775026689,[(55, 846620016),(47, 846620016),(31, 846620016)],[63,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨15,282206672,0,1834343368,[(23, 1987886537383)],[87,95,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,141103336,0,987723352,[(87, 846620016),(31, 2214425826910)],[95,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨17,141103336,0,987723352,[(87, 846620016),(55, 1359235737162)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,0,0,0,[(119, 987723352),(95, 987723352),(63, 1585775026689)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,23,31,37,39,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(18, 45, 9980116239019),(17, 10, 7868141824959),(16, 11, 2441195548005),(15, 3, 2529472225755),(14, 24, -38408563964873),(13, 7, -4178520420978),(12, 9, -16444139271201),(11, 4, -9117181643352),(10, 1, -3634249749589),(9, 8, -17806223153078),(8, 3, -3434187386394),(7, 5, -14377679900124),(6, 2, -4668688846412),(5, 3, -9711813120432),(4, 1, -5043547584028),(3, 2, -4669535466428),(2, 1, 373729910928),(1, 1, -5043829790700),(0, 1, -5043970894036)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,70,79]
def hB000P00000_2 : List Nat := [124,135]
def batchB000 : List Choice := [⟨1,149,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,7,[]⟩,⟨3,18,[]⟩,⟨5,32,[]⟩,⟨7,10,[]⟩,⟨11,10,[]⟩,⟨15,6,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩]
def batchB009 : List Choice := [⟨37,6,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB009))⟩
end NOTTKernel.R07332

namespace NOTTKernel.R07332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07332

namespace NOTTKernel.R07332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07332

namespace NOTTKernel.R07332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07332

namespace NOTTKernel.R07332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 17, 11012385373486873762622274332305250514702580862742882775107388197049114681028790229084576316138728675121966330022187229420569211073261643066924631095615071550273622151757521891536550520091391680306977324495857775151097356946803913664424899275948386023096902998837863153067828225183083737651927142900691062249778506665732726448932118761078820085592302638832679537486098173698695880488387997962249577550671909421578830670597120063328838377859880918580174329278882539269403642495065463687128957057228837927902003056570357502781156008657230842002844930442182674)] 11 61034218730120323690417059209943041)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 7, 117360635227943700013502320757605430547953574245174129019816104053785417612200998395918666714657778258263163698449379188615914429335982763225605134261689215576006531622157673490861379202664604857474310040397085336034567260819474)] 1 31),(Sparse.frame 126 [(1125899906842624, 14, 764696221653958437560228802460960891283997387166590706395080173742184831955657431037624832142915982291053912920239505410736743178629192319264888874003883438853325001642126332482537556110531076004965206422190497962323838084186115306968412130789121914662575635288367772912678196587095824196073882613580337172178029586754801704352245861128531637533876101360728492726611721529616021682444407166089717991975900459307205141061677759222843538428746559509816125525993791506)] 3 130070543),(Sparse.frame 127 [(562949953421312, 17, 11012385373486873762622274332305250514702580862742882775107388197049114681028790229084576316138728675121966330022187229420569211073261643066924631095615071550273622151757521891536550520091391680306977324495857775151097356946803913664424899275948386023096902998837863153067828225183083737651927142900691062249778506665732726448932118761078820085592302638832679537486098173698695880488387997962249577550671909421578830670597120063328838377859880918580174329278882539269403642495065463687128957057228837927902003056570357502781156008657230842002844930442182674)] 9 14551691706209259913067116549)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 149 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 53 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07332

namespace NOTTKernel.R07332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07332

namespace NOTTKernel.R07332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07332

namespace NOTTKernel.R07332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07332

namespace NOTTKernel.R07332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB009))
end NOTTKernel.R07332

namespace NOTTKernel.R07332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,5,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07332
