import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,7],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020219488792,[],[[30495697339670000,7,5,6],[33398963011550000,7,6,7],[3610533964878000000,27,8688],[25274360990000000,1,0],[25274360990000000,1,1],[25274360990000000,1,2],[25274360990000000,1,3],[25274360990000000,1,4],[25274360990000000,1,5],[25274360990000000,1,6],[25274360990000000,1,7]]⟩
def wire : List Int := (([8,6,-28662454292070,24,0,0,0,3630753453668,-21663203789268,0,1,1,0,3628226017569,-21663203789268,1,0,2527436099,2,1,1,3628226017569,0,1,0,2527436099,3,2,1,3625698581470,0,2,2,5054872198,1,5054872198,5,2,1,3625698581470,-21663203789268,1,1,5054872198,7,3,1,4453302371024] ++ [0,2,5,-2482811368662,3,-2482811368662,9,2,1,3625698581470,-21663203789268,1,1,5054872198,11,3,1,3623171145371,0,2,9,7582308297,3,7582308297,13,3,1,3623171145371,-21663203789268,2,9,7582308297,5,7582308297,15,4,1,4450774934925,0,3,13,-3310415158216,11,-3310415158216,7,10109744396,23,4]) ++ ([1,5208745492303,0,1,7,-3021772485116,31,5,1,5206218056204,0,2,23,12637180495,15,-3777215606395,63,6,1,1396150328761,0,1,31,22860406364658,87,5,1,4085760263364,0,1,23,5614926144695,95,6,1,4083232827265,0,2,87,15164616594,31,6737911373634,127,7,1,273165099822,0,2] ++ ([95,26670474092101,63,7860896602573,135,4,1,4180137271202,0,1,7,1092660399288,143,5,1,4177609835103,0,2,135,12637180495,15,1365825499110,151,5,1,4935580392481,0,2,135,-3777215606395,23,1365825499110,159,6,1,4933052956382,0,3,151,15164616594,143,-4532658727674,31,1638990598932,191,7,1,1122985228939] ++ [0,2,159,26670474092101,63,1912155698754,215,6,1,3812595163542,0,2,151,6737911373634,87,1638990598932,223,7,1,3810067727443,0,3,215,17692052693,159,7860896602573,95,1912155698754,255,8,1,0,0,3,223,30480541819544,191,8983881831512,127,2185320798576])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255],24,255,-28662454292070,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3630753453668,-21663203789268,25834157617790,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩] [⟨1,3628226017569,-21663203789268,25831630181691,[(0, 2527436099)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩]) (HAppend.hAppend [⟨2,3628226017569,0,25831630181691,[(0, 2527436099)],[2,3,7,11,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩] (HAppend.hAppend [⟨3,3625698581470,0,25826575309493,[(2, 5054872198),(1, 5054872198)],[3,7,11,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3625698581470,-21663203789268,25826575309493,[(1, 5054872198)],[5,7,13,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4453302371024,0,29139517903808,[(5, -2482811368662),(3, -2482811368662)],[7,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3625698581470,-21663203789268,25826575309493,[(1, 5054872198)],[9,11,13,15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3623171145371,0,25818993001196,[(9, 7582308297),(3, 7582308297)],[11,15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3623171145371,-21663203789268,25818993001196,[(9, 7582308297),(5, 7582308297)],[13,15,31,63,95,127,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4450774934925,0,29129408159412,[(13, -3310415158216),(11, -3310415158216),(7, 10109744396)],[15,31,63,95,127,143,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5208745492303,0,32919260946302,[(7, -3021772485116)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,5206218056204,0,32906623765807,[(23, 12637180495),(15, -3777215606395)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,1396150328761,0,10046217401149,[(31, 22860406364658)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,4085760263364,0,28870959507271,[(23, 5614926144695)],[87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,4083232827265,0,28855794890677,[(87, 15164616594),(31, 6737911373634)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,273165099822,0,2185320798576,[(95, 26670474092101),(63, 7860896602573)],[127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4180137271202,0,31134334376434,[(7, 1092660399288)],[135,143,151,159,191,215,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4177609835103,0,31121697195939,[(135, 12637180495),(15, 1365825499110)],[143,159,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,4935580392481,0,35669520540207,[(135, -3777215606395),(23, 1365825499110)],[151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,4933052956382,0,35654355923613,[(151, 15164616594),(143, -4532658727674),(31, 1638990598932)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,1122985228939,0,8983881831512,[(159, 26670474092101),(63, 1912155698754)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨21,3812595163542,0,30498233872237,[(151, 6737911373634),(87, 1638990598932)],[215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,3810067727443,0,30480541819544,[(215, 17692052693),(159, 7860896602573),(95, 1912155698754)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 30480541819544),(191, 8983881831512),(127, 2185320798576)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,87,95,127,135,143,151,159,191,215,223]⟩
def initial : Sparse.Cells := [(23, 115, 231226000206893),(22, 51, -1340160931081902),(21, 9, -240136755733917),(20, 39, -316316161081650),(19, 28, -949758192543105),(18, 6, -199847606693949),(17, 11, -332341798317653),(16, 3, -90135068859441),(15, 25, -71808951819667),(14, 14, -397300495933717),(13, 3, -85633589078568),(12, 11, -134364955803667),(11, 11, -385829425814905),(10, 3, -102478367512653),(9, 8, -253171244992577),(8, 2, -100620986929488),(7, 3, -85941869026428),(6, 1, -50318075773041),(5, 3, -93413050057305),(4, 1, -50318075773041),(3, 2, -57309743967546),(2, 1, -28659926855971),(1, 1, -50323130645239),(0, 1, -50325658081338)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,11,[]⟩,⟨7,0,[]⟩,⟨9,10,[]⟩,⟨11,0,[]⟩,⟨13,4,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,3,[2]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,2,[1]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06500

namespace NOTTKernel.R06500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06500

namespace NOTTKernel.R06500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06500

namespace NOTTKernel.R06500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06500

namespace NOTTKernel.R06500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06500

namespace NOTTKernel.R06500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06500

namespace NOTTKernel.R06500
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,7],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06500
