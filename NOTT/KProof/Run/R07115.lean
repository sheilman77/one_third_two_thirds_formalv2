import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07115
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,7,71],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10096369212848,[],[[41892794093220000,7,5,6],[2018854452290000000000,5,6,7],[810720590678000,12,4,6],[149057277385500000000,25,7,20,173],[120461516060000000,1,0],[120461516060000000,1,1],[120461516060000000,1,2],[120461516060000000,1,3],[120461516060000000,1,4],[120461516060000000,1,5],[120461516060000000,1,6],[120461516060000000,1,7]]⟩
def wire : List Int := (([8,1,-23849664831823,25,0,0,0,3077514760557,0,0,1,1,1,3065468608951,0,1,0,12046151606,2,1,1,3065468608951,0,1,0,12046151606,3,2,1,3053422457345,0,2,2,24092303212,1,24092303212,5,2,1,3053422457345,0,1,1,24092303212,7,3,1,6101476155216] ++ ([0,2,5,-9144161093613,3,-9144161093613,11,3,1,3041376305739,0,1,3,36138454818,15,4,1,6089430003610,0,2,11,-12192214791484,7,48184606424,21,3,1,2230655715061,0,1,5,2468300226852,23,4,1,5278709412932,0,2,21,-12192214791484,7,3291066969136,31,5,1,5266663261326,0,2] ++ [23,60230758030,15,4113833711420,47,5,1,846859045496,0,1,15,26212854790570,63,6,1,24092303212,0,2,47,4936600453704,31,31455425748684,71,4,1,7051721099030,0,1,7,-3800979775256,79,5,1,7039674947424,0,2,71,60230758030,15,-4751224719070,87,5,1,6228954356746,0,2,71,4113833711420])) ++ ([23,-4751224719070,95,6,1,6216908205140,0,3,87,72276909636,79,4936600453704,31,-5701469662884,111,6,1,1797103989310,0,2,79,31455425748684,47,-5701469662884,127,7,1,974337247026,0,3,111,5759367195988,95,36697996706798,63,-6651714606698,199,5,1,6077383852004,0,1,71,4871686235130,207,6,1,6065337700398] ++ ([0,2,199,72276909636,79,5846023482156,215,6,1,5254617109720,0,2,199,4936600453704,87,5846023482156,223,7,1,5242570958114,0,3,215,84323061242,207,5759367195988,95,6820360729182,239,7,1,822766742284,0,2,207,36697996706798,111,6820360729182,255,8,1,0,0,3,239,6582133938272,223,41940567664912] ++ [127,7794697976208])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255],25,255,-23849664831823,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3077514760557,0,20172500731936,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] [⟨1,3065468608951,0,20160454580330,[(0, 12046151606)],[1,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩]) (HAppend.hAppend [⟨2,3065468608951,0,20160454580330,[(0, 12046151606)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨3,3053422457345,0,20136362277118,[(2, 24092303212),(1, 24092303212)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3053422457345,0,22934725311592,[(1, 24092303212)],[5,7,15,21,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6101476155216,0,32340623220208,[(5, -9144161093613),(3, -9144161093613)],[7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,3041376305739,0,20100223822300,[(3, 36138454818)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6089430003610,0,32292438613784,[(11, -12192214791484),(7, 48184606424)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2230655715061,0,20466425084740,[(5, 2468300226852)],[21,23,31,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5278709412932,0,32658639876224,[(21, -12192214791484),(7, 3291066969136)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,5266663261326,0,32598409118194,[(23, 60230758030),(15, 4113833711420)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,846859045496,0,6079583823214,[(15, 26212854790570)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,24092303212,0,1142983369510,[(47, 4936600453704),(31, 31455425748684)],[63,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,7051721099030,0,44918151174168,[(7, -3800979775256)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,7039674947424,0,44857920416138,[(71, 60230758030),(15, -4751224719070)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6228954356746,0,44564971592642,[(71, 4113833711420),(23, -4751224719070)],[87,95,127,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,6216908205140,0,44492694683006,[(87, 72276909636),(79, 4936600453704),(31, -5701469662884)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,1797103989310,0,13402494667454,[(79, 31455425748684),(47, -5701469662884)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,974337247026,0,7794697976208,[(111, 5759367195988),(95, 36697996706798),(63, -6651714606698)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 71 (default : Site)) (HAppend.hAppend [⟨19,6077383852004,0,43352407554706,[(71, 4871686235130)],[199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,6065337700398,0,43280130645070,[(199, 72276909636),(79, 5846023482156)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5254617109720,0,42024890726154,[(199, 4936600453704),(87, 5846023482156)],[215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,5242570958114,0,41940567664912,[(215, 84323061242),(207, 5759367195988),(95, 6820360729182)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,822766742284,0,6582133938272,[(207, 36697996706798),(111, 6820360729182)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 6582133938272),(223, 41940567664912),(127, 7794697976208)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(24, 120, 1138157696915462),(23, 24, 18161052258434),(22, 45, -1232421082328169),(21, 10, -279405679221753),(20, 11, -353195071524882),(19, 3, -95660943032232),(18, 51, -90408629240979),(17, 13, -120986529470828),(16, 24, -827705258850190),(15, 7, -239476701925725),(14, 8, -304519147078806),(13, 3, -110276001737622),(12, 14, -4216530937185),(11, 5, -39603440067074),(10, 9, -272394924876787),(9, 4, -122537302446083),(8, 1, -21345226150153),(7, 5, -170667714019924),(6, 2, -47554775844374),(5, 3, -98873062411854),(4, 1, -23813526377005),(3, 2, -47627052754010),(2, 1, -23837618680217),(1, 1, -23837618680217),(0, 1, -23849664831823)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,3,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,3,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07115

namespace NOTTKernel.R07115
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07115

namespace NOTTKernel.R07115
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07115

namespace NOTTKernel.R07115
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07115

namespace NOTTKernel.R07115
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07115

namespace NOTTKernel.R07115
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07115

namespace NOTTKernel.R07115
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,7,71],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07115
