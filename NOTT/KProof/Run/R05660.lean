import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,71],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10076630019833,[],[[32423434578180000,7,4,5],[26406517117280000,7,5,6],[1689414135546000000000,5,6,7],[738176559363000,12,3,6],[1689414135546000000,27,8688],[95787524790000000,1,0],[95787524790000000,1,1],[95787524790000000,1,2],[95787524790000000,1,3],[95787524790000000,1,4],[95787524790000000,1,5],[95787524790000000,1,6],[95787524790000000,1,7]]⟩
def wire : List Int := (([8,6,-11501952500851,32,0,0,0,1766044155376,-10136484813276,0,1,1,0,1756465402897,-10136484813276,1,0,9578752479,2,1,1,1756465402897,0,1,0,9578752479,3,2,1,1746886650418,0,2,2,19157504958,1,19157504958,5,2,1,1746886650418,-10136484813276,1,1,19157504958,7,3,1,4888940482876] ++ ([0,2,5,-9426161497374,3,-9426161497374,9,2,1,1008710091055,-10136484813276,1,1,1495510623684,11,3,1,999131338576,0,2,9,28736257437,3,2243265935526,13,3,1,999131338576,-10136484813276,2,9,28736257437,5,2243265935526,15,4,1,4141185171034,0,3,13,-12568215329832,11,-12568215329832,7,2991021247368,23,4] ++ [1,831133806139,0,1,7,16231226706948,31,5,1,83378494297,0,2,23,3738776559210,15,20289033383685,39,4,1,4824719493538,0,1,7,256883957352,47,5,1,4076964181696,0,2,39,3738776559210,15,321104946690,55,5,1,766912816801,0,2,39,20289033383685,23,321104946690,63,6,1,19157504959])) ++ (([0,3,55,4486531871052,47,24346840060422,31,385325936028,71,4,1,4879361730396,0,1,7,38315009920,79,5,1,4131606418554,0,2,71,3738776559210,15,47893762400,87,5,1,821555053659,0,2,71,20289033383685,23,47893762400,95,6,1,73799741817,0,3,87,4486531871052,79,24346840060422,31,57472514880] ++ [103,5,1,4815140741058,0,2,71,321104946690,39,47893762400,111,6,1,4067385429216,0,3,103,4486531871052,79,385325936028,47,57472514880,119,6,1,757334064321,0,3,103,24346840060422,87,385325936028,55,57472514880,127,7,1,9578752479,0,4,119,5234287182894,111,28404646737159,95,449546925366,63,67051267360]) ++ ([199,5,1,4869782977917,0,1,71,47893762395,207,6,1,4122027666075,0,2,199,4486531871052,79,57472514874,215,6,1,811976301180,0,2,199,24346840060422,87,57472514874,223,7,1,64220989338,0,3,215,5234287182894,207,28404646737159,95,67051267353,231,6,1,4805561988579,0,2,199,385325936028] ++ [103,57472514874,239,7,1,4057806676737,0,3,231,5234287182894,207,449546925366,111,67051267353,247,7,1,747755311842,0,3,231,28404646737159,215,449546925366,119,67051267353,255,8,1,0,0,4,247,5982042494736,239,32462453413896,223,513767914704,127,76630019832])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255],32,255,-11501952500851,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1766044155376,-10136484813276,9783650910673,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (HAppend.hAppend [⟨1,1756465402897,-10136484813276,9774072158194,[(0, 9578752479)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] [⟨2,1756465402897,0,10512248717557,[(0, 9578752479)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1746886650418,0,10493091212599,[(2, 19157504958),(1, 19157504958)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1746886650418,-10136484813276,10493091212599,[(1, 19157504958)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4888940482876,0,20499010489378,[(5, -9426161497374),(3, -9426161497374)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1008710091055,-10136484813276,8278561534510,[(1, 1495510623684)],[9,11,13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,999131338576,0,8249825277073,[(9, 28736257437),(3, 2243265935526)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,999131338576,-10136484813276,8249825277073,[(9, 28736257437),(5, 2243265935526)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4141185171034,0,20818040606905,[(13, -12568215329832),(11, -12568215329832),(7, 2991021247368)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,831133806139,0,4267783782430,[(7, 16231226706948)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,83378494297,0,529007223220,[(23, 3738776559210),(15, 20289033383685)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4824719493538,0,24919246541929,[(7, 256883957352)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4076964181696,0,24490521347614,[(39, 3738776559210),(15, 321104946690)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,766912816801,0,4630213158244,[(39, 20289033383685),(23, 321104946690)],[55,63,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,19157504959,0,143681287192,[(55, 4486531871052),(47, 24346840060422),(31, 385325936028)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4879361730396,0,25301742199935,[(7, 38315009920)],[71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4131606418554,0,24873017005620,[(71, 3738776559210),(15, 47893762400)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,821555053659,0,5012708816250,[(71, 20289033383685),(23, 47893762400)],[87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,73799741817,0,526176945198,[(87, 4486531871052),(79, 24346840060422),(31, 57472514880)],[95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4815140741058,0,29657757263148,[(71, 321104946690),(39, 47893762400)],[103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,4067385429216,0,28481276756991,[(103, 4486531871052),(79, 385325936028),(47, 57472514880)],[111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,757334064321,0,5310917202726,[(103, 24346840060422),(87, 385325936028),(55, 57472514880)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,9578752479,0,76630019832,[(119, 5234287182894),(111, 28404646737159),(95, 449546925366),(63, 67051267360)],[127,255]⟩] (List.replicate 71 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,4869782977917,0,30094895158020,[(71, 47893762395)],[199,207,215,223,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,4122027666075,0,28918414651863,[(199, 4486531871052),(79, 57472514874)],[207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,811976301180,0,5748055097598,[(199, 24346840060422),(87, 57472514874)],[215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,64220989338,0,513767914704,[(215, 5234287182894),(207, 28404646737159),(95, 67051267353)],[223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,4805561988579,0,34386689231895,[(199, 385325936028),(103, 57472514874)],[231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,4057806676737,0,32462453413896,[(231, 5234287182894),(207, 449546925366),(111, 67051267353)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,747755311842,0,5982042494736,[(231, 28404646737159),(215, 449546925366),(119, 67051267353)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,0,0,0,[(247, 5982042494736),(239, 32462453413896),(223, 513767914704),(127, 76630019832)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247]⟩
def initial : Sparse.Cells := [(31, 240, 1807623769179358),(30, 36, 67577065196334),(29, 51, -911710584488134),(28, 9, -184342367423733),(27, 51, 238442093482778),(26, 9, -4631011490778),(25, 14, -263523672832009),(24, 3, -62439506905419),(23, 102, 508358115396420),(22, 18, -4344221664234),(21, 28, -519124221319446),(20, 6, -123403673415642),(19, 28, 59945703353409),(18, 6, -15576859855869),(17, 11, -215175959203360),(16, 3, -62583188192604),(15, 28, 67868827697819),(14, 6, -14101519460703),(13, 11, -212334562886744),(12, 3, -61927481350308),(11, 11, -4668107141996),(10, 3, -14004453101520),(9, 8, -164192250787586),(8, 2, -39471046801691),(7, 3, -28428027483027),(6, 1, -20133347937964),(5, 3, -62698133222364),(4, 1, -21609701056690),(3, 2, -22946432486828),(2, 1, -11492373748372),(1, 1, -21628858561648),(0, 1, -21638437314127)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,10,[]⟩,⟨11,1,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05660

namespace NOTTKernel.R05660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05660

namespace NOTTKernel.R05660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05660

namespace NOTTKernel.R05660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05660

namespace NOTTKernel.R05660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05660

namespace NOTTKernel.R05660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05660

namespace NOTTKernel.R05660
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,71],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05660
