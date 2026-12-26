import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,15,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017583406496,[],[[321198741117900000,4,5,6],[33965471744390000,7,6,7],[339146541438200000,6,7],[21979258120000000,1,0],[21979258120000000,1,1],[21979258120000000,1,2],[21979258120000000,1,3],[21979258120000000,1,4],[21979258120000000,1,5],[21979258120000000,1,6],[21979258120000000,1,7]]⟩
def wire : List Int := (([8,3,-29945246189848,32,0,0,0,3409048820875,0,0,1,1,1,4566468978808,0,1,0,-1157420157933,2,1,1,3406850895063,0,1,0,2197925812,3,2,1,4564271052996,0,2,2,-2314840315866,1,4395851624,5,2,1,4564271052996,0,1,1,4395851624,7,3,1,4562073127184] ++ ([0,2,5,6593777436,3,6593777436,9,2,1,4564271052996,0,1,1,4395851624,11,3,1,4562073127184,0,2,9,6593777436,3,6593777436,13,3,1,4562073127184,0,2,9,6593777436,5,6593777436,15,4,1,4793707884906,0,3,13,-926539030888,11,-926539030888,7,-926539030888,23,4] ++ [1,4793707884906,0,1,7,-926539030888,31,5,1,5025342642628,0,2,23,-1158173788610,15,-1158173788610,55,5,1,1345689864382,0,1,23,17240090102620,63,6,1,1577324622104,0,2,55,-1389808546332,31,20688108123144,79,5,1,3528905712094,0,1,15,6324010864060,95,6,1,3760540469816,0,2])) ++ (([79,-1389808546332,31,7588813036872,127,7,1,312522449292,0,2,95,24136126143668,63,8853615209684,129,2,1,4253946529516,0,1,1,625044898584,131,3,1,4251748603704,0,2,129,6593777436,3,937567347876,133,3,1,4251748603704,0,2,129,6593777436,5,937567347876,135,4,1,4249550677892,0,3] ++ [133,8791703248,131,8791703248,7,1250089797168,137,3,1,4251748603704,0,2,129,6593777436,9,937567347876,139,4,1,4249550677892,0,3,137,8791703248,131,8791703248,11,1250089797168,141,4,1,4249550677892,0,3,137,8791703248,133,8791703248,13,1250089797168,143,5,1,4481185435614,0,4,141,-1158173788610]) ++ ([139,-1158173788610,135,-1158173788610,15,1562612246460,151,5,1,4481185435614,0,2,135,-1158173788610,23,1562612246460,159,6,1,4712820193336,0,3,151,-1389808546332,143,-1389808546332,31,1875134695752,183,6,1,1033167415090,0,2,151,20688108123144,55,1875134695752,191,7,1,1264802172812,0,3,183,-1621443304054,159,24136126143668] ++ [63,2187657145044,207,6,1,3216383262802,0,2,143,7588813036872,79,1875134695752,223,7,1,3448018020524,0,3,207,-1621443304054,159,8853615209684,95,2187657145044,255,8,1,0,0,3,223,27584144164192,191,10118417382496,127,2500179594336])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,129,131,133,135,137,139,141,143,151,159,183,191,207,223,255],32,255,-29945246189848,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3409048820875,0,23971488716802,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,129,131,133,135,137,139,141,143,151,159,183,191,207,223,255]⟩] (HAppend.hAppend [⟨1,4566468978808,0,26288526958480,[(0, -1157420157933)],[1,3,5,7,9,11,13,15,23,31,55,63,79,95,127,129,131,133,135,137,139,141,143,151,159,183,191,207,223,255]⟩] [⟨2,3406850895063,0,23969290790990,[(0, 2197925812)],[2,3,7,11,15,23,31,55,63,79,95,127,131,135,139,143,151,159,183,191,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4564271052996,0,26284131106856,[(2, -2314840315866),(1, 4395851624)],[3,7,11,15,23,31,55,63,79,95,127,131,135,139,143,151,159,183,191,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4564271052996,0,26284131106856,[(1, 4395851624)],[5,7,13,15,23,31,55,63,79,95,127,133,135,141,143,151,159,183,191,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4562073127184,0,26277537329420,[(5, 6593777436),(3, 6593777436)],[7,15,23,31,55,63,79,95,127,135,143,151,159,183,191,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,4564271052996,0,29963783885102,[(1, 4395851624)],[9,11,13,15,31,63,79,95,127,137,139,141,143,159,191,207,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4562073127184,0,29957190107666,[(9, 6593777436),(3, 6593777436)],[11,15,31,63,79,95,127,139,143,159,191,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,4562073127184,0,29957190107666,[(9, 6593777436),(5, 6593777436)],[13,15,31,63,79,95,127,141,143,159,191,207,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4793707884906,0,30883729138554,[(13, -926539030888),(11, -926539030888),(7, -926539030888)],[15,31,63,79,95,127,143,159,191,207,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4793707884906,0,27204076360308,[(7, -926539030888)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5025342642628,0,32041902927164,[(23, -1158173788610),(15, -1158173788610)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,1345689864382,0,9963986257688,[(23, 17240090102620)],[55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1577324622104,0,11353794804020,[(55, -1389808546332),(31, 20688108123144)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,3528905712094,0,25246497191672,[(15, 6324010864060)],[79,95,127,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,3760540469816,0,26636305738004,[(79, -1389808546332),(31, 7588813036872)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,312522449292,0,2500179594336,[(95, 24136126143668),(63, 8853615209684)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,4253946529516,0,28042293893660,[(1, 625044898584)],[129,131,133,135,137,139,141,143,151,159,183,191,207,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,4251748603704,0,28035700116224,[(129, 6593777436),(3, 937567347876)],[131,135,139,143,151,159,183,191,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,4251748603704,0,28035700116224,[(129, 6593777436),(5, 937567347876)],[133,135,141,143,151,159,183,191,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4249550677892,0,28026908412976,[(133, 8791703248),(131, 8791703248),(7, 1250089797168)],[135,143,151,159,183,191,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,4251748603704,0,31715352894470,[(129, 6593777436),(9, 937567347876)],[137,139,141,143,159,191,207,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,4249550677892,0,31706561191222,[(137, 8791703248),(131, 8791703248),(11, 1250089797168)],[139,143,159,191,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨23,4249550677892,0,31706561191222,[(137, 8791703248),(133, 8791703248),(13, 1250089797168)],[141,143,159,191,207,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,4481185435614,0,32864734979832,[(141, -1158173788610),(139, -1158173788610),(135, -1158173788610),(15, 1562612246460)],[143,159,191,207,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,4481185435614,0,29185082201586,[(135, -1158173788610),(23, 1562612246460)],[151,159,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,4712820193336,0,34254543526164,[(151, -1389808546332),(143, -1389808546332),(31, 1875134695752)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨27,1033167415090,0,8496974078442,[(151, 20688108123144),(55, 1875134695752)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1264802172812,0,10118417382496,[(183, -1621443304054),(159, 24136126143668),(63, 2187657145044)],[191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,3216383262802,0,25962700860138,[(143, 7588813036872),(79, 1875134695752)],[207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,3448018020524,0,27584144164192,[(207, -1621443304054),(159, 8853615209684),(95, 2187657145044)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(223, 27584144164192),(191, 10118417382496),(127, 2500179594336)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,129,131,133,135,137,139,141,143,151,159,183,191,207,223]⟩
def initial : Sparse.Cells := [(31, 222, 357122627206068),(30, 109, -2656200670128970),(29, 38, -904011169200554),(28, 80, -773417833570568),(27, 14, -157315423689218),(26, 52, -1688594592645178),(25, 11, -345016022106346),(24, 30, -938803762620848),(23, 6, -180911468670198),(22, 8, -243224203204274),(21, 2, -60631730820042),(20, 8, -243224203204274),(19, 2, -60631730820042),(18, 3, -91952052052068),(17, 1, -30477621449197),(16, 33, -111909900204090),(15, 19, -503933539388590),(14, 8, -207872875251882),(13, 14, -190513370480768),(12, 3, -45493995024712),(11, 11, -368419139171644),(10, 3, -97214265332572),(9, 8, -258464962164362),(8, 2, -62183353437442),(7, 3, -94434648239908),(6, 1, -31098270496157),(5, 3, -94434648239908),(4, 1, -31098270496157),(3, 2, -63356159076059),(2, 1, -29943048264036),(1, 1, -31102666347781),(0, 1, -29945246189848)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,6,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨55,6,[3,4]⟩,⟨63,3,[2]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,2,[1]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨137,0,[]⟩,⟨139,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,1,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01277

namespace NOTTKernel.R01277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01277

namespace NOTTKernel.R01277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01277

namespace NOTTKernel.R01277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01277

namespace NOTTKernel.R01277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01277

namespace NOTTKernel.R01277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01277

namespace NOTTKernel.R01277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,15,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01277
