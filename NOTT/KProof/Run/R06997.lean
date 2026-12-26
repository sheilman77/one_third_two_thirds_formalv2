import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023293362760,[],[[13423479316610000,7,0,1],[149053533662700000,4,5,6],[28117072466730000,7,6,7],[1506530776689000,13,4,6,7],[142443935417500000000,25,7,20,173],[29116703450000000,1,0],[29116703450000000,1,1],[29116703450000000,1,2],[29116703450000000,1,3],[29116703450000000,1,4],[29116703450000000,1,5],[29116703450000000,1,6],[29116703450000000,1,7]]⟩
def wire : List Int := (([8,1,-20174216750597,32,0,0,0,3205812649522,0,0,1,1,1,1526912469102,0,1,0,1678900180420,2,1,1,5244098746999,0,1,0,-2038286097477,3,2,1,3565198566579,0,2,2,3357800360840,1,-4076572194954,5,2,1,1524000798757,0,1,1,5823340690,7,3,1,3562286896234] ++ ([0,2,5,-6114858292431,3,8735011035,11,3,1,3670797868741,0,1,3,-316797906486,15,4,1,3776397170903,0,2,11,-422397208648,7,-856441098676,21,3,1,14558351723,0,1,5,4528327341102,23,4,1,2052844449200,0,2,21,-8153144389908,7,6037769788136,31,5,1,2266954723869,0,2] ++ [23,-1070551373345,15,7547212235170,43,4,1,2068839889263,0,1,11,6407831917912,47,5,1,2174439191425,0,2,43,-527996510810,15,8009789897390,63,6,1,664996744391,0,2,47,9056654682204,31,9611747876868,79,5,1,3151483558534,0,1,15,3124568061845,95,6,1,1642041111500,0,2,79,9056654682204])) ++ (([31,3749481674214,111,6,1,1549525579056,0,2,79,9611747876868,47,3749481674214,127,7,1,40083132022,0,3,111,10566097129238,95,11213705856346,63,4374395286583,130,2,1,5204015614977,0,1,2,80166264044,131,3,1,3525115434557,0,2,130,5036700541260,3,120249396066,135,4,1,3522203764212,0,2] ++ [131,11646681380,7,160332528088,139,4,1,3630714736719,0,2,131,-422397208648,11,160332528088,143,5,1,3736314038881,0,3,139,-527996510810,135,-1070551373345,15,200415660110,151,5,1,2012761317178,0,2,135,7547212235170,23,200415660110,159,6,1,2226871591847,0,3,151,-1284661648014,143,9056654682204,31,240498792132]) ++ ([171,5,1,2028756757241,0,2,139,8009789897390,43,200415660110,175,6,1,2134356059403,0,3,171,-633595812972,143,9611747876868,47,240498792132,191,7,1,624913612369,0,3,175,10566097129238,159,11213705856346,63,280581924154,207,6,1,3111400426512,0,2,143,3749481674214,79,240498792132,223,7,1,1601957979478] ++ [0,3,207,10566097129238,159,4374395286583,95,280581924154,239,7,1,1509442447034,0,3,207,11213705856346,175,4374395286583,111,280581924154,255,8,1,0,0,4,239,12075539576272,223,12815663835824,191,4999308898952,127,320665056176])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,130,131,135,139,143,151,159,171,175,191,207,223,239,255],32,255,-20174216750597,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3205812649522,0,11296163318586,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,130,131,135,139,143,151,159,171,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨1,1526912469102,0,9617263138166,[(0, 1678900180420)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,131,135,139,143,151,159,171,175,191,207,223,239,255]⟩] [⟨2,5244098746999,0,22640562006293,[(0, -2038286097477)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,130,131,135,139,143,151,159,171,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3565198566579,0,19282761645453,[(2, 3357800360840),(1, -4076572194954)],[3,7,11,15,23,31,43,47,63,79,95,111,127,131,135,139,143,151,159,171,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1524000798757,0,9611439797476,[(1, 5823340690)],[5,7,15,21,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3562286896234,0,19274026634418,[(5, -6114858292431),(3, 8735011035)],[7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3670797868741,0,19631550432065,[(3, -316797906486)],[11,15,31,43,47,63,79,95,111,127,139,143,159,171,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3776397170903,0,21761504922353,[(11, -422397208648),(7, -856441098676)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,14558351723,0,5083112456374,[(5, 4528327341102)],[21,23,31,63,95,127,151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2052844449200,0,13236256846282,[(21, -8153144389908),(7, 6037769788136)],[23,31,63,95,127,151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2266954723869,0,14306808219627,[(23, -1070551373345),(15, 7547212235170)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,2068839889263,0,13223718514153,[(11, 6407831917912)],[43,47,63,111,127,171,175,191,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,2174439191425,0,13751715024963,[(43, -527996510810),(15, 8009789897390)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,664996744391,0,4695060342759,[(47, 9056654682204),(31, 9611747876868)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,3151483558534,0,20498510062282,[(15, 3124568061845)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,1642041111500,0,11534370912522,[(79, 9056654682204),(31, 3749481674214)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,1549525579056,0,10886762185414,[(79, 9611747876868),(47, 3749481674214)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,40083132022,0,320665056176,[(111, 10566097129238),(95, 11213705856346),(63, 4374395286583)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨18,5204015614977,0,27523912565094,[(2, 80166264044)],[130,131,135,139,143,151,159,171,175,191,207,223,239,255]⟩]) (HAppend.hAppend [⟨19,3525115434557,0,22487212023834,[(130, 5036700541260),(3, 120249396066)],[131,135,139,143,151,159,171,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3522203764212,0,22475565342454,[(131, 11646681380),(7, 160332528088)],[135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,3630714736719,0,22941600112608,[(131, -422397208648),(11, 160332528088)],[139,143,159,171,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,3736314038881,0,25177153905058,[(139, -527996510810),(135, -1070551373345),(15, 200415660110)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,2012761317178,0,14928353107284,[(135, 7547212235170),(23, 200415660110)],[151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,2226871591847,0,16213014755298,[(151, -1284661648014),(143, 9056654682204),(31, 240498792132)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨25,2028756757241,0,14931810215218,[(139, 8009789897390),(43, 200415660110)],[171,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,2134356059403,0,15565406028190,[(171, -633595812972),(143, 9611747876868),(47, 240498792132)],[175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,624913612369,0,4999308898952,[(175, 10566097129238),(159, 11213705856346),(63, 280581924154)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,3111400426512,0,23289245432618,[(143, 3749481674214),(79, 240498792132)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,1601957979478,0,12815663835824,[(207, 10566097129238),(159, 4374395286583),(95, 280581924154)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,1509442447034,0,12075539576272,[(207, 11213705856346),(175, 4374395286583),(111, 280581924154)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(239, 12075539576272),(223, 12815663835824),(191, 4999308898952),(127, 320665056176)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,130,131,135,139,143,151,159,171,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(31, 256, 575182931466847),(30, 63, -517902875766057),(29, 70, -671401679818579),(28, 21, -379287432262929),(27, 81, -277485979248473),(26, 30, -385402937760864),(25, 7, -90083184560451),(24, 35, -506149544981004),(23, 10, -147708801241450),(22, 16, -344616695789364),(21, 5, -101288442138108),(20, 6, -123779263626812),(19, 3, -58281728503003),(18, 1, -22132336584030),(17, 42, -34293948687364),(16, 12, -123299170412868),(15, 14, -164884724257205),(14, 5, -95864937221649),(13, 16, -99885426142319),(12, 7, -101739344295057),(11, 2, -29244523229513),(10, 9, -148048395514502),(9, 4, -70014473666098),(8, 1, -13961165888385),(7, 5, -111487777530874),(6, 2, -42060187065337),(5, 3, -66013472752213),(4, 1, -18489493229487),(3, 2, -41426591252365),(2, 1, -22212502848074),(1, 1, -18495316570177),(0, 1, -20174216750597)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,13,[]⟩,⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,8,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,23,[4,6,7,8,9,10,11,12,15,16,17,18,19,20,21,22]⟩,⟨23,9,[5,6,7,8]⟩,⟨31,4,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩]
def batchB012 : List Choice := [⟨63,29,[1,3,4,5,6,7,8,9,10,11,12,13,15,16,17,18,19,20,21,22,23,24,25,26,27,28]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,12,[1,2,3,4,5,6,7,8,9,10,11]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R06997

namespace NOTTKernel.R06997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06997

namespace NOTTKernel.R06997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06997

namespace NOTTKernel.R06997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06997

namespace NOTTKernel.R06997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06997

namespace NOTTKernel.R06997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06997

namespace NOTTKernel.R06997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R06997

namespace NOTTKernel.R06997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06997
