import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,11,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008104933353,[],[[101056351832300000,4,4,5],[111636127298300000,4,5,6],[2221833722692000000000,5,6,7],[3419383244638000,12,3,6],[111592912068250000000,25,7,20,173],[10131166690000000,1,0],[10131166690000000,1,1],[10131166690000000,1,2],[10131166690000000,1,3],[10131166690000000,1,4],[10131166690000000,1,5],[10131166690000000,1,6],[10131166690000000,1,7]]⟩
def wire : List Int := (([8,1,-10814172624288,21,0,0,0,2239963174714,0,0,1,1,1,2238950058045,0,1,0,1013116669,2,1,1,2238950058045,0,1,0,1013116669,3,2,1,2237936941376,0,2,2,2026233338,1,2026233338,5,2,1,2311505965510,0,1,1,-145111814930,7,3,1,2465332973649] ++ [0,2,5,-461481024417,3,-682188096819,11,3,1,1120645403435,0,1,3,3351874613823,15,4,1,1348041435708,0,2,11,-909584129092,7,4469166151764,21,3,1,1226360306385,0,1,5,3255436977375,23,4,1,1380187314524,0,2,21,-615308032556,7,4340582636500,31,5,1,262895776583,0,2]) ++ ([23,5586457689705,15,5425728295625,39,4,1,2203681977513,0,1,7,1046603984544,47,5,1,1086390439572,0,2,39,5586457689705,15,1308254980680,55,5,1,1118536318388,0,2,39,5425728295625,23,1308254980680,63,6,1,1244780447,0,3,55,6703749227646,47,6510873954750,31,1569905976816,75,4,1,1130438258330] ++ ([0,1,11,-39171419580,79,5,1,1357834290603,0,2,75,-1136980161365,15,-48964274475,95,6,1,272688631478,0,2,79,6510873954750,31,-58757129370,111,6,1,1096183294467,0,2,79,1569905976816,47,-58757129370,127,7,1,11037635342,0,3,111,7596019613875,95,1831556972952,63,-68549984265,255,8] ++ [1,0,0,1,127,88301082736])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,255],21,255,-10814172624288,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2239963174714,0,9460715205650,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,255]⟩] [⟨1,2238950058045,0,9459702088981,[(0, 1013116669)],[1,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,2238950058045,0,9459702088981,[(0, 1013116669)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] [⟨3,2237936941376,0,9457675855643,[(2, 2026233338),(1, 2026233338)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2311505965510,0,9816243709811,[(1, -145111814930)],[5,7,15,21,23,31,39,47,55,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2465332973649,0,11484551522676,[(5, -461481024417),(3, -682188096819)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1120645403435,0,6105801241820,[(3, 3351874613823)],[11,15,31,47,63,75,79,95,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,1348041435708,0,7015385370912,[(11, -909584129092),(7, 4469166151764)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1226360306385,0,6560806732436,[(5, 3255436977375)],[21,23,31,55,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1380187314524,0,7176114764992,[(21, -615308032556),(7, 4340582636500)],[23,31,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,262895776583,0,1589657075287,[(23, 5586457689705),(15, 5425728295625)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,2203681977513,0,12117082742926,[(7, 1046603984544)],[39,47,55,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,1086390439572,0,6530625053221,[(39, 5586457689705),(15, 1308254980680)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1118536318388,0,6723500326117,[(39, 5425728295625),(23, 1308254980680)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,1244780447,0,19751098471,[(55, 6703749227646),(47, 6510873954750),(31, 1569905976816)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨15,1130438258330,0,7293751849073,[(11, -39171419580)],[75,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,1357834290603,0,8430732010438,[(75, -1136980161365),(15, -48964274475)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,272688631478,0,1919858055688,[(79, 6510873954750),(31, -58757129370)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1096183294467,0,7684320696611,[(79, 1569905976816),(47, -58757129370)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,11037635342,0,88301082736,[(111, 7596019613875),(95, 1831556972952),(63, -68549984265)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(127, 88301082736)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127]⟩
def initial : Sparse.Cells := [(20, 55, 37867094209534),(19, 55, 33010534659054),(18, 15, -90435456641396),(17, 16, -28169820082660),(16, 7, -55252224068155),(15, 2, -14996860160076),(14, 24, 10015805230113),(13, 7, -39459167883335),(12, 8, -45702517375993),(11, 3, -31266583135534),(10, 9, -17964899533425),(9, 4, -29702789557396),(8, 1, -7702834345174),(7, 5, -37736582212974),(6, 2, -14918517320916),(5, 3, -34406395089166),(4, 1, -10958271322549),(3, 2, -21622266548562),(2, 1, -10813159507619),(1, 1, -10813159507619),(0, 1, -10814172624288)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06929

namespace NOTTKernel.R06929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06929

namespace NOTTKernel.R06929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06929

namespace NOTTKernel.R06929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06929

namespace NOTTKernel.R06929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06929

namespace NOTTKernel.R06929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06929

namespace NOTTKernel.R06929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,11,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06929
