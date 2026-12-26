import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038424895160,[],[[30858906976220000,7,5,6],[31935063832120000000,1,7],[1811296728683000000000,5,6,7],[1914109302378000,28,4,6,5],[48031118950000000,1,0],[48031118950000000,1,1],[48031118950000000,1,2],[48031118950000000,1,3],[48031118950000000,1,4],[48031118950000000,1,5],[48031118950000000,1,6]]⟩
def wire : List Int := (([8,7,-26431374475266,22,0,0,0,3227128166476,0,0,1,1,0,3222325054581,0,1,0,4803111895,2,1,0,3222325054581,0,1,0,4803111895,3,2,1,3217521942686,0,2,2,9606223790,1,9606223790,5,2,1,3217521942686,0,1,1,9606223790,7,3,1,3212718830791] ++ [0,2,5,14409335685,3,14409335685,11,3,1,5791013692368,0,1,3,-7720475249046,15,4,1,5786210580473,0,2,11,19212447580,7,-10293966998728,21,3,1,1298609528413,0,1,5,5756737242819,23,4,1,1293806416518,0,2,21,19212447580,7,7675649657092,31,5,1,3867298166200,0,2]) ++ ([23,-12867458748410,15,9594562071365,47,5,1,1928518638063,0,1,15,19288459712050,63,6,1,9606223790,0,2,47,11513474485638,31,23146151654460,75,4,1,7163617123107,0,1,11,-5490413722956,79,5,1,7158814011212,0,2,75,24015559475,15,-6863017153695,95,6,1,5239901596939,0,2,79,11513474485638] ++ ([31,-8235620584434,111,6,1,3301122068802,0,2,79,23146151654460,47,-8235620584434,127,7,1,1382209654529,0,3,111,13432386899911,95,27003843596870,63,-9608224015173,207,6,1,5776604356683,0,1,79,8293257927174,223,7,1,3857691942410,0,2,207,13432386899911,95,9675467581703,239,7,1,1918912414273,0,2] ++ [207,27003843596870,111,9675467581703,255,8,1,0,0,3,239,15351299314184,223,30861535539280,127,11057677236232])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,207,223,239,255],22,255,-26431374475266,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3227128166476,0,17518505153193,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,207,223,239,255]⟩] [⟨1,3222325054581,0,17513702041298,[(0, 4803111895)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,3222325054581,0,19427811343676,[(0, 4803111895)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,3217521942686,0,19418205119886,[(2, 9606223790),(1, 9606223790)],[3,7,11,15,23,31,47,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3217521942686,0,17504095817508,[(1, 9606223790)],[5,7,15,21,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3212718830791,0,19403795784201,[(5, 14409335685),(3, 14409335685)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5791013692368,0,32270599866327,[(3, -7720475249046)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5786210580473,0,32251387418747,[(11, 19212447580),(7, -10293966998728)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1298609528413,0,11747358574689,[(5, 5756737242819)],[21,23,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1293806416518,0,11728146127109,[(21, 19212447580),(7, 7675649657092)],[23,31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,3867298166200,0,24595604875519,[(23, -12867458748410),(15, 9594562071365)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1928518638063,0,12962927706697,[(15, 19288459712050)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,9606223790,0,1449453221059,[(47, 11513474485638),(31, 23146151654460)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨13,7163617123107,0,47660231350078,[(11, -5490413722956)],[75,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,7158814011212,0,47636215790603,[(75, 24015559475),(15, -6863017153695)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,5239901596939,0,38061520833102,[(79, 11513474485638),(31, -8235620584434)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,3301122068802,0,24490064136143,[(79, 23146151654460),(47, -8235620584434)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,1382209654529,0,11057677236232,[(111, 13432386899911),(95, 27003843596870),(63, -9608224015173)],[127,255]⟩]) (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨18,5776604356683,0,42355142911054,[(79, 8293257927174)],[207,223,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3857691942410,0,30861535539280,[(207, 13432386899911),(95, 9675467581703)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,1918912414273,0,15351299314184,[(207, 27003843596870),(111, 9675467581703)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 15351299314184),(223, 30861535539280),(127, 11057677236232)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(21, 84, 342561647478032),(20, 19, -181551019747236),(19, 23, -528981625905286),(18, 7, -233795981672439),(17, 42, -412818155164126),(16, 12, -252887554233323),(15, 16, -544019833839472),(14, 7, -291848787162657),(13, 2, -79255708223166),(12, 14, -74645771227761),(11, 5, -81883725729716),(10, 9, -258644782816375),(9, 4, -76821733889594),(8, 1, -20660227896762),(7, 5, -178326024289966),(6, 2, -68274880777254),(5, 3, -79207667411688),(4, 1, -26416965139581),(3, 2, -52833930279162),(2, 1, -26426571363371),(1, 1, -26426571363371),(0, 1, -26431374475266)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩,⟨5,12,[]⟩,⟨7,6,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩,⟨21,11,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09235

namespace NOTTKernel.R09235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09235

namespace NOTTKernel.R09235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09235

namespace NOTTKernel.R09235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09235

namespace NOTTKernel.R09235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09235

namespace NOTTKernel.R09235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09235

namespace NOTTKernel.R09235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09235
