import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,13,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025638769440,[],[[3406287371600000,4,3,4],[43614405712510000,7,4,5],[12462608299620000000,1,6],[35054779294750000000,1,7],[859167487956000000000,5,5,7],[32048461800000000,1,0],[32048461800000000,1,1],[32048461800000000,1,2],[32048461800000000,1,3],[32048461800000000,1,4],[32048461800000000,1,5]]⟩
def wire : List Int := (([8,2,-41857206305103,29,0,0,0,4770967836514,0,0,1,1,0,4770242767541,0,1,0,725068973,2,1,1,4767762990334,0,1,0,3204846180,3,2,1,6710241463302,0,2,2,-3884956945936,1,-3879997391522,5,2,1,4767037921361,0,1,1,6409692360,7,3,1,6709516394329] ++ ([0,2,5,-5827435418904,3,2175206919,9,2,1,4730495270439,0,1,1,79494994204,11,3,1,6670493966200,0,2,9,-5819996087283,3,119242491306,13,3,1,4727290424259,0,2,9,9614538540,5,119242491306,15,4,1,6669768897227,0,3,13,-7769913891872,11,2900275892,7,158989988408,23,4] ++ [1,1292418019424,0,1,7,21668393499620,31,5,1,1252670522322,0,2,23,198737485510,15,27085491874525,35,3,1,9350142212461,0,1,3,-7919702247477,39,4,1,9349417143488,0,2,35,2900275892,7,-10559602996636,43,4,1,9310394715359,0,2,35,158989988408,11,-10559602996636,47,5,1,9309669646386])) ++ ([0,3,43,3625344865,39,198737485510,15,-13199503745795,55,5,1,3932318768583,0,2,39,27085491874525,23,-13199503745795,63,6,1,3892571271481,0,3,55,238484982612,47,32502590249430,31,-15839404494954,77,4,1,3481029594297,0,1,13,4985043319848,79,5,1,5423508067265,0,2,77,-9712392364840,15,6231304149810] ++ ([95,6,1,6409692360,0,2,79,32502590249430,31,7477564979772,111,6,1,8063408816424,0,2,79,-15839404494954,47,7477564979772,127,7,1,2646310441519,0,3,111,37919688624335,95,-18479305244113,63,8723825809734,167,5,1,6703106701969,0,1,39,13231552207595,175,6,1,6663359204867,0,2,167,238484982612] ++ [47,15877862649114,183,6,1,1286008327064,0,2,167,32502590249430,55,15877862649114,191,7,1,1246260829962,0,3,183,278232479714,175,37919688624335,63,18524173090633,239,7,1,5417098374905,0,2,175,8723825809734,111,18524173090633,255,8,1,0,0,3,239,43336786999240,191,9970086639696,127,21170483532152])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,167,175,183,191,239,255],29,255,-41857206305103,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4770967836514,0,26215573595370,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,4770242767541,0,26214848526397,[(0, 725068973)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,167,175,183,191,239,255]⟩] [⟨2,4767762990334,0,28153092513924,[(0, 3204846180)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,6710241463302,0,32038049459860,[(2, -3884956945936),(1, -3879997391522)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4767037921361,0,26208438834037,[(1, 6409692360)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6709516394329,0,32035874252941,[(5, -5827435418904),(3, 2175206919)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4730495270439,0,29493935789004,[(1, 79494994204)],[9,11,13,15,31,43,47,63,77,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6670493966200,0,37257135418228,[(9, -5819996087283),(3, 119242491306)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4727290424259,0,29484321250464,[(9, 9614538540),(5, 119242491306)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6669768897227,0,37254235142336,[(13, -7769913891872),(11, 2900275892),(7, 158989988408)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1292418019424,0,10367480753321,[(7, 21668393499620)],[23,31,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1252670522322,0,10168743267811,[(23, 198737485510),(15, 27085491874525)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,9350142212461,0,53214573918941,[(3, -7919702247477)],[35,39,43,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,9349417143488,0,53211673643049,[(35, 2900275892),(7, -10559602996636)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,9310394715359,0,61000475324624,[(35, 158989988408),(11, -10559602996636)],[43,47,63,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,9309669646386,0,60996849979759,[(43, 3625344865),(39, 198737485510),(15, -13199503745795)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3932318768583,0,26126181768524,[(39, 27085491874525),(23, -13199503745795)],[55,63,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3892571271481,0,28494259730329,[(55, 238484982612),(47, 32502590249430),(31, -15839404494954)],[63,127,191,255]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3481029594297,0,25481376172629,[(13, 4985043319848)],[77,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,5423508067265,0,35193768537469,[(77, -9712392364840),(15, 6231304149810)],[79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,6409692360,0,2691178288039,[(79, 32502590249430),(31, 7477564979772)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,8063408816424,0,59090172156487,[(79, -15839404494954),(47, 7477564979772)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,2646310441519,0,21170483532152,[(111, 37919688624335),(95, -18479305244113),(63, 8723825809734)],[127,255]⟩] (List.replicate 39 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,6703106701969,0,42750909368840,[(39, 13231552207595)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,6663359204867,0,47889775264031,[(167, 238484982612),(47, 15877862649114)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1286008327064,0,10248319119410,[(167, 32502590249430),(55, 15877862649114)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1246260829962,0,9970086639696,[(183, 278232479714),(175, 37919688624335),(63, 18524173090633)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨27,5417098374905,0,43336786999240,[(175, 8723825809734),(111, 18524173090633)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 43336786999240),(191, 9970086639696),(127, 21170483532152)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(28, 210, 499273629928304),(27, 51, -1722625416394860),(26, 73, -693372508426940),(25, 13, -178893738563082),(24, 23, -961749879900084),(23, 5, -211978682508961),(22, 86, -1843382490674016),(21, 28, -1480200376656382),(20, 21, -245756385419617),(19, 10, -419637351354503),(18, 2, -73528114116154),(17, 37, -1113893154913182),(16, 8, -256450908494183),(15, 18, -1036765149988235),(14, 5, -277509604919665),(13, 5, -278136443546936),(12, 2, -107314841527465),(11, 11, -233398151336906),(10, 3, -74143413082487),(9, 8, -376534885707149),(8, 2, -83498200755850),(7, 3, -138833934379108),(6, 1, -41776986241926),(5, 3, -139148593581347),(4, 1, -41850071543770),(3, 2, -91475437032511),(2, 1, -41854001458923),(1, 1, -41856481236130),(0, 1, -41857206305103)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,23,[]⟩,⟨3,15,[]⟩,⟨5,24,[]⟩,⟨7,18,[]⟩,⟨9,10,[]⟩]
def batchB005 : List Choice := [⟨11,7,[]⟩,⟨13,8,[]⟩,⟨15,6,[]⟩,⟨23,19,[]⟩,⟨31,6,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,1,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R04364

namespace NOTTKernel.R04364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04364

namespace NOTTKernel.R04364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04364

namespace NOTTKernel.R04364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04364

namespace NOTTKernel.R04364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04364

namespace NOTTKernel.R04364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04364

namespace NOTTKernel.R04364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R04364

namespace NOTTKernel.R04364
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,13,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04364
