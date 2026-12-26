import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,11,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023962645472,[],[[26014984425190000,7,4,5],[299060159467400000,4,5,6],[818703322750000000000,5,3,6],[1417298368133000000000,5,6,7],[2171898271924000000,27,8688],[29953306840000000,1,0],[29953306840000000,1,1],[29953306840000000,1,2],[29953306840000000,1,3],[29953306840000000,1,4],[29953306840000000,1,5],[29953306840000000,1,6],[29953306840000000,1,7]]⟩
def wire : List Int := (([8,6,-16980139132672,25,0,0,0,2195860917394,-13031389631544,0,1,1,0,3011568909460,-13031389631544,1,0,-815707992066,2,1,1,2192865586710,0,1,0,2995330684,3,2,1,3008573578776,0,2,2,-1631415984132,1,5990661368,5,2,1,3872891812757,-13031389631544,1,1,-1722645806594,7,3,1,3869896482073] ++ ([0,2,5,8985992052,3,-2583968709891,9,2,1,1371166933276,-13031389631544,1,1,3280803952368,11,3,1,3003185766818,0,2,9,-4896056500626,3,16163435874,13,3,1,2232489836573,-13031389631544,2,9,-2583968709891,5,4921205928552,15,4,1,3864508670115,0,3,13,-6528075334168,11,-3445291613188,7,21551247832,23,4] ++ [1,618800270982,0,1,7,13004384844364,31,5,1,613412459024,0,2,23,26939059790,15,16255481055455,37,3,1,3263077533826,-13031389631544,1,5,1829442836793,39,4,1,3260082203142,0,2,37,11981322736,7,2439257115724,45,4,1,1622675557642,-13031389631544,2,37,6561607904736,13,2439257115724,47,5,1,3254694391184])) ++ ([0,3,45,-8160094167710,39,26939059790,15,3049071394655,55,5,1,8985992051,0,2,39,16255481055455,23,3049071394655,63,6,1,3598180093,0,3,55,32326871748,47,19506577266546,31,3658885673586,75,4,1,3757182821200,0,1,11,-3015988217528,79,5,1,4618505724497,0,2,75,-4306614516485,15,-3769985271910] ++ ([95,6,1,1367409513406,0,2,79,19506577266546,31,-4523982326292,111,6,1,4008691445566,0,2,79,3658885673586,47,-4523982326292,127,7,1,757595234475,0,3,111,22757673477637,95,4268699952517,63,-5277979380674,223,7,1,609814278931,0,1,95,5303166641325,255,8,1,0,0,2,223,4878514231448] ++ [127,6060761875800])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,223,255],25,255,-16980139132672,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2195860917394,-13031389631544,12656176242554,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,223,255]⟩] [⟨1,3011568909460,-13031389631544,14290587557370,[(0, -815707992066)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2192865586710,0,12653180911870,[(0, 2995330684)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,3008573578776,0,14284596896002,[(2, -1631415984132),(1, 5990661368)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3872891812757,-13031389631544,16877551597945,[(1, -1722645806594)],[5,7,13,15,23,31,37,39,45,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3869896482073,0,16868565605893,[(5, 8985992052),(3, -2583968709891)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1371166933276,-13031389631544,11585105180108,[(1, 3280803952368)],[9,11,13,15,31,45,47,63,75,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3003185766818,0,17251857610979,[(9, -4896056500626),(3, 16163435874)],[11,15,31,47,63,75,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2232489836573,-13031389631544,14169073889999,[(9, -2583968709891),(5, 4921205928552)],[13,15,31,45,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3864508670115,0,20697149224167,[(13, -6528075334168),(11, -3445291613188),(7, 21551247832)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,618800270982,0,3864180761529,[(7, 13004384844364)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,613412459024,0,4441668168712,[(23, 26939059790),(15, 16255481055455)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨12,3263077533826,-13031389631544,17082571745065,[(5, 1829442836793)],[37,39,45,47,55,63,111,127,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3260082203142,0,17070590422329,[(37, 11981322736),(7, 2439257115724)],[39,47,55,63,111,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,1622675557642,-13031389631544,12129265593962,[(37, 6561607904736),(13, 2439257115724)],[45,47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3254694391184,0,20289359761672,[(45, -8160094167710),(39, 26939059790),(15, 3049071394655)],[47,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,8985992051,0,815109366874,[(39, 16255481055455),(23, 3049071394655)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,3598180093,0,782782495126,[(55, 32326871748),(47, 19506577266546),(31, 3658885673586)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨18,3757182821200,0,25381643622834,[(11, -3015988217528)],[75,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,4618505724497,0,29688258139319,[(75, -4306614516485),(15, -3769985271910)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,1367409513406,0,10181680872773,[(79, 19506577266546),(31, -4523982326292)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,4008691445566,0,28818435353437,[(79, 3658885673586),(47, -4523982326292)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,757595234475,0,6060761875800,[(111, 22757673477637),(95, 4268699952517),(63, -5277979380674)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨23,609814278931,0,4878514231448,[(95, 5303166641325)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 4878514231448),(127, 6060761875800)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(24, 103, 248842138882149),(23, 22, -62118150046033),(22, 81, -287288736103474),(21, 26, -588630652513770),(20, 22, -178787816155183),(19, 11, -279781599736792),(18, 3, -64825153703322),(17, 33, -31307857246215),(16, 7, -19328725702858),(15, 15, -281237060292044),(14, 3, -77039395738028),(13, 4, -71435158033183),(12, 1, -30720439726083),(11, 11, -63814760761185),(10, 3, -22062706075460),(9, 8, -171876720308735),(8, 2, -57759078148129),(7, 3, -55777189050738),(6, 1, -27546432803914),(5, 3, -61075860608552),(4, 1, -32549882562876),(3, 2, -36398416249490),(2, 1, -16977143801988),(1, 1, -30827236756282),(0, 1, -30011528764216)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,12,[]⟩,⟨3,9,[]⟩,⟨5,34,[]⟩,⟨7,10,[]⟩,⟨9,18,[]⟩,⟨11,0,[]⟩,⟨13,6,[]⟩]
def batchB007 : List Choice := [⟨15,0,[]⟩,⟨23,14,[]⟩,⟨31,4,[]⟩,⟨37,6,[]⟩,⟨39,4,[]⟩,⟨45,1,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R05503

namespace NOTTKernel.R05503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05503

namespace NOTTKernel.R05503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05503

namespace NOTTKernel.R05503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05503

namespace NOTTKernel.R05503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05503

namespace NOTTKernel.R05503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05503

namespace NOTTKernel.R05503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R05503

namespace NOTTKernel.R05503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,11,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05503
