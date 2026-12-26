import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052243148098,[],[[20500175554700000,4,6,7],[47777678567740000,7,7,8],[50172303876800000000,25,8,100,943],[58047942330000000,1,0],[58047942330000000,1,1],[58047942330000000,1,2],[58047942330000000,1,3],[58047942330000000,1,4],[58047942330000000,1,5],[58047942330000000,1,6],[58047942330000000,1,7],[58047942330000000,1,8]]⟩
def wire : List Int := (([9,1,-43982892354424,30,0,0,0,5069473535774,0,0,1,1,1,5063668741541,0,1,0,5804794233,2,1,1,6251182942343,0,1,0,-1181709406569,3,2,1,6245378148110,0,2,2,11609588466,1,-2363418813138,5,2,1,5057863947308,0,1,1,11609588466,7,3,1,6239573353877] ++ ([0,2,5,-3545128219707,3,17414382699,11,3,1,6239573353877,0,1,3,17414382699,15,4,1,6233768559644,0,2,11,23219176932,7,23219176932,21,3,1,5052059153075,0,1,5,17414382699,23,4,1,6233768559644,0,2,21,-4726837626276,7,23219176932,31,5,1,6242887893215,0,2] ++ [23,-45596667855,15,-45596667855,47,5,1,6227963765411,0,1,15,29023971165,63,6,1,6252007226786,0,2,47,-144260768250,31,-54716001426,95,6,1,6017157215632,0,1,31,1354384065498,127,7,1,6026276549203,0,2,95,-63835334997,63,1580114743081,191,7,1,470998002722,0,1,63,40467064568448])) ++ (([255,8,1,245267325139,0,2,191,1805845420664,127,46248073792512,258,2,1,6005915617204,0,1,2,490534650278,259,3,1,6000110822971,0,2,258,17414382699,3,735801975417,263,4,1,5994306028738,0,2,259,23219176932,7,981069300556,267,4,1,5994306028738,0,2,259,23219176932,11,981069300556] ++ [271,5,1,5988501234505,0,3,267,29023971165,263,29023971165,15,1226336625695,279,5,1,5988501234505,0,2,263,29023971165,23,1226336625695,287,6,1,5997620568076,0,3,279,-54716001426,271,-54716001426,31,1471603950834,303,6,1,5982696440272,0,2,271,34828765398,47,1471603950834,319,7,1,6006739901647]) ++ ([0,3,303,-168304229625,287,-63835334997,63,1716871275973,351,7,1,5771889890493,0,2,287,1580114743081,95,1716871275973,383,8,1,5781009224064,0,3,351,-72954668568,319,1805845420664,127,1962138601112,447,8,1,225730677583,0,2,319,46248073792512,191,1962138601112,511,9,1,0,0,3,447,2031576098247] ++ [383,52029083016576,255,2207405926251])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,258,259,263,267,271,279,287,303,319,351,383,447,511],30,511,-43982892354424,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5069473535774,0,39668457737648,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,258,259,263,267,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5063668741541,0,39662652943415,[(0, 5804794233)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,259,263,267,271,279,287,303,319,351,383,447,511]⟩] [⟨2,6251182942343,0,44397785618819,[(0, -1181709406569)],[2,3,7,11,15,23,31,47,63,95,127,191,255,258,259,263,267,271,279,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,6245378148110,0,44386176030353,[(2, 11609588466),(1, -2363418813138)],[3,7,11,15,23,31,47,63,95,127,191,255,259,263,267,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5057863947308,0,39651043354949,[(1, 11609588466)],[5,7,15,21,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6239573353877,0,44368761647654,[(5, -3545128219707),(3, 17414382699)],[7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6239573353877,0,44368761647654,[(3, 17414382699)],[11,15,31,47,63,95,127,191,255,267,271,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6233768559644,0,44345542470722,[(11, 23219176932),(7, 23219176932)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5052059153075,0,39633628972250,[(5, 17414382699)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6233768559644,0,44360466598526,[(21, -4726837626276),(7, 23219176932)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6242887893215,0,44406063266381,[(23, -45596667855),(15, -45596667855)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6227963765411,0,44316518499557,[(15, 29023971165)],[47,63,127,191,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,6252007226786,0,44460779267807,[(47, -144260768250),(31, -54716001426)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6017157215632,0,48391644383766,[(31, 1354384065498)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,6026276549203,0,48455479718763,[(95, -63835334997),(63, 1580114743081)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,470998002722,0,3993714699359,[(63, 40467064568448)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,245267325139,0,2207405926251,[(191, 1805845420664),(127, 46248073792512)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨17,6005915617204,0,48215831957328,[(2, 490534650278)],[258,259,263,267,271,279,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨18,6000110822971,0,48198417574629,[(258, 17414382699),(3, 735801975417)],[259,263,267,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5994306028738,0,48175198397697,[(259, 23219176932),(7, 981069300556)],[263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,5994306028738,0,48175198397697,[(259, 23219176932),(11, 981069300556)],[267,271,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,5988501234505,0,48146174426532,[(267, 29023971165),(263, 29023971165),(15, 1226336625695)],[271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5988501234505,0,48161098554336,[(263, 29023971165),(23, 1226336625695)],[279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,5997620568076,0,48215814555762,[(279, -54716001426),(271, -54716001426),(31, 1471603950834)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5982696440272,0,48111345661134,[(271, 34828765398),(47, 1471603950834)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,6006739901647,0,48279649890759,[(303, -168304229625),(287, -63835334997),(63, 1716871275973)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,5771889890493,0,51956128348008,[(287, 1580114743081),(95, 1716871275973)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,5781009224064,0,52029083016576,[(351, -72954668568),(319, 1805845420664),(127, 1962138601112)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,225730677583,0,2031576098247,[(319, 46248073792512),(191, 1962138601112)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 2031576098247),(383, 52029083016576),(255, 2207405926251)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,258,259,263,267,271,279,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(29, 258, 1453215588150689),(28, 84, 31228226369166),(27, 137, -5929935230730180),(26, 44, -1913557614547594),(25, 70, -3150468566079788),(24, 21, -940852731901775),(23, 35, -1578206189093889),(22, 10, -453129987189090),(21, 16, -718601281890450),(20, 5, -224105420971588),(19, 6, -270634957862464),(18, 3, -134678547323038),(17, 1, -44674067110715),(16, 37, -28388192283244),(15, 14, -83138313442454),(14, 23, -1034237411957862),(13, 9, -406107282945297),(12, 14, -649677217400726),(11, 5, -230166730011863),(10, 9, -418296739534779),(9, 4, -187574519656396),(8, 1, -43948063589026),(7, 5, -230311849867688),(6, 2, -91458669780458),(5, 3, -138969275971890),(4, 1, -43965477971725),(3, 2, -91493498545856),(2, 1, -45164601760993),(1, 1, -43977087560191),(0, 1, -43982892354424)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,3,[]⟩,⟨255,0,[]⟩,⟨258,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07265

namespace NOTTKernel.R07265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07265

namespace NOTTKernel.R07265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07265

namespace NOTTKernel.R07265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07265

namespace NOTTKernel.R07265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07265

namespace NOTTKernel.R07265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07265

namespace NOTTKernel.R07265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07265
