import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03572
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,13,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022549465918,[],[[376402342037600000,4,1,2],[247195315924800000,4,4,5],[3517210382413000000,27,7958],[246813037963000000,21],[32213522740000000,1,0],[32213522740000000,1,1],[32213522740000000,1,2],[32213522740000000,1,3],[32213522740000000,1,4],[32213522740000000,1,5],[32213522740000000,1,6]]⟩
def wire : List Int := (([7,6,-26733375424923,20,0,0,0,4307406829257,-21103262294478,0,1,1,0,4331393344024,-21103262294478,1,0,-23986514767,2,1,1,19328113641,0,1,0,4288078715616,3,2,1,43314628408,0,2,2,-47973029534,1,8576157431232,5,2,1,7998132697117,-21103262294478,1,1,-7333478706186,7,3,1,3710053981501] ++ [0,2,5,12864236146848,3,-11000218059279,9,2,1,4328171991750,-21103262294478,1,1,6442704548,11,3,1,40093276134,0,2,9,12864236146848,3,9664056822,13,3,1,8174869534837,-21103262294478,2,9,-11540092629261,5,-530210513160,15,4,1,3886790819221,0,3,13,17152314862464,11,-15386790172348,7,-706947350880,21,3]) ++ ([1,5342999995602,-21103262294478,1,5,7965398104545,23,4,1,1054921279986,0,2,21,17152314862464,7,10620530806060,29,4,1,5519736833322,-21103262294478,2,21,-706947350880,13,10620530806060,31,5,1,1231658117706,0,3,29,21440393578080,23,-883684188600,15,13275663507575,45,4,1,10463643151818,-21103262294478,1,13,-9155094467924,47,5] ++ [1,6175564436202,0,2,45,21440393578080,15,-11443868084905,61,5,1,7808510450303,-21103262294478,2,45,13275663507575,29,-11443868084905,63,6,1,3520431734687,0,3,61,25728472293696,47,15930796209090,31,-13732641701886,111,6,1,2655132701515,0,1,47,21122590408122,127,7,1,0,0,2,111,18585928910605,63,24643022142809]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,111,127],20,127,-26733375424923,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4307406829257,-21103262294478,13049023519054,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,111,127]⟩] [⟨1,4331393344024,-21103262294478,17385075264204,[(0, -23986514767)],[1,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,111,127]⟩]) (HAppend.hAppend [⟨2,19328113641,0,8760944803438,[(0, 4288078715616)],[2,3,7,11,15,23,31,47,63,111,127]⟩] [⟨3,43314628408,0,8808917832972,[(2, -47973029534),(1, 8576157431232)],[3,7,11,15,23,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,7998132697117,-21103262294478,33511463205231,[(1, -7333478706186)],[5,7,13,15,21,23,29,31,45,47,61,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3710053981501,0,20647227058383,[(5, 12864236146848),(3, -11000218059279)],[7,15,23,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4328171991750,-21103262294478,21663489922998,[(1, 6442704548)],[9,11,13,15,29,31,45,47,61,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,40093276134,0,8799253776150,[(9, 12864236146848),(3, 9664056822)],[11,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,8174869534837,-21103262294478,41338358810962,[(9, -11540092629261),(5, -530210513160)],[13,15,29,31,45,47,61,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,3886790819221,0,24186043948498,[(13, 17152314862464),(11, -15386790172348),(7, -706947350880)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,5342999995602,-21103262294478,27179011114787,[(5, 7965398104545)],[21,23,29,31,61,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,1054921279986,0,10026696252323,[(21, 17152314862464),(7, 10620530806060)],[23,31,63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,5519736833322,-21103262294478,32350774019003,[(21, -706947350880),(13, 10620530806060)],[29,31,61,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,1231658117706,0,10910380440923,[(29, 21440393578080),(23, -883684188600),(15, 13275663507575)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨14,10463643151818,-21103262294478,61148912896807,[(13, -9155094467924)],[45,47,61,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6175564436202,0,39708519318727,[(45, 21440393578080),(15, -11443868084905)],[47,63,111,127]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨16,7808510450303,-21103262294478,50371494436505,[(45, 13275663507575),(29, -11443868084905)],[61,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3520431734687,0,24643022142809,[(61, 25728472293696),(47, 15930796209090),(31, -13732641701886)],[63,127]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨18,2655132701515,0,18585928910605,[(47, 21122590408122)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 18585928910605),(63, 24643022142809)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,111]⟩
def initial : Sparse.Cells := [(19, 40, 112525156781765),(18, 10, -153998495356176),(17, 30, -658626301252379),(16, 5, -283022231974772),(15, 10, -365224399437396),(14, 2, -133428776548243),(13, 15, -197856679343691),(12, 3, -141813178186964),(11, 4, -61013050125572),(10, 1, -47228704835809),(9, 8, -225331989955029),(8, 2, -115118587612395),(7, 3, -54541829221949),(6, 1, -47854181529620),(5, 3, -83901514864885),(4, 1, -55194102940354),(3, 2, -40674474247299),(2, 1, -22445296709307),(1, 1, -47860624234168),(0, 1, -47836637719401)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,40,[]⟩,⟨3,16,[]⟩,⟨5,20,[]⟩,⟨7,4,[]⟩]
def batchB004 : List Choice := [⟨9,19,[]⟩,⟨11,3,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨21,9,[]⟩,⟨23,2,[]⟩,⟨29,3,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R03572

namespace NOTTKernel.R03572
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03572

namespace NOTTKernel.R03572
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03572

namespace NOTTKernel.R03572
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03572

namespace NOTTKernel.R03572
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03572

namespace NOTTKernel.R03572
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03572

namespace NOTTKernel.R03572
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R03572

namespace NOTTKernel.R03572
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,13,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03572
