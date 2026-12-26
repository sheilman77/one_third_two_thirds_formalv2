import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,2],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052852695903,[],[[21383168288300000,3,6,7,6],[47720623936860000,7,7,8],[50141059234310000000,25,8,100,943],[58725217670000000,1,0],[58725217670000000,1,1],[58725217670000000,1,2],[58725217670000000,1,3],[58725217670000000,1,4],[58725217670000000,1,5],[58725217670000000,1,6],[58725217670000000,1,7],[58725217670000000,1,8]]⟩
def wire : List Int := (([9,4,-43946880163124,31,0,0,0,5066958619332,0,0,1,1,1,5061086097565,0,1,0,5872521767,2,1,1,6247182205516,0,1,0,-1180223586184,3,2,1,6241309683749,0,2,2,11745043534,1,-2360447172368,5,2,1,5055213575798,0,1,1,11745043534,7,3,1,6235437161982] ++ ([0,2,5,-3540670758552,3,17617565301,9,2,1,5055213575798,0,1,1,11745043534,11,3,1,6235437161982,0,2,9,-3540670758552,3,17617565301,13,3,1,5049341054031,0,2,9,17617565301,5,17617565301,15,4,1,6229564640215,0,3,13,-4720894344736,11,23490087068,7,23490087068,23,4] ++ [1,6249450986724,0,1,7,-56055298968,31,5,1,6243578464957,0,2,23,29362608835,15,-70069123710,63,6,1,6237705943190,0,1,31,35235130602,87,5,1,6009860435566,0,1,23,1197952755790,95,6,1,6003987913799,0,2,87,35235130602,31,1437543306948,127,7,1,5998115392032,0,2])) ++ (([95,41107652369,63,1677133858106,191,7,1,487506602670,0,1,63,40251395383640,255,8,1,247916051512,0,2,191,1916724409264,127,46001594724160,258,2,1,5999266154004,0,1,2,495832103024,259,3,1,5993393632237,0,2,258,17617565301,3,743748154536,263,4,1,5987521110470,0,2,259,23490087068] ++ [7,991664206048,267,4,1,5987521110470,0,2,259,23490087068,11,991664206048,271,5,1,5981648588703,0,3,267,29362608835,263,29362608835,15,1239580257560,279,5,1,6001534935212,0,2,263,-70069123710,23,1239580257560,287,6,1,5995662413445,0,3,279,35235130602,271,-84082948452,31,1487496309072,319,7]) ++ ([1,5989789891678,0,2,287,41107652369,63,1735412360584,343,6,1,5761944384054,0,2,279,1437543306948,87,1487496309072,351,7,1,5756071862287,0,3,343,41107652369,287,1677133858106,95,1735412360584,383,8,1,5750199340520,0,3,351,46980174136,319,1916724409264,127,1983328412096,447,8,1,239590551158,0,2] ++ [319,46001594724160,191,1983328412096,511,9,1,0,0,3,447,2156314960422,383,51751794064680,255,2231244463608])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,258,259,263,267,271,279,287,319,343,351,383,447,511],31,511,-43946880163124,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5066958619332,0,39670545548916,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,258,259,263,267,271,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5061086097565,0,39664673027149,[(0, 5872521767)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,259,263,267,271,279,287,319,343,351,383,447,511]⟩] [⟨2,6247182205516,0,44409057458953,[(0, -1180223586184)],[2,3,7,11,15,23,31,63,87,95,127,191,255,258,259,263,267,271,279,287,319,343,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6241309683749,0,44397312415419,[(2, 11745043534),(1, -2360447172368)],[3,7,11,15,23,31,63,87,95,127,191,255,259,263,267,271,279,287,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5055213575798,0,39652927983615,[(1, 11745043534)],[5,7,13,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6235437161982,0,44379694850118,[(5, -3540670758552),(3, 17617565301)],[7,15,23,31,63,87,95,127,191,255,263,271,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,5055213575798,0,39652927983615,[(1, 11745043534)],[9,11,13,15,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6235437161982,0,44379694850118,[(9, -3540670758552),(3, 17617565301)],[11,15,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5049341054031,0,39635310418314,[(9, 17617565301),(5, 17617565301)],[13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6229564640215,0,44356204763050,[(13, -4720894344736),(11, 23490087068),(7, 23490087068)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6249450986724,0,44455636495595,[(7, -56055298968)],[23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,6243578464957,0,44426273886760,[(23, 29362608835),(15, -70069123710)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,6237705943190,0,44391038756158,[(31, 35235130602)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,6009860435566,0,48309181970739,[(23, 1197952755790)],[87,95,127,255,343,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6003987913799,0,48273946840137,[(87, 35235130602),(31, 1437543306948)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,5998115392032,0,48232839187768,[(95, 41107652369),(63, 1677133858106)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,487506602670,0,4139643372518,[(63, 40251395383640)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,247916051512,0,2231244463608,[(191, 1916724409264),(127, 46001594724160)],[255,511]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨18,5999266154004,0,48185404649703,[(2, 495832103024)],[258,259,263,267,271,279,287,319,343,351,383,447,511]⟩] [⟨19,5993393632237,0,48167787084402,[(258, 17617565301),(3, 743748154536)],[259,263,267,271,279,287,319,343,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,5987521110470,0,48144296997334,[(259, 23490087068),(7, 991664206048)],[263,271,279,287,319,343,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,5987521110470,0,48144296997334,[(259, 23490087068),(11, 991664206048)],[267,271,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,5981648588703,0,48114934388499,[(267, 29362608835),(263, 29362608835),(15, 1239580257560)],[271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,6001534935212,0,48234252467553,[(263, -70069123710),(23, 1239580257560)],[279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,5995662413445,0,48199017336951,[(279, 35235130602),(271, -84082948452),(31, 1487496309072)],[287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,5989789891678,0,48157909684582,[(287, 41107652369),(63, 1735412360584)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,5761944384054,0,51839881891185,[(279, 1437543306948),(87, 1487496309072)],[343,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,5756071862287,0,51798774238816,[(343, 41107652369),(287, 1677133858106),(95, 1735412360584)],[351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,5750199340520,0,51751794064680,[(351, 46980174136),(319, 1916724409264),(127, 1983328412096)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,239590551158,0,2156314960422,[(319, 46001594724160),(191, 1983328412096)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,0,0,0,[(447, 2156314960422),(383, 51751794064680),(255, 2231244463608)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,258,259,263,267,271,279,287,319,343,351,383,447]⟩
def initial : Sparse.Cells := [(30, 240, 1368041120576140),(29, 62, -7114269798065),(28, 142, -6158838982127346),(27, 66, -2876695803749622),(26, 12, -524095812454148),(25, 51, -2303845844391940),(24, 40, -1810647968361743),(23, 9, -406070371769090),(22, 20, -905256208670820),(21, 6, -270349020157334),(20, 6, -270349020157334),(19, 3, -134542971291410),(18, 1, -44631271646284),(17, 36, -28776712919061),(16, 11, -71166368871341),(15, 25, -1128734180653624),(14, 14, -633826442134575),(13, 3, -135425819374806),(12, 11, -513931718091381),(11, 11, -514319304528003),(10, 3, -139019677642176),(9, 8, -374827161722652),(8, 2, -87823290065044),(7, 3, -138851511745272),(6, 1, -43929262597823),(5, 3, -138851511745272),(4, 1, -43929262597823),(3, 2, -91416813519499),(2, 1, -45127103749308),(1, 1, -43941007641357),(0, 1, -43946880163124)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[1]⟩,⟨255,0,[]⟩,⟨258,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01332

namespace NOTTKernel.R01332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01332

namespace NOTTKernel.R01332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01332

namespace NOTTKernel.R01332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01332

namespace NOTTKernel.R01332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01332

namespace NOTTKernel.R01332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01332

namespace NOTTKernel.R01332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,2],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01332
