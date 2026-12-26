import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,7,103],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010156440688,[],[[111521424037400000,0,4,5],[88253445665100000,4,3,4],[199926930428900000,4,4,5],[311600415192600000,4,5,6],[20005388593750000000,1,7],[887708542471000000000,5,6,7],[12695550860000000,1,0],[12695550860000000,1,1],[12695550860000000,1,2],[12695550860000000,1,3],[12695550860000000,1,4],[12695550860000000,1,5],[12695550860000000,1,6]]⟩
def wire : List Int := (([8,2,-16812276935287,32,0,0,0,2009425744973,0,0,1,1,0,2072404698332,0,1,0,-62978953359,2,1,1,2008156189887,0,1,0,1269555086,3,2,1,2280930457043,0,2,2,-545548534312,1,-417051517422,5,2,1,2443527050859,0,1,1,-742244705054,7,3,1,3766606454302] ++ ([0,2,5,-3969238210329,3,-4457027991777,9,2,1,1124352178151,0,1,1,1896105040362,11,3,1,1332877936862,0,2,9,-625577276133,3,2844157560543,13,3,1,1495474530678,0,2,9,-1113367057581,5,2844157560543,15,4,1,2818553934121,0,3,13,-5292317613772,11,-5942703989036,7,3792210080724,19,3] ++ [1,953130740523,0,1,3,3983399149560,23,4,1,2438806737782,0,2,19,-5942703989036,7,5311198866080,27,4,1,5078220342,0,2,19,3792210080724,11,5311198866080,31,5,1,1490754217601,0,3,27,-7428379986295,23,4740262600905,15,6638998582600,37,3,1,953130740524,0,1,5,5586403171379,39,4])) ++ (([1,2276210143967,0,2,37,-5292317613772,7,7076799481714,45,4,1,5078220343,0,2,37,3792210080724,13,7076799481714,47,5,1,1328157623786,0,3,45,-6615397017215,39,4740262600905,15,8567195792049,55,5,1,948410427447,0,2,39,6638998582600,23,7451981551675,63,6,1,357907266,0,3,55,5688315121086] ++ [47,7966798299120,31,8942377862010,71,4,1,4879078863940,0,1,7,-4449889638552,79,5,1,3931026343759,0,2,71,4740262600905,15,-5562362048190,87,5,1,3551279147420,0,2,71,6638998582600,23,-5562362048190,95,6,1,2603226627239,0,3,87,5688315121086,79,7966798299120,31,-6674834457828,103,5,1,3388682553605]) ++ ([0,2,71,8567195792049,39,-5562362048190,111,6,1,2440630033424,0,3,103,5688315121086,79,10057592102384,47,-6674834457828,119,6,1,2060882837085,0,3,103,7966798299120,87,8942377862010,55,-6674834457828,127,7,1,1112830316904,0,4,119,6636367641267,111,9294598015640,95,10432774172345,63,-7787306867466,231,6,1,2275852236701] ++ [0,1,103,6676981901424,239,7,1,1327799716520,0,2,231,6636367641267,111,7789812218328,247,7,1,948052520181,0,2,231,9294598015640,119,7789812218328,255,8,1,0,0,3,247,7584420161448,239,10622397732160,127,8902642535232])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255],32,255,-16812276935287,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2009425744973,0,9148081220431,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend [⟨1,2072404698332,0,9211060173790,[(0, -62978953359)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] [⟨2,2008156189887,0,9859394239453,[(0, 1269555086)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2280930457043,0,10404942773765,[(2, -545548534312),(1, -417051517422)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2443527050859,0,11845350201774,[(1, -742244705054)],[5,7,13,15,23,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3766606454302,0,19566831206607,[(5, -3969238210329),(3, -4457027991777)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1124352178151,0,7314955133428,[(1, 1896105040362)],[9,11,13,15,27,31,45,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1332877936862,0,7940532409561,[(9, -625577276133),(3, 2844157560543)],[11,15,27,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1495474530678,0,9543536431385,[(9, -1113367057581),(5, 2844157560543)],[13,15,31,45,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2818553934121,0,16696712112376,[(13, -5292317613772),(11, -5942703989036),(7, 3792210080724)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,953130740523,0,6421543624205,[(3, 3983399149560)],[19,23,27,31,55,63,87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,2438806737782,0,14255632340527,[(19, -5942703989036),(7, 5311198866080)],[23,31,55,63,87,95,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,5078220342,0,2629333543481,[(19, 3792210080724),(11, 5311198866080)],[27,31,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1490754217601,0,10057713529776,[(27, -7428379986295),(23, 4740262600905),(15, 6638998582600)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,953130740524,0,6258947030395,[(5, 5586403171379)],[37,39,45,47,55,63,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,2276210143967,0,13442649371452,[(37, -5292317613772),(7, 7076799481714)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,5078220343,0,2466736949671,[(37, 3792210080724),(13, 7076799481714)],[45,47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,1328157623786,0,9082133966886,[(45, -6615397017215),(39, 4740262600905),(15, 8567195792049)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,948410427447,0,6803650788852,[(39, 6638998582600),(23, 7451981551675)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,357907266,0,1115335667766,[(55, 5688315121086),(47, 7966798299120),(31, 8942377862010)],[63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4879078863940,0,30955608824386,[(7, -4449889638552)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,3931026343759,0,27302215006697,[(71, 4740262600905),(15, -5562362048190)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,3551279147420,0,24316610241786,[(71, 6638998582600),(23, -5562362048190)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,2603226627239,0,19335416707577,[(87, 5688315121086),(79, 7966798299120),(31, -6674834457828)],[95,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,3388682553605,0,23341030678896,[(71, 8567195792049),(39, -5562362048190)],[103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2440630033424,0,18197240550872,[(103, 5688315121086),(79, 10057592102384),(47, -6674834457828)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,2060882837085,0,15374232379776,[(103, 7966798299120),(87, 8942377862010),(55, -6674834457828)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1112830316904,0,8902642535232,[(119, 6636367641267),(111, 9294598015640),(95, 10432774172345),(63, -7787306867466)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 103 (default : Site)) [⟨28,2275852236701,0,16879018177088,[(103, 6676981901424)],[231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,1327799716520,0,10622397732160,[(231, 6636367641267),(111, 7789812218328)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,948052520181,0,7584420161448,[(231, 9294598015640),(119, 7789812218328)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,0,0,0,[(247, 7584420161448),(239, 10622397732160),(127, 8902642535232)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,71,79,87,95,103,111,119,127,231,239,247]⟩
def initial : Sparse.Cells := [(31, 207, 194027095867288),(30, 31, -165978054696532),(29, 40, -314545931550749),(28, 7, -89550989229580),(27, 136, -1196221236968271),(26, 24, -328444744816304),(25, 33, -528513319014862),(24, 7, -136289862539548),(23, 37, -681036111623396),(22, 8, -174177676026427),(21, 11, -266394347930203),(20, 3, -78499327023820),(19, 42, -183167375363430),(18, 9, -85210307119797),(17, 15, -176158310651517),(16, 3, -24951149317191),(15, 4, -61242674699115),(14, 1, -12031097422321),(13, 18, -253458369684870),(12, 5, -47729324585685),(11, 5, -87783534509457),(10, 2, -26682065021461),(9, 8, -157616912323578),(8, 2, -30865860939022),(7, 3, -44565276323912),(6, 1, -14979150848284),(5, 3, -65149658108164),(4, 1, -17617500593700),(3, 2, -34648863320581),(2, 1, -16811007380201),(1, 1, -16875255888646),(0, 1, -16812276935287)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,37,[]⟩,⟨3,29,[]⟩,⟨5,23,[]⟩]
def batchB003 : List Choice := [⟨7,8,[]⟩,⟨9,44,[]⟩,⟨11,17,[]⟩,⟨13,15,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨19,23,[]⟩,⟨23,12,[]⟩,⟨27,8,[]⟩,⟨31,4,[]⟩,⟨37,19,[]⟩,⟨39,6,[]⟩,⟨45,8,[]⟩,⟨47,4,[]⟩]
def batchB016 : List Choice := [⟨55,4,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB003) (HAppend.hAppend batchB008 batchB016))⟩
end NOTTKernel.R02282

namespace NOTTKernel.R02282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02282

namespace NOTTKernel.R02282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02282

namespace NOTTKernel.R02282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02282

namespace NOTTKernel.R02282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02282

namespace NOTTKernel.R02282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02282

namespace NOTTKernel.R02282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02282

namespace NOTTKernel.R02282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02282

namespace NOTTKernel.R02282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB003) (Sparse.both passB008 passB016))
end NOTTKernel.R02282

namespace NOTTKernel.R02282
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,7,103],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02282
