import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,13,79],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039187915263,[],[[143459918973600000,4,1,2],[28027599189270000,7,4,5],[261086159192100000,4,5,6],[366408017250000000000,5,3,6],[540917707494000000000,5,6,7],[2244453574671000000,27,8688],[48984894080000000,1,0],[48984894080000000,1,1],[48984894080000000,1,2],[48984894080000000,1,3],[48984894080000000,1,4],[48984894080000000,1,5],[48984894080000000,1,6],[48984894080000000,1,7]]⟩
def wire : List Int := (([8,6,-17222434685251,25,0,0,0,2388080310943,-13466721448026,0,1,1,0,2854028659798,-13466721448026,1,0,-465948348855,2,1,1,844143810787,0,1,0,1543936500156,3,2,1,1310092159642,0,2,2,-931896697710,1,3087873000312,5,2,1,4179290539114,-13466721448026,1,1,-2650523758632,7,3,1,3522050740700] ++ ([0,2,5,1971719395242,3,-6635875743174,9,2,1,2116314135890,-13466721448026,1,1,1475429047816,11,3,1,572377635734,0,2,9,4631809500468,3,2213143571724,13,3,1,4172564446592,-13466721448026,2,9,-6168750932106,5,20178277566,15,4,1,3515324648178,0,3,13,2628959193656,11,-11771788049776,7,26904370088,23,4] ++ [1,17766354516,0,1,7,14017137544736,31,5,1,11040261994,0,2,23,33630462610,15,17521421930920,39,4,1,3518979854407,0,1,7,12283545172,47,5,1,3512253761885,0,2,39,33630462610,15,15354431465,55,5,1,14695468223,0,2,39,17521421930920,23,15354431465,63,6,1,7969375701])) ++ ([0,3,55,40356555132,47,21025706317104,31,18425317758,77,4,1,5873029427476,-13466721448026,1,13,-6801859923536,79,5,1,5215789629062,0,2,77,3286198992070,15,-8502324904420,95,6,1,1711505242878,0,2,79,21025706317104,31,-10202789885304,111,6,1,5212718742769,0,2,79,18425317758,47,-10202789885304,127,7] ++ ([1,1708434356585,0,3,111,24529990703288,95,21496204051,63,-11903254866188,207,6,1,3507355272477,0,1,79,10250606139510,223,7,1,3070886293,0,2,207,24529990703288,95,11959040496095,239,7,1,3504284386184,0,2,207,21496204051,111,11959040496095,255,8,1,0,0,3,239,28034275089472,223,24567090344] ++ [127,13667474852680])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,207,223,239,255],25,255,-17222434685251,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2388080310943,-13466721448026,9807749767753,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,207,223,239,255]⟩] [⟨1,2854028659798,-13466721448026,12283582965619,[(0, -465948348855)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,844143810787,0,8263813267597,[(0, 1543936500156)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,1310092159642,0,9195709965307,[(2, -931896697710),(1, 3087873000312)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4179290539114,-13466721448026,17803305103723,[(1, -2650523758632)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3522050740700,0,15831585708481,[(5, 1971719395242),(3, -6635875743174)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2116314135890,-13466721448026,12162261082747,[(1, 1475429047816)],[9,11,13,15,31,47,63,77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,572377635734,0,7530451582279,[(9, 4631809500468),(3, 2213143571724)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4172564446592,-13466721448026,21931198825711,[(9, -6168750932106),(5, 20178277566)],[13,15,31,47,63,77,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3515324648178,0,19302239632055,[(13, 2628959193656),(11, -11771788049776),(7, 26904370088)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,17766354516,0,1814448163745,[(7, 14017137544736)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,11040261994,0,1780817701135,[(23, 33630462610),(15, 17521421930920)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,3518979854407,0,19325998472544,[(7, 12283545172)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3512253761885,0,22789926303596,[(39, 33630462610),(15, 15354431465)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,14695468223,0,1804576541624,[(39, 17521421930920),(23, 15354431465)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,7969375701,0,1764219986492,[(55, 40356555132),(47, 21025706317104),(31, 18425317758)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨16,5873029427476,-13466721448026,36295512895613,[(13, -6801859923536)],[77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,5215789629062,0,33009313903543,[(77, 3286198992070),(15, -8502324904420)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,1711505242878,0,11983607586439,[(79, 21025706317104),(31, -10202789885304)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,5212718742769,0,38197465555968,[(79, 18425317758),(47, -10202789885304)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,1708434356585,0,13667474852680,[(111, 24529990703288),(95, 21496204051),(63, -11903254866188)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨21,3507355272477,0,24554557793632,[(79, 10250606139510)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,3070886293,0,24567090344,[(207, 24529990703288),(95, 11959040496095)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,3504284386184,0,28034275089472,[(207, 21496204051),(111, 11959040496095)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 28034275089472),(223, 24567090344),(127, 13667474852680)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(24, 132, 511768813679204),(23, 31, -577953853530464),(22, 31, 59267003449698),(21, 10, -189137065281496),(20, 70, -796091683501926),(19, 21, -640171600707473),(18, 21, -248035688719681),(17, 10, -291643126676596),(16, 2, -83237596176692),(15, 28, -90174482875627),(14, 6, -31001095244007),(13, 11, -236482038470113),(12, 3, -62812993164927),(11, 11, -54418936475781),(10, 3, -20798431166235),(9, 8, -173892772144736),(8, 2, -69633876329620),(7, 3, -38365762258973),(6, 1, -29679675434316),(5, 3, -62849843800443),(4, 1, -33805628240764),(3, 2, -31210904916599),(2, 1, -15678498185095),(1, 1, -31155104482132),(0, 1, -30689156133277)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,72,[]⟩]
def batchB001 : List Choice := [⟨3,41,[]⟩]
def batchB002 : List Choice := [⟨5,64,[]⟩,⟨7,22,[]⟩]
def batchB004 : List Choice := [⟨9,27,[]⟩,⟨11,5,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨23,42,[1,2,32]⟩,⟨31,4,[]⟩]
def batchB010 : List Choice := [⟨39,4,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB010)))⟩
end NOTTKernel.R05747

namespace NOTTKernel.R05747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05747

namespace NOTTKernel.R05747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05747

namespace NOTTKernel.R05747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05747

namespace NOTTKernel.R05747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05747

namespace NOTTKernel.R05747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05747

namespace NOTTKernel.R05747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05747

namespace NOTTKernel.R05747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05747

namespace NOTTKernel.R05747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05747

namespace NOTTKernel.R05747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB010)))
end NOTTKernel.R05747

namespace NOTTKernel.R05747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,13,79],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05747
