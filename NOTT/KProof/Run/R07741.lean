import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10054445304502,[],[[368058544922200000,4,4,5],[20777436425800000,4,6,7],[29447039356930000,7,7,8],[31669362508270000000,25,8,100,943],[60494782780000000,1,0],[60494782780000000,1,1],[60494782780000000,1,2],[60494782780000000,1,3],[60494782780000000,1,4],[60494782780000000,1,5],[60494782780000000,1,6],[60494782780000000,1,7],[60494782780000000,1,8]]⟩
def wire : List Int := ((([9,1,-26490506084738,35,0,0,0,3221381555325,0,0,1,1,1,3215332077047,0,1,0,6049478278,2,1,1,3947238240264,0,1,0,-725856684939,3,2,1,3941188761986,0,2,2,12098956556,1,-1451713369878,5,2,1,3209282598769,0,1,1,12098956556,7,3,1,4203085904412] ++ [0,2,5,-2981409916929,3,-785691427278,15,4,1,4480109020556,0,1,7,-1108092464576,23,4,1,248504356209,0,1,7,15818326192812,31,5,1,525527472353,0,2,23,-1385115580720,15,19772907741015,47,5,1,7901824344515,0,1,15,-17108576619795,63,6,1,3947242796312,0,2,47,23727489289218]) ++ ([31,-20530291943754,79,5,1,4251159204303,0,1,15,1144749081265,95,6,1,296577656100,0,2,79,23727489289218,31,1373698897518,111,6,1,7672874528262,0,2,79,-20530291943754,47,1373698897518,127,7,1,3718292980059,0,3,111,27682070837421,95,-23952007267713,63,1602648713771,175,6,1,4411813157868,0,1] ++ [47,20940067119882,191,7,1,457231609665,0,2,175,27682070837421,63,24430078306529,239,7,1,4182863341615,0,2,175,1602648713771,111,24430078306529,255,8,1,228281793412,0,3,239,31636652385624,191,1831598530024,127,27920089493176,258,2,1,3718956446852,0,1,2,456563586824,259,3,1,3712906968574,0,2])) ++ (([258,18148434834,3,684845380236,263,4,1,3974804111000,0,2,259,-1047588569704,7,913127173648,271,5,1,4251827227144,0,2,263,-1385115580720,15,1141408967060,279,5,1,20222562797,0,2,263,19772907741015,23,1141408967060,287,6,1,297245678941,0,3,279,-1662138696864,271,23727489289218,31,1369690760472,303,6] ++ [1,7673542551103,0,2,271,-20530291943754,47,1369690760472,319,7,1,3718961002900,0,3,303,27682070837421,287,-23952007267713,63,1597972553884,335,6,1,4022877410891,0,2,271,1373698897518,79,1369690760472,351,7,1,68295862688,0,3,335,27682070837421,287,1602648713771,95,1597972553884,367,7,1,7444592734850,0,3]) ++ ([335,-23952007267713,303,1602648713771,111,1597972553884,383,8,1,3490011186647,0,4,367,31636652385624,351,-27373722591672,319,1831598530024,127,1826254347296,431,7,1,4183531364456,0,2,303,24430078306529,175,1597972553884,447,8,1,228949816253,0,3,431,31636652385624,319,27920089493176,191,1826254347296,495,8,1,3954581548203,0,3] ++ [431,1831598530024,367,27920089493176,239,1826254347296,511,9,1,0,0,4,495,35591233933827,447,2060548346277,383,31410100679823,255,2054536140708])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,258,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511],35,511,-26490506084738,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3221381555325,0,17973361782835,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,258,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨1,3215332077047,0,17967312304557,[(0, 6049478278)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend [⟨2,3947238240264,0,20163030794208,[(0, -725856684939)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,258,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨3,3941188761986,0,20150931837652,[(2, 12098956556),(1, -1451713369878)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3209282598769,0,17955213348001,[(1, 12098956556)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4203085904412,0,20936623264930,[(5, -2981409916929),(3, -785691427278)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4480109020556,0,26780957280568,[(7, -1108092464576)],[15,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,248504356209,0,5118297072118,[(7, 15818326192812)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,525527472353,0,7008049539553,[(23, -1385115580720),(15, 19772907741015)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,7901824344515,0,52043702266479,[(15, -17108576619795)],[47,63,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,3947242796312,0,28316212977261,[(47, 23727489289218),(31, -20530291943754)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,4251159204303,0,29361839931253,[(15, 1144749081265)],[79,95,111,127,239,255,335,351,367,383,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,296577656100,0,5634350642035,[(79, 23727489289218),(31, 1373698897518)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,7672874528262,0,57656696471305,[(79, -20530291943754),(47, 1373698897518)],[111,127,239,255,367,383,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,3718292980059,0,29974625633884,[(111, 27682070837421),(95, -23952007267713),(63, 1602648713771)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,4411813157868,0,31568205508153,[(47, 20940067119882)],[175,191,239,255,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,457231609665,0,3886134670732,[(175, 27682070837421),(63, 24430078306529)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨17,4182863341615,0,33691188526332,[(175, 1602648713771),(111, 24430078306529)],[239,255,495,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,228281793412,0,2054536140708,[(239, 31636652385624),(191, 1831598530024),(127, 27920089493176)],[255,511]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨19,3718956446852,0,22720355711203,[(2, 456563586824)],[258,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨20,3712906968574,0,22702207276369,[(258, 18148434834),(3, 684845380236)],[259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,3974804111000,0,23749795846073,[(259, -1047588569704),(7, 913127173648)],[263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,4251827227144,0,29366516091140,[(263, -1385115580720),(15, 1141408967060)],[271,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,20222562797,0,3976888105058,[(263, 19772907741015),(23, 1141408967060)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,297245678941,0,5639026801922,[(279, -1662138696864),(271, 23727489289218),(31, 1369690760472)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,7673542551103,0,57662708676874,[(271, -20530291943754),(47, 1369690760472)],[303,319,367,383,431,447,495,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,3718961002900,0,29980637839453,[(303, 27682070837421),(287, -23952007267713),(63, 1597972553884)],[319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨27,4022877410891,0,31718448925572,[(271, 1373698897518),(79, 1369690760472)],[335,351,367,383,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,68295862688,0,4036378088151,[(335, 27682070837421),(287, 1602648713771),(95, 1597972553884)],[351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨29,7444592734850,0,63046753065447,[(335, -23952007267713),(303, 1602648713771),(111, 1597972553884)],[367,383,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,3490011186647,0,31410100679823,[(367, 31636652385624),(351, -27373722591672),(319, 1831598530024),(127, 1826254347296)],[383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨31,4183531364456,0,33697200731901,[(303, 24430078306529),(175, 1597972553884)],[431,447,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,228949816253,0,2060548346277,[(431, 31636652385624),(319, 27920089493176),(191, 1826254347296)],[447,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨33,3954581548203,0,35591233933827,[(431, 1831598530024),(367, 27920089493176),(239, 1826254347296)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨34,0,0,0,[(495, 35591233933827),(447, 2060548346277),(383, 31410100679823),(255, 2054536140708)],[511]⟩])))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,258,259,263,271,279,287,303,319,335,351,367,383,431,447,495]⟩
def initial : Sparse.Cells := [(34, 315, 1853042366907066),(33, 54, -1149335608713318),(32, 72, 60471906359129),(31, 15, -362977369804384),(30, 144, -3803888675251886),(29, 30, -1456923231692960),(28, 45, -237097589752038),(27, 12, -331040942365441),(26, 45, -1288489150133094),(25, 12, -582936837040069),(24, 24, -211418775686987),(23, 9, -83730294461164),(22, 9, -261457690363738),(21, 6, -167081362176022),(20, 3, -80512393777006),(19, 1, -26759799182853),(18, 45, 60000006928167),(17, 9, -210947959087278),(16, 12, -40930438848225),(15, 3, -77995390104315),(14, 24, -664912796803458),(13, 6, -284340984963450),(12, 9, -79668043864122),(11, 3, -86055614360781),(10, 9, -265851966014934),(9, 3, -140815591463961),(8, 6, -73037090756103),(7, 3, -38710605632412),(6, 3, -89489861604576),(5, 3, -86165584210848),(4, 1, -26472357649904),(3, 2, -55140433789459),(2, 1, -27216362769677),(1, 1, -26484456606460),(0, 1, -26490506084738)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,83,[]⟩]
def batchB001 : List Choice := [⟨2,71,[]⟩]
def batchB002 : List Choice := [⟨3,71,[]⟩]
def batchB003 : List Choice := [⟨5,80,[]⟩]
def batchB004 : List Choice := [⟨7,77,[]⟩,⟨15,16,[]⟩]
def batchB006 : List Choice := [⟨23,85,[]⟩]
def batchB007 : List Choice := [⟨31,20,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,4,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨258,16,[]⟩,⟨259,15,[]⟩,⟨263,14,[]⟩,⟨271,4,[]⟩]
def batchB022 : List Choice := [⟨279,13,[]⟩,⟨287,4,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,1,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB006) (HAppend.hAppend batchB007 batchB022)))⟩
end NOTTKernel.R07741

namespace NOTTKernel.R07741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07741

namespace NOTTKernel.R07741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07741

namespace NOTTKernel.R07741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07741

namespace NOTTKernel.R07741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07741

namespace NOTTKernel.R07741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07741

namespace NOTTKernel.R07741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07741

namespace NOTTKernel.R07741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07741

namespace NOTTKernel.R07741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07741

namespace NOTTKernel.R07741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07741

namespace NOTTKernel.R07741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07741

namespace NOTTKernel.R07741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07741

namespace NOTTKernel.R07741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB006) (Sparse.both passB007 passB022)))
end NOTTKernel.R07741

namespace NOTTKernel.R07741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07741
