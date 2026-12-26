import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,7,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016924833040,[],[[109635978630000000,4,3,4],[227760789891800000,4,4,5],[33130161573910000,7,5,6],[22797235030480000000,1,7],[1035408258473000000000,5,6,7],[21156041300000000,1,0],[21156041300000000,1,1],[21156041300000000,1,2],[21156041300000000,1,3],[21156041300000000,1,4],[21156041300000000,1,5],[21156041300000000,1,6]]⟩
def wire : List Int := (([8,2,-19001722099888,31,0,0,0,2294532731954,0,0,1,1,0,2372232120267,0,1,0,-77699388313,2,1,1,2538041975308,0,1,0,-243509243354,3,2,1,2615741363621,0,2,2,-155398776626,1,-487018486708,5,2,1,2370116516137,0,1,1,4231208260,7,3,1,4638294038926] ++ ([0,2,5,-6804532568367,3,-6067658025915,9,2,1,1193941737395,0,1,1,2356580765744,11,3,1,1437450980749,0,2,9,-730527730062,3,3534871148616,13,3,1,1191826133265,0,2,9,6346812390,5,3534871148616,15,4,1,3460003656054,0,3,13,-9072710091156,11,-8090210701220,7,4713161531488,18,2] ++ [1,1109053411077,0,1,2,2857977128462,19,3,1,1186752799390,0,2,18,-233098164939,3,4286965692693,23,4,1,3209305474695,0,2,19,-8090210701220,7,5715954256924,27,4,1,8462416518,0,2,19,4713161531488,11,5715954256924,31,5,1,2031015091823,0,3,27,-10112763376525,23,5891451914360,15,7144942821155])) ++ (([39,4,1,2611510155363,0,1,7,8107135534252,47,5,1,1433219772491,0,2,39,5891451914360,15,10133919417815,55,5,1,1182521591132,0,2,39,7144942821155,23,10133919417815,63,6,1,4231208260,0,3,55,7069742297232,47,8573931385386,31,12160703301378,71,4,1,5878378075241,0,1,7,-4960336145260] ++ [79,5,1,4700087692369,0,2,71,5891451914360,15,-6200420181575,87,5,1,4449389511010,0,2,71,7144942821155,23,-6200420181575,95,6,1,3271099128138,0,3,87,7069742297232,79,8573931385386,31,-7440504217890,103,5,1,3851594191678,0,2,71,10133919417815,39,-6200420181575,111,6,1,2673303808806,0,3]) ++ ([103,7069742297232,79,12160703301378,47,-7440504217890,119,6,1,2422605627447,0,3,103,8573931385386,87,12160703301378,55,-7440504217890,127,7,1,1244315244575,0,4,119,8248032680104,111,10002919949617,95,14187487184941,63,-8680588254205,207,6,1,3455772447794,0,1,79,7465891467450,223,7,1,2026783883563,0,2,207,10002919949617] ++ [95,8710206712025,239,7,1,1428988564231,0,2,207,14187487184941,111,8710206712025,255,8,1,0,0,3,239,11431908513848,223,16214271068504,127,9954521956600])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255],31,255,-19001722099888,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2294532731954,0,10416404878905,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2372232120267,0,10663880919854,[(0, -77699388313)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] [⟨2,2538041975308,0,10659914122259,[(0, -243509243354)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2615741363621,0,12322000851429,[(2, -155398776626),(1, -487018486708)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2370116516137,0,14443945563056,[(1, 4231208260)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4638294038926,0,23595754355034,[(5, -6804532568367),(3, -6067658025915)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1193941737395,0,8307300154110,[(1, 2356580765744)],[9,11,13,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1437450980749,0,9037827884172,[(9, -730527730062),(3, 3534871148616)],[11,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1191826133265,0,10909074414440,[(9, 6346812390),(5, 3534871148616)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3460003656054,0,19981784505596,[(13, -9072710091156),(11, -8090210701220),(7, 4713161531488)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1109053411077,0,7801936993797,[(2, 2857977128462)],[18,19,23,27,31,55,63,87,95,119,127,223,255]⟩] [⟨11,1186752799390,0,8035035158736,[(18, -233098164939),(3, 4286965692693)],[19,23,27,31,55,63,87,95,119,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3209305474695,0,18477595417442,[(19, -8090210701220),(7, 5715954256924)],[23,31,55,63,87,95,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,8462416518,0,3321873627248,[(19, 4713161531488),(11, 5715954256924)],[27,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,2031015091823,0,13434637003773,[(27, -10112763376525),(23, 5891451914360),(15, 7144942821155)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,2611510155363,0,15488618820782,[(7, 8107135534252)],[39,47,55,63,103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,1433219772491,0,9847865087781,[(39, 5891451914360),(15, 10133919417815)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1182521591132,0,8343675999627,[(39, 7144942821155),(23, 10133919417815)],[55,63,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,4231208260,0,1273933702395,[(55, 7069742297232),(47, 8573931385386),(31, 12160703301378)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5878378075241,0,36910405439905,[(7, -4960336145260)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,4700087692369,0,32118145207595,[(71, 5891451914360),(15, -6200420181575)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,4449389511010,0,30363257938082,[(71, 7144942821155),(23, -6200420181575)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,3271099128138,0,24142009141541,[(87, 7069742297232),(79, 8573931385386),(31, -7440504217890)],[95,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,3851594191678,0,26776486022090,[(71, 10133919417815),(39, -6200420181575)],[103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,2673303808806,0,19957441906217,[(103, 7069742297232),(79, 12160703301378),(47, -7440504217890)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2422605627447,0,18202554636704,[(103, 8573931385386),(87, 12160703301378),(55, -7440504217890)],[119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1244315244575,0,9954521956600,[(119, 8248032680104),(111, 10002919949617),(95, 14187487184941),(63, -8680588254205)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨27,3455772447794,0,25619395698789,[(79, 7465891467450)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,2026783883563,0,16214271068504,[(207, 10002919949617),(95, 8710206712025)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,1428988564231,0,11431908513848,[(207, 14187487184941),(111, 8710206712025)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 11431908513848),(223, 16214271068504),(127, 9954521956600)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239]⟩
def initial : Sparse.Cells := [(30, 222, 352259634930183),(29, 39, -318407520819999),(28, 51, -661599483656990),(27, 11, -228533502976144),(26, 132, -1254502515397804),(25, 24, -379087848362736),(24, 28, -489822164814906),(23, 6, -132723322114134),(22, 40, -891506368607633),(21, 9, -238749179473593),(20, 11, -310658309118094),(19, 3, -91863117430695),(18, 40, -192396633753741),(17, 9, -101540726838717),(16, 11, -140781177284438),(15, 3, -52660702392159),(14, 20, -351229721572480),(13, 6, -65076839973938),(12, 6, -131118369416913),(11, 3, -47013491089110),(10, 1, -16387254214780),(9, 8, -186866185977879),(8, 2, -32256813041392),(7, 3, -49350696250064),(6, 1, -16722840722457),(5, 3, -76982108994915),(4, 1, -19075190279941),(3, 2, -38967070094777),(2, 1, -19245231343242),(1, 1, -19079421488201),(0, 1, -19001722099888)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,47,[]⟩,⟨3,23,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,29,[]⟩,⟨11,17,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨18,33,[]⟩]
def batchB009 : List Choice := [⟨19,23,[]⟩,⟨23,4,[]⟩,⟨27,8,[]⟩,⟨31,4,[]⟩,⟨39,4,[]⟩,⟨47,4,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB009))⟩
end NOTTKernel.R02017

namespace NOTTKernel.R02017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02017

namespace NOTTKernel.R02017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02017

namespace NOTTKernel.R02017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02017

namespace NOTTKernel.R02017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02017

namespace NOTTKernel.R02017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02017

namespace NOTTKernel.R02017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02017

namespace NOTTKernel.R02017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB009))
end NOTTKernel.R02017

namespace NOTTKernel.R02017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,7,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02017
