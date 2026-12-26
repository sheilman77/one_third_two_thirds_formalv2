import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,23,31,511],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031188029790,[],[[35786666666670000,7,6,7],[333333333333300000,4,7,8],[17793151252720000000,1,9],[1311803677707000000000,5,8,9],[31188029790000000,1,0],[31188029790000000,1,1],[31188029790000000,1,2],[31188029790000000,1,3],[31188029790000000,1,4],[31188029790000000,1,5],[31188029790000000,1,6],[31188029790000000,1,7],[31188029790000000,1,8]]⟩
def wire : List Int := ((([10,2,-17902973982306,36,0,0,0,1807384352081,0,0,1,1,0,1804265549102,0,1,0,3118802979,2,1,1,1804265549102,0,1,0,3118802979,3,2,1,1801146746123,0,2,2,6237605958,1,6237605958,5,2,1,1801146746123,0,1,1,6237605958,7,3,1,1798027943144] ++ [0,2,5,9356408937,3,9356408937,9,2,1,1801146746123,0,1,1,6237605958,11,3,1,1798027943144,0,2,9,9356408937,3,9356408937,13,3,1,1798027943144,0,2,9,9356408937,5,9356408937,15,4,1,1794909140165,0,3,13,12475211916,11,12475211916,7,12475211916,23,4]) ++ ([1,2927053406832,0,1,7,-4516101854752,31,5,1,4478404948227,0,2,23,-7756757706975,15,-13417479040310,34,2,1,1801146746123,0,1,2,6237605958,35,3,1,1798027943144,0,2,34,9356408937,3,9356408937,39,4,1,1794909140165,0,2,35,12475211916,7,12475211916,43,4,1,1794909140165] ++ [0,2,35,12475211916,11,12475211916,47,5,1,1791790337186,0,3,43,15594014895,39,15594014895,15,15594014895,55,5,1,2923934603853,0,2,39,-5645127318440,23,15594014895,63,6,1,4475286145248,0,3,55,-9308109248370,47,-16100974848372,31,18712817874,95,6,1,7141878581,0,1,31,26827578417876])) ++ (([127,7,1,4023075602,0,2,95,21831620853,63,31298841487522,151,5,1,2926601270521,0,1,23,2260681555,159,6,1,4477952811916,0,2,151,-9308109248370,31,2712817866,183,6,1,2923482467542,0,2,151,18712817874,55,2712817866,191,7,1,4474834008937,0,3,183,-10859460789765,159,21831620853] ++ [63,3164954177,223,7,1,6689742270,0,2,159,31298841487522,95,3164954177,255,8,1,3570939291,0,3,223,24950423832,191,35770104557168,127,3617090488,287,6,1,4942345456501,0,1,31,-2783643049644,319,7,1,4939226653522,0,2,287,21831620853,63,-3247583557918,351,7,1,471082386855,0,2]) ++ ([287,31298841487522,95,-3247583557918,383,8,1,467963583876,0,3,351,24950423832,319,35770104557168,127,-3711524066192,415,7,1,4941893320190,0,2,287,3164954177,159,-3247583557918,447,8,1,4938774517211,0,3,415,24950423832,319,3617090488,191,-3711524066192,479,8,1,470630250544,0,3,415,35770104557168,351,3617090488] ++ [223,-3711524066192,511,9,1,467511447565,0,4,479,28069226811,447,40241367626814,383,4069226799,255,-4175464574466,1023,10,1,0,0,1,511,4675114475650])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,1023],36,1023,-17902973982306,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1807384352081,0,13966386019881,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] [⟨1,1804265549102,0,13963267216902,[(0, 3118802979)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend [⟨2,1804265549102,0,13963267216902,[(0, 3118802979)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] [⟨3,1801146746123,0,13957029610944,[(2, 6237605958),(1, 6237605958)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1801146746123,0,13957029610944,[(1, 6237605958)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1798027943144,0,13947673202007,[(5, 9356408937),(3, 9356408937)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1801146746123,0,13957029610944,[(1, 6237605958)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1798027943144,0,13947673202007,[(9, 9356408937),(3, 9356408937)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1798027943144,0,13947673202007,[(9, 9356408937),(5, 9356408937)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1794909140165,0,13935197990091,[(13, 12475211916),(11, 12475211916),(7, 12475211916)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2927053406832,0,19595919323426,[(7, -4516101854752)],[23,31,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4478404948227,0,27352677030401,[(23, -7756757706975),(15, -13417479040310)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,1801146746123,0,15738559266570,[(2, 6237605958)],[34,35,39,43,47,55,63,127,183,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend [⟨13,1798027943144,0,15729202857633,[(34, 9356408937),(3, 9356408937)],[35,39,43,47,55,63,127,183,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1794909140165,0,15716727645717,[(35, 12475211916),(7, 12475211916)],[39,47,55,63,127,183,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,1794909140165,0,15716727645717,[(35, 12475211916),(11, 12475211916)],[43,47,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1791790337186,0,15701133630822,[(43, 15594014895),(39, 15594014895),(15, 15594014895)],[47,63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,2923934603853,0,22493999230824,[(39, -5645127318440),(23, 15594014895)],[55,63,127,183,191,255,319,383,447,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,4475286145248,0,31802108479194,[(55, -9308109248370),(47, -16100974848372),(31, 18712817874)],[63,127,191,255,319,383,447,511,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,7141878581,0,525098612525,[(31, 26827578417876)],[95,127,223,255,351,383,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,4023075602,0,503266991672,[(95, 21831620853),(63, 31298841487522)],[127,255,383,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,2926601270521,0,22515332564168,[(23, 2260681555)],[151,159,183,191,223,255,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,4477952811916,0,31823441812538,[(151, -9308109248370),(31, 2712817866)],[159,191,223,255,415,447,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨23,2923482467542,0,25410293668587,[(151, 18712817874),(55, 2712817866)],[183,191,255,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,4474834008937,0,36269754458352,[(183, -10859460789765),(159, 21831620853),(63, 3164954177)],[191,255,447,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,6689742270,0,524600325016,[(159, 31298841487522),(95, 3164954177)],[223,255,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨26,3570939291,0,499649901184,[(223, 24950423832),(191, 35770104557168),(127, 3617090488)],[255,511,1023]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,4942345456501,0,36002975613803,[(31, -2783643049644)],[287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨28,4939226653522,0,40449288259617,[(287, 21831620853),(63, -3247583557918)],[319,383,447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,471082386855,0,4704134126281,[(287, 31298841487522),(95, -3247583557918)],[351,383,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨30,467963583876,0,4679183702449,[(351, 24950423832),(319, 35770104557168),(127, -3711524066192)],[383,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,4941893320190,0,40473288259629,[(287, 3164954177),(159, -3247583557918)],[415,447,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨32,4938774517211,0,44916482102464,[(415, 24950423832),(319, 3617090488),(191, -3711524066192)],[447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,470630250544,0,4703183702461,[(415, 35770104557168),(351, 3617090488),(223, -3711524066192)],[479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨34,467511447565,0,4675114475650,[(479, 28069226811),(447, 40241367626814),(383, 4069226799),(255, -4175464574466)],[511,1023]⟩] (HAppend.hAppend (List.replicate 511 (default : Site)) [⟨35,0,0,0,[(511, 4675114475650)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511]⟩
def initial : Sparse.Cells := [(35, 480, 1771481666138640),(34, 480, -472573282173360),(33, 72, -203028736651218),(32, 142, -5062560890951436),(31, 25, -852711186864630),(30, 124, -391047879387114),(29, 22, -108523837965974),(28, 51, -1812820496872770),(27, 11, -371405555667169),(26, 142, 60180422929524),(25, 25, -43337800085750),(24, 66, -2152876851056052),(23, 12, -275369539837074),(22, 14, -435874275882556),(21, 3, -67194307012887),(20, 51, -105240058912450),(19, 11, -45682119524449),(18, 40, -1311751746718264),(17, 9, -208255786638603),(16, 20, -357123838752420),(15, 6, -107230715715096),(14, 6, -107230715715096),(13, 3, -53652783493296),(12, 1, -17893617573369),(11, 11, -340785482121085),(10, 3, -67201089057552),(9, 8, -142974287620128),(8, 2, -35768522328864),(7, 3, -53652783493296),(6, 1, -17893617573369),(5, 3, -53652783493296),(4, 1, -17893617573369),(3, 2, -35787235146738),(2, 1, -17899855179327),(1, 1, -17899855179327),(0, 1, -17902973982306)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,24,[]⟩,⟨3,22,[]⟩,⟨5,20,[]⟩,⟨7,18,[]⟩]
def batchB004 : List Choice := [⟨9,19,[]⟩,⟨11,17,[]⟩,⟨13,16,[]⟩,⟨15,15,[]⟩,⟨23,14,[]⟩]
def batchB009 : List Choice := [⟨31,13,[]⟩,⟨34,5,[]⟩,⟨35,4,[]⟩,⟨39,2,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,28,[]⟩,⟨127,3,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,3,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB009))⟩
end NOTTKernel.R04062

namespace NOTTKernel.R04062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04062

namespace NOTTKernel.R04062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04062

namespace NOTTKernel.R04062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04062

namespace NOTTKernel.R04062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04062

namespace NOTTKernel.R04062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04062

namespace NOTTKernel.R04062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04062

namespace NOTTKernel.R04062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB009))
end NOTTKernel.R04062

namespace NOTTKernel.R04062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,23,31,511],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04062
