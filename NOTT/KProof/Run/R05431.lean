import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,127,95,1023],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012212307678,[],[[25967329033710000,7,4,5],[34963086677300000,4,7,8],[1298366451685000000000,5,5,8],[28776348890850000,7,8,9],[16491075282470000000,1,10],[1229637570627000000000,5,9,10],[11102097890000000,1,0],[11102097890000000,1,1],[11102097890000000,1,2],[11102097890000000,1,3],[11102097890000000,1,4],[11102097890000000,1,5],[11102097890000000,1,6],[11102097890000000,1,7],[11102097890000000,1,8],[11102097890000000,1,9]]⟩
def wire : List Int := (([11,2,-18499372376526,33,0,0,0,1660209626133,0,0,1,1,0,1659099416344,0,1,0,1110209789,2,1,1,1659099416344,0,1,0,1110209789,3,2,1,3601773621373,0,2,2,-3885348410058,1,-3885348410058,5,2,1,1657989206555,0,1,1,2220419578,7,3,1,3600663411584] ++ ([0,2,5,-5828022615087,3,3330629367,9,2,1,1657989206555,0,1,1,2220419578,11,3,1,3600663411584,0,2,9,-5828022615087,3,3330629367,13,3,1,1656878996766,0,2,9,3330629367,5,3330629367,15,4,1,3599553201795,0,3,13,-7770696820116,11,4440839156,7,4440839156,23,4] ++ [1,357402335292,0,1,7,12973044305168,31,5,1,381745252605,0,2,23,-121714586565,15,16089039745950,35,3,1,3600663411585,0,1,3,3330629364,39,4,1,3599553201796,0,2,35,4440839156,7,4440839152,43,4,1,3599553201796,0,2,35,4440839156,11,4440839152,47,5,1,3598442992007])) ++ (([0,3,43,5551048945,39,5551048945,15,5551048940,55,5,1,356292125504,0,2,39,16216305381460,23,5551048940,63,6,1,380635042817,0,3,55,-146057503878,47,19306847695140,31,6661258728,95,6,1,2325508765126,0,1,31,-11662581075126,127,7,1,2349851682440,0,2,95,-170400421198,63,-13784516477361] ++ [159,6,1,5551048942,0,1,31,2257165221978,191,7,1,4440839154,0,2,159,7771468516,63,2633359425641,223,7,1,1949314561463,0,2,159,-13606344587647,95,2633359425641,255,8,1,1973657478777,0,3,223,-194743338512,191,-15753733116984,127,3009553629304,383,8,1,378414623241,0,1,127,15771496473592]) ++ ([511,9,1,2220419578,0,2,383,3385747832967,255,17742933532791,607,7,1,2742758303168,0,1,95,-2920746766294,639,8,1,2767101220482,0,2,607,-194743338512,127,-3337996304336,735,8,1,2366564099505,0,2,607,3009553629304,223,-3337996304336,767,9,1,2390907016819,0,3,735,-219086255826,639,3385747832967] ++ [255,-3755245842378,895,9,1,795664161283,0,2,639,17742933532791,383,-3755245842378,1023,10,1,419469957620,0,3,895,3761942036630,767,19714370591990,511,-4172495380420,2047,11,1,0,0,1,1023,4614169533820])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,2047],33,2047,-18499372376526,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1660209626133,0,11722448992584,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,2047]⟩] (HAppend.hAppend [⟨1,1659099416344,0,11721338782795,[(0, 1110209789)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,2047]⟩] [⟨2,1659099416344,0,13665123197613,[(0, 1110209789)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,2047]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3601773621373,0,17550471607671,[(2, -3885348410058),(1, -3885348410058)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,2047]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1657989206555,0,11719118363217,[(1, 2220419578)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,2047]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3600663411584,0,17547140978304,[(5, -5828022615087),(3, 3330629367)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,2047]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1657989206555,0,13017484814902,[(1, 2220419578)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,2047]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,3600663411584,0,20789291844807,[(9, -5828022615087),(3, 3330629367)],[11,15,31,43,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,2047]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1656878996766,0,13014154185535,[(9, 3330629367),(5, 3330629367)],[13,15,31,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,2047]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3599553201795,0,20784851005651,[(13, -7770696820116),(11, 4440839156),(7, 4440839156)],[15,31,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,2047]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,357402335292,0,4574096673136,[(7, 12973044305168)],[23,31,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,2047]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,381745252605,0,4695811259701,[(23, -121714586565),(15, 16089039745950)],[31,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,2047]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,3600663411585,0,21138922711586,[(3, 3330629364)],[35,39,43,47,55,63,127,191,255,383,511,639,767,895,1023,2047]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3599553201796,0,21134481872430,[(35, 4440839156),(7, 4440839152)],[39,47,55,63,127,191,255,383,511,639,767,895,1023,2047]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,3599553201796,0,24376632738933,[(35, 4440839156),(11, 4440839152)],[43,47,63,127,191,255,383,511,639,767,895,1023,2047]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,3598442992007,0,24371081689988,[(43, 5551048945),(39, 5551048945),(15, 5551048940)],[47,63,127,191,255,383,511,639,767,895,1023,2047]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,356292125504,0,4918176490970,[(39, 16216305381460),(23, 5551048940)],[55,63,127,191,255,383,511,639,767,895,1023,2047]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,380635042817,0,5064233994848,[(55, -146057503878),(47, 19306847695140),(31, 6661258728)],[63,127,191,255,383,511,639,767,895,1023,2047]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,2325508765126,0,19428518038761,[(31, -11662581075126)],[95,127,223,255,383,511,607,639,735,767,895,1023,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,2349851682440,0,19598918459959,[(95, -170400421198),(63, -13784516477361)],[127,255,383,511,639,767,895,1023,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,5551048942,0,2438646037723,[(31, 2257165221978)],[159,191,223,255,511,735,767,1023,2047]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,4440839154,0,2430874569207,[(159, 7771468516),(63, 2633359425641)],[191,255,511,767,1023,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,1949314561463,0,17989864347679,[(159, -13606344587647),(95, 2633359425641)],[223,255,511,735,767,1023,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,1973657478777,0,18184607686191,[(223, -194743338512),(191, -15753733116984),(127, 3009553629304)],[255,511,767,1023,2047]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨24,378414623241,0,3827421986367,[(127, 15771496473592)],[383,511,895,1023,2047]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨25,2220419578,0,441674153400,[(383, 3385747832967),(255, 17742933532791)],[511,1023,2047]⟩]) (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨26,2742758303168,0,25924301764729,[(95, -2920746766294)],[607,639,735,767,895,1023,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,2767101220482,0,26119045103241,[(607, -194743338512),(127, -3337996304336)],[639,767,895,1023,2047]⟩]) (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨28,2366564099505,0,24109453869984,[(607, 3009553629304),(223, -3337996304336)],[735,767,1023,2047]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,2390907016819,0,24328540125810,[(735, -219086255826),(639, 3385747832967),(255, -3755245842378)],[767,1023,2047]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨30,795664161283,0,8376111570450,[(639, 17742933532791),(383, -3755245842378)],[895,1023,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨31,419469957620,0,4614169533820,[(895, 3761942036630),(767, 19714370591990),(511, -4172495380420)],[1023,2047]⟩]) (HAppend.hAppend (List.replicate 1023 (default : Site)) [⟨32,0,0,0,[(1023, 4614169533820)],[2047]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023]⟩
def initial : Sparse.Cells := [(32, 483, 727925636442577),(31, 483, -1500718248392483),(30, 107, -711343350147518),(29, 210, -4510366651176192),(28, 33, -702373055661693),(27, 59, -1375113400478308),(26, 11, -252904342744397),(25, 166, -128919636156363),(24, 48, -202811227669735),(23, 118, -2182290461338382),(22, 22, -409137884144248),(21, 48, -197304549936079),(20, 11, -67658919047019),(19, 48, -959843058402151),(18, 11, -220776128315163),(17, 37, -227165415791453),(16, 8, -62890291243674),(15, 18, -418215460386506),(14, 5, -113822979956196),(13, 5, -113822979956196),(12, 2, -44760559894862),(11, 11, -92487736488777),(10, 3, -30165491341598),(9, 8, -190669419355084),(8, 2, -36985422235584),(7, 3, -69084624257102),(6, 1, -18496041747159),(5, 3, -69084624257102),(4, 1, -18496041747159),(3, 2, -44767221153590),(2, 1, -18498262166737),(1, 1, -18498262166737),(0, 1, -18499372376526)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,37,[]⟩,⟨3,31,[]⟩]
def batchB002 : List Choice := [⟨5,78,[]⟩]
def batchB003 : List Choice := [⟨7,45,[]⟩,⟨9,16,[]⟩,⟨11,14,[]⟩]
def batchB006 : List Choice := [⟨13,21,[]⟩,⟨15,14,[]⟩,⟨23,58,[]⟩]
def batchB009 : List Choice := [⟨31,20,[]⟩,⟨35,3,[]⟩,⟨39,5,[]⟩,⟨43,0,[]⟩,⟨47,3,[]⟩,⟨55,8,[]⟩,⟨63,4,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,4,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨383,2,[]⟩,⟨511,1,[]⟩,⟨607,0,[]⟩,⟨639,0,[]⟩,⟨735,0,[]⟩,⟨767,0,[]⟩,⟨895,0,[]⟩,⟨1023,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB009)))⟩
end NOTTKernel.R05431

namespace NOTTKernel.R05431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05431

namespace NOTTKernel.R05431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05431

namespace NOTTKernel.R05431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05431

namespace NOTTKernel.R05431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05431

namespace NOTTKernel.R05431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05431

namespace NOTTKernel.R05431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05431

namespace NOTTKernel.R05431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05431

namespace NOTTKernel.R05431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05431

namespace NOTTKernel.R05431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 (Sparse.both passB006 passB009)))
end NOTTKernel.R05431

namespace NOTTKernel.R05431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,127,95,1023],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05431
