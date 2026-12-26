import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,7,87],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016860775352,[],[[79493617657200000,4,3,4],[229289959824300000,4,4,5],[34560821125920000,7,5,6],[22950071951620000000,1,7],[1163182514350000000000,5,6,7],[21075969190000000,1,0],[21075969190000000,1,1],[21075969190000000,1,2],[21075969190000000,1,3],[21075969190000000,1,4],[21075969190000000,1,5],[21075969190000000,1,6]]⟩
def wire : List Int := (([8,2,-19208091304499,30,0,0,0,2309760373591,0,0,1,1,0,2365524130327,0,1,0,-55763756736,2,1,1,2307652776672,0,1,0,2107596919,3,2,1,2588210977815,0,2,2,-561116402286,1,-445373694976,5,2,1,2363416533408,0,1,1,4215193838,7,3,1,4775218195084] ++ ([0,2,5,-7235404985028,3,-6561021651807,9,2,1,1510609003182,0,1,1,1709830254290,11,3,1,1733295850670,0,2,9,-668060542464,3,2564745381435,13,3,1,1508501406263,0,2,9,6322790757,5,2564745381435,15,4,1,3920303067939,0,3,13,-9647206646704,11,-8748028869076,7,3419660508580,19,3] ++ [1,863345514819,0,1,3,5174596388988,23,4,1,3050352732088,0,2,19,-8748028869076,7,6899461851984,27,4,1,8430387674,0,2,19,3419660508580,11,6899461851984,31,5,1,2195437604943,0,3,27,-10935036086345,23,4274575635725,15,8624327314980,39,4,1,2583995783980,0,1,7,8764889644416,47,5])) ++ (([1,1729080656835,0,2,39,4274575635725,15,10956112055520,55,5,1,859130320984,0,2,39,8624327314980,23,10956112055520,63,6,1,4215193839,0,3,55,5129490762870,47,10349192777976,31,13147334466624,71,4,1,5902827682057,0,1,7,-4510437947892,79,5,1,5047912554912,0,2,71,4274575635725,15,-5638047434865] ++ [87,5,1,4177962219061,0,2,71,8624327314980,23,-5638047434865,95,6,1,3323047091916,0,3,87,5129490762870,79,10349192777976,31,-6765656921838,103,5,1,3711605270953,0,2,71,10956112055520,39,-5638047434865,111,6,1,2856690143808,0,3,103,5129490762870,79,13147334466624,47,-6765656921838,119,6,1,1986739807957]) ++ ([0,3,103,10349192777976,87,13147334466624,55,-6765656921838,127,7,1,1131824680812,0,4,119,5984405890015,111,12074058240972,95,15338556877728,63,-7893266408811,215,6,1,3046137538249,0,1,87,6790948084872,223,7,1,2191222411104,0,2,215,5984405890015,95,7922772765684,247,7,1,854915127145,0,2,215,15338556877728] ++ [119,7922772765684,255,8,1,0,0,3,247,6839321017160,223,17529779288832,127,9054597446496])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255],30,255,-19208091304499,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2309760373591,0,11259097225038,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,2365524130327,0,11314860981774,[(0, -55763756736)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] [⟨2,2307652776672,0,11406769913246,[(0, 2107596919)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2588210977815,0,11967886315532,[(2, -561116402286),(1, -445373694976)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2363416533408,0,15384174605912,[(1, 4215193838)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4775218195084,0,23680038759951,[(5, -7235404985028),(3, -6561021651807)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1510609003182,0,9605030727484,[(1, 1709830254290)],[9,11,13,15,27,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1733295850670,0,10273091269948,[(9, -668060542464),(3, 2564745381435)],[11,15,27,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1508501406263,0,12819429224477,[(9, 6322790757),(5, 2564745381435)],[13,15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3920303067939,0,22466635871181,[(13, -9647206646704),(11, -8748028869076),(7, 3419660508580)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,863345514819,0,6793289926544,[(3, 5174596388988)],[19,23,27,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,3050352732088,0,17246933856075,[(19, -8748028869076),(7, 6899461851984)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,8430387674,0,3373629417964,[(19, 3419660508580),(11, 6899461851984)],[27,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2195437604943,0,14308665504309,[(27, -10935036086345),(23, 4274575635725),(15, 8624327314980)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2583995783980,0,14915149115535,[(7, 8764889644416)],[39,47,55,63,103,111,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1729080656835,0,11510523815661,[(39, 4274575635725),(15, 10956112055520)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,859130320984,0,6290821800555,[(39, 8624327314980),(23, 10956112055520)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4215193839,0,1161331037685,[(55, 5129490762870),(47, 10349192777976),(31, 13147334466624)],[63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,5902827682057,0,36067398616340,[(7, -4510437947892)],[71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5047912554912,0,34275990154092,[(71, 4274575635725),(15, -5638047434865)],[79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,4177962219061,0,27909428249468,[(71, 8624327314980),(23, -5638047434865)],[87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3323047091916,0,24393154324224,[(87, 5129490762870),(79, 10349192777976),(31, -6765656921838)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,3711605270953,0,25111286560820,[(71, 10956112055520),(39, -5638047434865)],[103,111,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,2856690143808,0,21128655687468,[(103, 5129490762870),(79, 13147334466624),(47, -6765656921838)],[111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1986739807957,0,14762093782844,[(103, 10349192777976),(87, 13147334466624),(55, -6765656921838)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,1131824680812,0,9054597446496,[(119, 5984405890015),(111, 12074058240972),(95, 15338556877728),(63, -7893266408811)],[127,255]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,3046137538249,0,22177877894888,[(87, 6790948084872)],[215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,2191222411104,0,17529779288832,[(215, 5984405890015),(95, 7922772765684)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨28,854915127145,0,6839321017160,[(215, 15338556877728),(119, 7922772765684)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(247, 6839321017160),(223, 17529779288832),(127, 9054597446496)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(29, 199, 314714371386146),(28, 30, -142067521454636),(27, 45, -622238332712547),(26, 8, -145632626708618),(25, 124, -1037769556324415),(24, 22, -293444350612890),(23, 28, -508094306401455),(22, 6, -129469285092695),(21, 37, -817623545454357),(20, 8, -199960211387594),(19, 11, -326089838789315),(18, 3, -92624730865792),(17, 37, -163813661533188),(16, 8, -77163431158745),(15, 11, -153510580089311),(14, 3, -52798748088868),(13, 18, -324668717345060),(12, 5, -54158352967605),(11, 5, -105018225292417),(10, 2, -29127136088101),(9, 8, -201184455351778),(8, 2, -34242596502150),(7, 3, -52568923452616),(6, 1, -17554024806945),(5, 3, -79093417022116),(4, 1, -19259639867397),(3, 2, -39476328866077),(2, 1, -19205983707580),(1, 1, -19263855061235),(0, 1, -19208091304499)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,35,[]⟩,⟨3,23,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,16,[]⟩,⟨11,11,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨19,23,[]⟩,⟨23,6,[]⟩,⟨27,8,[]⟩,⟨31,2,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩]
def batchB014 : List Choice := [⟨55,4,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB014))⟩
end NOTTKernel.R02610

namespace NOTTKernel.R02610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02610

namespace NOTTKernel.R02610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02610

namespace NOTTKernel.R02610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02610

namespace NOTTKernel.R02610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02610

namespace NOTTKernel.R02610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02610

namespace NOTTKernel.R02610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02610

namespace NOTTKernel.R02610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB014))
end NOTTKernel.R02610

namespace NOTTKernel.R02610
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,7,87],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02610
