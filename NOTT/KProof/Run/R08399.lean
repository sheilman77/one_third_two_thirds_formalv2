import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,21],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001588466040,[],[[505690516107800000,0,3,4],[114769465306700000,0,5,6],[323810882341700000,0,6,7],[5574899206930000000,1,7],[1985582550000000,1,0],[1985582550000000,1,1],[1985582550000000,1,2],[1985582550000000,1,3],[1985582550000000,1,4],[1985582550000000,1,5],[1985582550000000,1,6]]⟩
def wire : List Int := (([8,7,-8376587445771,27,0,0,0,558879828478,0,0,1,1,0,558681270223,0,1,0,198558255,2,1,0,558681270223,0,1,0,198558255,3,2,1,558482711968,0,2,2,397116510,1,397116510,5,2,1,558482711968,0,1,1,397116510,7,3,1,558284153713] ++ ([0,2,5,595674765,3,595674765,11,3,1,558284153713,0,1,3,595674765,15,4,1,558085595458,0,2,11,794233020,7,794233020,21,3,1,558284153713,0,1,5,5057500835843,23,4,1,558085595458,0,2,21,794233020,7,5057699394098,31,5,1,557887037203,0,2] ++ [23,992791275,15,992791275,37,3,1,558284153713,0,1,5,595674765,39,4,1,558085595458,0,2,37,794233020,7,794233020,47,5,1,557887037203,0,2,39,992791275,15,992791275,53,4,1,558085595458,0,2,37,5057699394098,21,794233020,55,5,1,557887037203,0,3])) ++ ([53,992791275,39,5057897952353,23,992791275,63,6,1,557688478948,0,3,55,1191349530,47,1191349530,31,1191349530,95,6,1,557688478948,0,1,31,1148886002597,127,7,1,557489920693,0,2,95,1389907785,63,1389907785,149,4,1,794233020,0,1,21,5468068506189,151,5,1,595674765] ++ ([0,2,149,992791275,23,6025558426882,159,6,1,397116510,0,2,151,1191349530,31,6583048347575,181,5,1,595674765,0,2,149,992791275,53,6025558426882,183,6,1,397116510,0,3,181,1191349530,151,1191349530,55,6583048347575,191,7,1,198558255,0,3,183,1389907785,159,1389907785] ++ [63,7140538268268,223,7,1,198558255,0,2,159,1149084560852,95,3902429444851,255,8,1,0,0,3,223,1588466040,191,1588466040,127,4459919365544])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,149,151,159,181,183,191,223,255],27,255,-8376587445771,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,558879828478,0,4465478996684,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,149,151,159,181,183,191,223,255]⟩] (HAppend.hAppend [⟨1,558681270223,0,4465280438429,[(0, 198558255)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,149,151,159,181,183,191,223,255]⟩] [⟨2,558681270223,0,4465280438429,[(0, 198558255)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩])) (HAppend.hAppend [⟨3,558482711968,0,4464883321919,[(2, 397116510),(1, 397116510)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,558482711968,0,4464883321919,[(1, 397116510)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,149,151,159,181,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,558284153713,0,4464287647154,[(5, 595674765),(3, 595674765)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,558284153713,0,4464287647154,[(3, 595674765)],[11,15,31,47,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,558085595458,0,4463493414134,[(11, 794233020),(7, 794233020)],[15,31,47,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,558284153713,0,4464287647154,[(5, 5057500835843)],[21,23,31,53,55,63,95,127,149,151,159,181,183,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,558085595458,0,4463493414134,[(21, 794233020),(7, 5057699394098)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,557887037203,0,4462500622859,[(23, 992791275),(15, 992791275)],[31,63,95,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,558284153713,0,4464287647154,[(5, 595674765)],[37,39,47,53,55,63,127,181,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,558085595458,0,4463493414134,[(37, 794233020),(7, 794233020)],[39,47,55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,557887037203,0,4462500622859,[(39, 992791275),(15, 992791275)],[47,63,127,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,558085595458,0,4463493414134,[(37, 5057699394098),(21, 794233020)],[53,55,63,127,181,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,557887037203,0,4462500622859,[(53, 992791275),(39, 5057897952353),(23, 992791275)],[55,63,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,557688478948,0,4461309273329,[(55, 1191349530),(47, 1191349530),(31, 1191349530)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,557688478948,0,3904017910891,[(31, 1148886002597)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,557489920693,0,4459919365544,[(95, 1389907785),(63, 1389907785)],[127,255]⟩])) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨19,794233020,0,5162514630,[(21, 5468068506189)],[149,151,159,181,183,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,595674765,0,4169723355,[(149, 992791275),(23, 6025558426882)],[151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,397116510,0,2978373825,[(151, 1191349530),(31, 6583048347575)],[159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨22,595674765,0,4169723355,[(149, 992791275),(53, 6025558426882)],[181,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,397116510,0,2978373825,[(181, 1191349530),(151, 1191349530),(55, 6583048347575)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,198558255,0,1588466040,[(183, 1389907785),(159, 1389907785),(63, 7140538268268)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,198558255,0,1588466040,[(159, 1149084560852),(95, 3902429444851)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(223, 1588466040),(191, 1588466040),(127, 4459919365544)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,149,151,159,181,183,191,223]⟩
def initial : Sparse.Cells := [(26, 120, 86959443810040),(25, 23, 23514710009638),(24, 60, 106670358958294),(23, 18, 53221286236346),(22, 3, 7566293811779),(21, 14, 17100548133880),(20, 5, 12982017261257),(19, 1, 2149577571026),(18, 37, -208374484364340),(17, 9, -44794886979829),(16, 28, -163631023972556),(15, 10, -33167039108680),(14, 2, -6635393404286),(13, 9, -75362481647514),(12, 4, -33498407452884),(11, 1, -8375396096241),(10, 9, -55134861003202),(9, 4, -13270786808572),(8, 1, -3318490935163),(7, 5, -41873009316105),(6, 2, -16750792192482),(5, 3, -25126188288723),(4, 1, -8375991771006),(3, 2, -16751983542012),(2, 1, -8376388887516),(1, 1, -8376388887516),(0, 1, -8376587445771)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,72,[68,71]⟩]
def batchB001 : List Choice := [⟨5,45,[]⟩,⟨7,26,[25]⟩]
def batchB003 : List Choice := [⟨11,73,[1,27,30,32,46,49,56,62,67,68,71,72]⟩]
def batchB004 : List Choice := [⟨15,38,[1,15,18,25,28,33,36,37]⟩,⟨21,8,[]⟩,⟨23,6,[]⟩,⟨31,5,[4]⟩,⟨37,15,[14]⟩,⟨39,10,[9]⟩,⟨47,7,[6]⟩]
def batchB011 : List Choice := [⟨53,4,[]⟩,⟨55,3,[]⟩,⟨63,3,[2]⟩,⟨95,2,[]⟩,⟨127,2,[1]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB011)))⟩
end NOTTKernel.R08399

namespace NOTTKernel.R08399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08399

namespace NOTTKernel.R08399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08399

namespace NOTTKernel.R08399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08399

namespace NOTTKernel.R08399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08399

namespace NOTTKernel.R08399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08399

namespace NOTTKernel.R08399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08399

namespace NOTTKernel.R08399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08399

namespace NOTTKernel.R08399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08399

namespace NOTTKernel.R08399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB004 passB011)))
end NOTTKernel.R08399

namespace NOTTKernel.R08399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,21],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08399
