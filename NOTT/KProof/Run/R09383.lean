import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09383
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,63,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003882362517,[],[[689232399224900000,0,3,4],[197662459991400000,0,6,7],[5794015333690000,7,7,8],[55164987446800000,6,8],[4313736130000000,1,0],[4313736130000000,1,1],[4313736130000000,1,2],[4313736130000000,1,3],[4313736130000000,1,4],[4313736130000000,1,5],[4313736130000000,1,6],[4313736130000000,1,7],[4313736130000000,1,8]]⟩
def wire : List Int := (([9,7,-8572987670565,32,0,0,0,555532236983,0,0,1,1,0,555100863370,0,1,0,431373613,2,1,0,555100863370,0,1,0,431373613,3,2,1,749983179202,0,2,2,-389764631664,1,-389764631664,5,2,1,554669489757,0,1,1,862747226,7,3,1,749551805589] ++ ([0,2,5,-584646947496,3,1294120839,11,3,1,749551805589,0,1,3,1294120839,15,4,1,749120431976,0,2,11,1725494452,7,1725494452,21,3,1,554238116144,0,1,5,6893618113088,23,4,1,749120431976,0,2,21,-779529263328,7,6894049486701,31,5,1,748689058363,0,2] ++ [23,2156868065,15,2156868065,47,5,1,748689058363,0,1,15,2156868065,63,6,1,748257684750,0,2,47,2588241678,31,2588241678,85,4,1,553806742531,0,1,21,1725494452,87,5,1,748689058363,0,2,85,-974411579160,23,2156868065,95,6,1,748257684750,0,2,87,2588241678])) ++ (([31,2588241678,127,7,1,747826311137,0,2,95,3019615291,63,3019615291,191,7,1,24414526650,0,1,63,7043526706614,255,8,1,23983153037,0,2,191,3450988904,127,5790745264800,259,3,1,726000026165,0,1,3,71949459111,263,4,1,725568652552,0,2,259,1725494452,7,95932612148] ++ [267,4,1,725568652552,0,2,259,1725494452,11,95932612148,271,5,1,725137278939,0,3,267,2156868065,263,2156868065,15,119915765185,279,5,1,725137278939,0,2,263,6894480860314,23,119915765185,287,6,1,724705905326,0,3,279,2588241678,271,2588241678,31,143898918222,303,6,1,724705905326]) ++ ([0,2,271,2588241678,47,143898918222,319,7,1,724274531713,0,3,303,3019615291,287,3019615291,63,167882071259,343,6,1,724705905326,0,2,279,2588241678,87,143898918222,351,7,1,724274531713,0,3,343,3019615291,287,3019615291,95,167882071259,383,8,1,723843158100,0,3,351,3450988904] ++ [319,3450988904,127,191865224296,447,8,1,431373613,0,2,319,7767369864714,191,191865224296,511,9,1,0,0,3,447,3882362517,383,6514588422900,255,215848377333])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,191,255,259,263,267,271,279,287,303,319,343,351,383,447,511],32,511,-8572987670565,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,555532236983,0,5432731034962,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,191,255,259,263,267,271,279,287,303,319,343,351,383,447,511]⟩] (HAppend.hAppend [⟨1,555100863370,0,5432299661349,[(0, 431373613)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,191,255,259,263,267,271,279,287,303,319,343,351,383,447,511]⟩] [⟨2,555100863370,0,5627613350794,[(0, 431373613)],[2,3,7,11,15,23,31,47,63,87,95,127,191,255,259,263,267,271,279,287,303,319,343,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,749983179202,0,6017377982458,[(2, -389764631664),(1, -389764631664)],[3,7,11,15,23,31,47,63,87,95,127,191,255,259,263,267,271,279,287,303,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,554669489757,0,5431436914123,[(1, 862747226)],[5,7,15,21,23,31,47,63,85,87,95,127,191,255,263,271,279,287,303,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,749551805589,0,6016083861619,[(5, -584646947496),(3, 1294120839)],[7,15,23,31,47,63,87,95,127,191,255,263,271,279,287,303,319,343,351,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,749551805589,0,6016083861619,[(3, 1294120839)],[11,15,31,47,63,95,127,191,255,267,271,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,749120431976,0,6014358367167,[(11, 1725494452),(7, 1725494452)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,554238116144,0,5039515414394,[(5, 6893618113088)],[21,23,31,63,85,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,749120431976,0,6014358367167,[(21, -779529263328),(7, 6894049486701)],[23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,748689058363,0,6012201499102,[(23, 2156868065),(15, 2156868065)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,748689058363,0,6012201499102,[(15, 2156868065)],[47,63,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,748257684750,0,6009613257424,[(47, 2588241678),(31, 2588241678)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨13,553806742531,0,5037789919942,[(21, 1725494452)],[85,87,95,127,255,343,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,748689058363,0,6012201499102,[(85, -974411579160),(23, 2156868065)],[87,95,127,255,343,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,748257684750,0,6009613257424,[(87, 2588241678),(31, 2588241678)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,747826311137,0,6006593642133,[(95, 3019615291),(63, 3019615291)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,24414526650,0,195747586813,[(63, 7043526706614)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,23983153037,0,215848377333,[(191, 3450988904),(127, 5790745264800)],[255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,726000026165,0,6527529631290,[(3, 71949459111)],[259,263,267,271,279,287,303,319,343,351,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,725568652552,0,6525804136838,[(259, 1725494452),(7, 95932612148)],[263,271,279,287,303,319,343,351,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,725568652552,0,6525804136838,[(259, 1725494452),(11, 95932612148)],[267,271,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,725137278939,0,6523647268773,[(267, 2156868065),(263, 2156868065),(15, 119915765185)],[271,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,725137278939,0,6523647268773,[(263, 6894480860314),(23, 119915765185)],[279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,724705905326,0,6521059027095,[(279, 2588241678),(271, 2588241678),(31, 143898918222)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,724705905326,0,6521059027095,[(271, 2588241678),(47, 143898918222)],[303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,724274531713,0,6518039411804,[(303, 3019615291),(287, 3019615291),(63, 167882071259)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨27,724705905326,0,6521059027095,[(279, 2588241678),(87, 143898918222)],[343,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,724274531713,0,6518039411804,[(343, 3019615291),(287, 3019615291),(95, 167882071259)],[351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,723843158100,0,6514588422900,[(351, 3450988904),(319, 3450988904),(127, 191865224296)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,431373613,0,3882362517,[(319, 7767369864714),(191, 191865224296)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,0,0,0,[(447, 3882362517),(383, 6514588422900),(255, 215848377333)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,85,87,95,127,191,255,259,263,267,271,279,287,303,319,343,351,383,447]⟩
def initial : Sparse.Cells := [(31, 274, 145325319341255),(30, 79, 47073746457697),(29, 153, -905907772215660),(28, 60, -287409131741286),(27, 14, -29222866852280),(26, 65, -460329722453076),(25, 19, -168673504126505),(24, 32, -195389508375661),(23, 9, -18469671216767),(22, 14, -124448198185362),(21, 4, -35507480341364),(20, 5, -44567888226438),(19, 2, -17780742939010),(18, 42, -1945022091311),(17, 14, -161685435781),(16, 28, -163972517914586),(15, 14, -65286007814357),(14, 5, -11495984401725),(13, 1, -1676349942186),(12, 14, -98771059328377),(11, 5, -44981035915745),(10, 9, -53826258796124),(9, 4, -8853850352639),(8, 1, -1678075436638),(7, 5, -44991820256070),(6, 2, -17922053615554),(5, 3, -27078394112776),(4, 1, -8571693549726),(3, 2, -17924641857232),(2, 1, -8572556296952),(1, 1, -8572556296952),(0, 1, -8572987670565)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,45,[]⟩,⟨5,28,[]⟩,⟨7,19,[]⟩]
def batchB003 : List Choice := [⟨11,24,[]⟩,⟨15,8,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,10,[]⟩,⟨263,3,[]⟩,⟨267,5,[]⟩,⟨271,4,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,2,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R09383

namespace NOTTKernel.R09383
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09383

namespace NOTTKernel.R09383
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09383

namespace NOTTKernel.R09383
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09383

namespace NOTTKernel.R09383
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09383

namespace NOTTKernel.R09383
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09383

namespace NOTTKernel.R09383
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R09383

namespace NOTTKernel.R09383
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,63,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09383
