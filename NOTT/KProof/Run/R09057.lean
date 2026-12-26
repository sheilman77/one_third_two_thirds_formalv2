import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,31,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052634043990,[],[[48940088616260000,7,5,6],[2178305038580000000,1,7],[27245596077280000000,1,8],[2175297481008000000000,5,6,8],[58482271100000000,1,0],[58482271100000000,1,1],[58482271100000000,1,2],[58482271100000000,1,3],[58482271100000000,1,4],[58482271100000000,1,5],[58482271100000000,1,6]]⟩
def wire : List Int := (([9,7,-28854317491143,27,0,0,0,2983327701355,0,0,1,1,0,2977479474245,0,1,0,5848227110,2,1,0,2977479474245,0,1,0,5848227110,3,2,1,2971631247135,0,2,2,11696454220,1,11696454220,5,2,1,6363334630701,0,1,1,-6771710312912,7,3,1,6357486403591] ++ ([0,2,5,17544681330,3,-10157565469368,11,3,1,2965783020025,0,1,3,17544681330,15,4,1,6351638176481,0,2,11,-13543420625824,7,23392908440,21,3,1,6357486403591,0,1,5,17544681330,23,4,1,6351638176481,0,2,21,23392908440,7,23392908440,31,5,1,6345789949371,0,2] ++ [23,29241135550,15,29241135550,47,5,1,235375185188,0,1,15,30581314956465,63,6,1,229526958078,0,2,47,35089362660,31,36697577947758,69,3,1,6900900303201,0,1,5,-1612697017500,71,4,1,6895052076091,0,2,69,23392908440,7,-2150262690000,79,5,1,6889203848981,0,2,71,29241135550])) ++ ([15,-2687828362500,85,4,1,6895052076091,0,2,69,23392908440,21,-2150262690000,87,5,1,6889203848981,0,3,85,29241135550,71,29241135550,23,-2687828362500,95,6,1,6883355621871,0,3,87,35089362660,79,35089362660,31,-3225394035000,111,6,1,772940857688,0,2,79,36697577947758,47,-3225394035000,127,7] ++ ([1,767092630578,0,3,111,40937589770,95,42813840939051,63,-3762959707500,159,6,1,6127959445513,0,1,31,1306983023148,191,7,1,11696454220,0,2,159,42813840939051,63,1524813527006,223,7,1,6665525118013,0,2,159,-3762959707500,95,1524813527006,255,8,1,549262126720,0,3,223,48930103930344,191,-4300525380000] ++ [127,1742644030864,383,8,1,217830503858,0,1,127,4394097013760,511,9,1,0,0,2,383,1960474534722,255,4943359140480])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,383,511],27,511,-28854317491143,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2983327701355,0,19275720343447,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,383,511]⟩] (HAppend.hAppend [⟨1,2977479474245,0,19269872116337,[(0, 5848227110)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,383,511]⟩] [⟨2,2977479474245,0,19269872116337,[(0, 5848227110)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,383,511]⟩])) (HAppend.hAppend [⟨3,2971631247135,0,19258175662117,[(2, 11696454220),(1, 11696454220)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6363334630701,0,32824989196381,[(1, -6771710312912)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6357486403591,0,32807444515051,[(5, 17544681330),(3, -10157565469368)],[7,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,2965783020025,0,19240630980787,[(3, 17544681330)],[11,15,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6351638176481,0,32784051606611,[(11, -13543420625824),(7, 23392908440)],[15,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,6357486403591,0,38917859279234,[(5, 17544681330)],[21,23,31,63,85,87,95,127,159,191,223,255,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6351638176481,0,38894466370794,[(21, 23392908440),(7, 23392908440)],[23,31,63,87,95,127,159,191,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6345789949371,0,38865225235244,[(23, 29241135550),(15, 29241135550)],[31,63,95,127,159,191,223,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,235375185188,0,2202736650146,[(15, 30581314956465)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,229526958078,0,2167647287486,[(47, 35089362660),(31, 36697577947758)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,6900900303201,0,43145721130000,[(5, -1612697017500)],[69,71,79,85,87,95,111,127,223,255,383,511]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6895052076091,0,43122328221560,[(69, 23392908440),(7, -2150262690000)],[71,79,87,95,111,127,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6889203848981,0,43093087086010,[(71, 29241135550),(15, -2687828362500)],[79,95,111,127,223,255,383,511]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,6895052076091,0,49232742985743,[(69, 23392908440),(21, -2150262690000)],[85,87,95,127,223,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,6889203848981,0,49203501850193,[(85, 29241135550),(71, 29241135550),(23, -2687828362500)],[87,95,127,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,6883355621871,0,49168412487533,[(87, 35089362660),(79, 35089362660),(31, -3225394035000)],[95,127,223,255,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,772940857688,0,6395509138252,[(79, 36697577947758),(47, -3225394035000)],[111,127,255,383,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,767092630578,0,6354571548482,[(111, 40937589770),(95, 42813840939051),(63, -3762959707500)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,6127959445513,0,43456674699531,[(31, 1306983023148)],[159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,11696454220,0,642833760480,[(159, 42813840939051),(63, 1524813527006)],[191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,6665525118013,0,53873463070824,[(159, -3762959707500),(95, 1524813527006)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,549262126720,0,4943359140480,[(223, 48930103930344),(191, -4300525380000),(127, 1742644030864)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨25,217830503858,0,1960474534722,[(127, 4394097013760)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨26,0,0,0,[(383, 1960474534722),(255, 4943359140480)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,383]⟩
def initial : Sparse.Cells := [(26, 172, 982197697582584),(25, 56, 94614133043814),(24, 116, 204367330298658),(23, 37, -1462648525845453),(22, 23, 9381328459745),(21, 9, -335320787524821),(20, 56, -151455299726746),(19, 14, -100008814817677),(18, 28, -1136155879709300),(17, 10, -391890205834134),(16, 2, -74962381271620),(15, 9, -368820190717553),(14, 4, -157251583209982),(13, 1, -37232876594445),(12, 14, -61969841844977),(11, 5, -45339855454946),(10, 9, -347083634733153),(9, 4, -149100374715832),(8, 1, -35602634895615),(7, 5, -198246430237271),(6, 2, -57638456256966),(5, 3, -113591311453977),(4, 1, -35620179576945),(3, 2, -57673545619626),(2, 1, -28848469264033),(1, 1, -28848469264033),(0, 1, -28854317491143)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,12,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨11,12,[]⟩,⟨15,9,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,23,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩]
def batchB015 : List Choice := [⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB015)⟩
end NOTTKernel.R09057

namespace NOTTKernel.R09057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09057

namespace NOTTKernel.R09057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09057

namespace NOTTKernel.R09057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09057

namespace NOTTKernel.R09057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09057

namespace NOTTKernel.R09057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09057

namespace NOTTKernel.R09057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB015)
end NOTTKernel.R09057

namespace NOTTKernel.R09057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,31,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09057
