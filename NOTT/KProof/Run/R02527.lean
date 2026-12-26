import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,5,87],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037636661608,[],[[93505906351500000,4,4,5],[38080755257630000,7,5,6],[23885535311750000000,1,7],[1424226577289000000000,5,6,7],[1448789884959000,13,3,5,6],[47045827010000000,1,0],[47045827010000000,1,1],[47045827010000000,1,2],[47045827010000000,1,3],[47045827010000000,1,4],[47045827010000000,1,5],[47045827010000000,1,6]]⟩
def wire : List Int := (([8,2,-18924053496554,32,0,0,0,2421485610080,0,0,1,1,0,2416781027379,0,1,0,4704582701,2,1,1,2416781027379,0,1,0,4704582701,3,2,1,2480148744502,0,2,2,-126735434246,1,-126735434246,5,2,1,4782800193896,0,1,1,-4732038333034,7,3,1,4914240210843] ++ ([0,2,5,-394320050841,3,-7302274399023,9,2,1,963286559719,0,1,1,2906988935320,11,3,1,1026654276842,0,2,9,-190103151369,3,4360483402980,13,3,1,3329305726236,0,2,9,-7098057499551,5,4360483402980,15,4,1,3460745743183,0,3,13,-525760067788,11,-9736365865364,7,5813977870640,19,3] ++ [1,1472312798463,0,1,3,3023507838117,23,4,1,3906404264804,0,2,19,-9736365865364,7,4031343784156,27,4,1,18818330803,0,2,19,5813977870640,11,4031343784156,31,5,1,2452909797144,0,3,27,-12170457331705,23,7267472338300,15,5039179730195,39,4,1,2470739579101,0,1,7,9774002526968,47,5])) ++ (([1,1017245111441,0,2,39,7267472338300,15,12217503158710,55,5,1,1462903633062,0,2,39,5039179730195,23,12217503158710,63,6,1,9409165402,0,3,55,8720966805960,47,6047015676234,31,14661003790452,69,3,1,5737717982380,0,1,5,-2864753365452,71,4,1,5869157999327,0,2,69,-525760067788,7,-3819671153936] ++ [77,4,1,4284223514720,0,2,69,5813977870640,13,-3819671153936,79,5,1,4415663531667,0,3,77,-657200084735,71,7267472338300,15,-4774588942420,87,5,1,4861322053288,0,2,71,5039179730195,23,-4774588942420,95,6,1,3407827585628,0,3,87,8720966805960,79,6047015676234,31,-5729506730904,103,5,1,3425657367585]) ++ ([0,2,71,12217503158710,39,-4774588942420,111,6,1,1972162899925,0,3,103,8720966805960,79,14661003790452,47,-5729506730904,119,6,1,2417821421546,0,3,103,6047015676234,87,14661003790452,55,-5729506730904,127,7,1,964326953886,0,4,119,10174461273620,111,7054851622273,95,17104504422194,63,-6684424519388,215,6,1,3896995099402] ++ [0,1,87,5785961723316,223,7,1,2443500631742,0,2,215,10174461273620,95,6750288677202,247,7,1,1453494467660,0,2,215,17104504422194,119,6750288677202,255,8,1,0,0,3,247,11627955741280,223,19548005053936,127,7714615631088])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247,255],32,255,-18924053496554,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2421485610080,0,10273671721255,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,2416781027379,0,10268967138554,[(0, 4704582701)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247,255]⟩] [⟨2,2416781027379,0,11785829323337,[(0, 4704582701)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2480148744502,0,11912564757583,[(2, -126735434246),(1, -126735434246)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4782800193896,0,23129433281836,[(1, -4732038333034)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4914240210843,0,24118681653202,[(5, -394320050841),(3, -7302274399023)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,963286559719,0,7361978203234,[(1, 2906988935320)],[9,11,13,15,27,31,47,63,77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1026654276842,0,7552081354603,[(9, -190103151369),(3, 4360483402980)],[11,15,27,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3329305726236,0,18768949878856,[(9, -7098057499551),(5, 4360483402980)],[13,15,31,47,63,77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3460745743183,0,19294709946644,[(13, -525760067788),(11, -9736365865364),(7, 5813977870640)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,1472312798463,0,9334715441087,[(3, 3023507838117)],[19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,3906404264804,0,21968661076370,[(19, -9736365865364),(7, 4031343784156)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,18818330803,0,3520737570447,[(19, 5813977870640),(11, 4031343784156)],[27,31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2452909797144,0,15691194902152,[(27, -12170457331705),(23, 7267472338300),(15, 5039179730195)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2470739579101,0,14344679126234,[(7, 9774002526968)],[39,47,55,63,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1017245111441,0,7077206787934,[(39, 7267472338300),(15, 12217503158710)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1462903633062,0,9751157917660,[(39, 5039179730195),(23, 12217503158710)],[55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,9409165402,0,1030191111700,[(55, 8720966805960),(47, 6047015676234),(31, 14661003790452)],[63,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,5737717982380,0,34587248829718,[(5, -2864753365452)],[69,71,77,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,5869157999327,0,35707937218031,[(69, -525760067788),(7, -3819671153936)],[71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4284223514720,0,28773270959078,[(69, 5813977870640),(13, -3819671153936)],[77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,4415663531667,0,29430471043813,[(77, -657200084735),(71, 7267472338300),(15, -4774588942420)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,4861322053288,0,32550080695160,[(71, 5039179730195),(23, -4774588942420)],[87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,3407827585628,0,24819120053282,[(87, 8720966805960),(79, 6047015676234),(31, -5729506730904)],[95,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,3425657367585,0,23490434059321,[(71, 12217503158710),(39, -4774588942420)],[103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1972162899925,0,14769467253361,[(103, 8720966805960),(79, 14661003790452),(47, -5729506730904)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,2417821421546,0,17889076904708,[(103, 6047015676234),(87, 14661003790452),(55, -5729506730904)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,964326953886,0,7714615631088,[(119, 10174461273620),(111, 7054851622273),(95, 17104504422194),(63, -6684424519388)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨28,3896995099402,0,28732460163474,[(87, 5785961723316)],[215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,2443500631742,0,19548005053936,[(215, 10174461273620),(95, 6750288677202)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨30,1453494467660,0,11627955741280,[(215, 17104504422194),(119, 6750288677202)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,0,0,0,[(247, 11627955741280),(223, 19548005053936),(127, 7714615631088)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(31, 220, 792883493027174),(30, 33, -189287623022458),(29, 51, -683454313690613),(28, 9, -183052187405579),(27, 136, -764233093300699),(26, 24, -322182903669473),(25, 33, -390215013058863),(24, 7, -128117510337395),(23, 42, -875484402190098),(22, 9, -235125842915423),(21, 15, -374620682999685),(20, 3, -70742826371562),(19, 4, -115243338933907),(18, 1, -26516140612339),(17, 37, -124413426998946),(16, 8, -87381640417129),(15, 11, -105414070180339),(14, 3, -47420417211068),(13, 18, -331800691515868),(12, 5, -53896830946356),(11, 5, -116166278190196),(10, 2, -32045153019964),(9, 8, -177536095253851),(8, 2, -42401321321991),(7, 3, -45573665020140),(6, 1, -16012359978533),(5, 3, -76742424791972),(4, 1, -23651387246887),(3, 2, -38092168696198),(2, 1, -18919348913853),(1, 1, -18919348913853),(0, 1, -18924053496554)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,26,[]⟩,⟨3,20,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,23,[]⟩,⟨11,13,[]⟩,⟨13,5,[]⟩]
def batchB007 : List Choice := [⟨15,4,[]⟩,⟨19,11,[]⟩,⟨23,4,[]⟩,⟨27,6,[]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R02527

namespace NOTTKernel.R02527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02527

namespace NOTTKernel.R02527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02527

namespace NOTTKernel.R02527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02527

namespace NOTTKernel.R02527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02527

namespace NOTTKernel.R02527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02527

namespace NOTTKernel.R02527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R02527

namespace NOTTKernel.R02527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,5,87],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02527
