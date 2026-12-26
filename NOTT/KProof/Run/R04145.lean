import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,31,31,383],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023871745870,[],[[35495524073820000,7,6,7],[32252237963090000,7,7,8],[21804387915810000000,1,9],[1047172179315000000000,5,8,9],[23871745870000000,1,0],[23871745870000000,1,1],[23871745870000000,1,2],[23871745870000000,1,3],[23871745870000000,1,4],[23871745870000000,1,5],[23871745870000000,1,6],[23871745870000000,1,7],[23871745870000000,1,8]]⟩
def wire : List Int := ((([10,2,-22649409863485,35,0,0,0,2201923362862,0,0,1,1,0,2199536188275,0,1,0,2387174587,2,1,1,2199536188275,0,1,0,2387174587,3,2,1,2197149013688,0,2,2,4774349174,1,4774349174,5,2,1,2197149013688,0,1,1,4774349174,7,3,1,2194761839101] ++ [0,2,5,7161523761,3,7161523761,9,2,1,2197149013688,0,1,1,4774349174,11,3,1,2194761839101,0,2,9,7161523761,3,7161523761,13,3,1,2194761839101,0,2,9,7161523761,5,7161523761,15,4,1,2192374664514,0,3,13,9548698348,11,9548698348,7,9548698348,23,4]) ++ ([1,2192374664514,0,1,7,9548698348,31,5,1,4921030294670,0,2,23,-13643278150780,15,-13643278150780,34,2,1,2197149013688,0,1,2,4774349174,35,3,1,2194761839101,0,2,34,7161523761,3,7161523761,39,4,1,2192374664514,0,2,35,9548698348,7,9548698348,43,4,1,2192374664514] ++ [0,2,35,9548698348,11,9548698348,47,5,1,2189987489927,0,3,43,11935872935,39,11935872935,15,11935872935,55,5,1,2189987489927,0,2,39,11935872935,23,11935872935,63,6,1,4918643120083,0,3,55,-16371933780936,47,-16371933780936,31,14323047522,95,6,1,486849461847,0,1,31,26605084996938])) ++ (([127,7,1,484462287260,0,2,95,16710222109,63,31039265829761,159,6,1,4441342356584,0,1,31,2878127628516,191,7,1,4438955181997,0,2,159,16710222109,63,3357815566602,223,7,1,7161523761,0,2,159,31039265829761,95,3357815566602,255,8,1,4774349174,0,3,223,19097396696,191,35473446662584] ++ [127,3837503504688,287,6,1,6049522557762,0,1,31,-6770953578552,319,7,1,6047135383175,0,2,287,16710222109,63,-7899445841644,351,7,1,1615341724939,0,2,287,31039265829761,95,-7899445841644,383,8,1,1612954550352,0,3,351,19097396696,319,35473446662584,127,-9027938104736,415,7,1,5569834619676,0,2]) ++ ([287,3357815566602,159,-7899445841644,447,8,1,5567447445089,0,3,415,19097396696,319,3837503504688,191,-9027938104736,479,8,1,1135653786853,0,3,415,35473446662584,351,3837503504688,223,-9027938104736,511,9,1,1133266612266,0,4,479,21484571283,447,39907627495407,383,4317191442774,255,-10156430367828,895,9,1,479687938086,0,1] ++ [383,10199399510394,1023,10,1,0,0,2,895,4796879380860,511,11332666122660])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023],35,1023,-22649409863485,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2201923362862,0,17538827310158,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩] [⟨1,2199536188275,0,17536440135571,[(0, 2387174587)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend [⟨2,2199536188275,0,17536440135571,[(0, 2387174587)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩] [⟨3,2197149013688,0,17531665786397,[(2, 4774349174),(1, 4774349174)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2197149013688,0,17531665786397,[(1, 4774349174)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2194761839101,0,17524504262636,[(5, 7161523761),(3, 7161523761)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2197149013688,0,17531665786397,[(1, 4774349174)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2194761839101,0,17524504262636,[(9, 7161523761),(3, 7161523761)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2194761839101,0,17524504262636,[(9, 7161523761),(5, 7161523761)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2192374664514,0,17514955564288,[(13, 9548698348),(11, 9548698348),(7, 9548698348)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2192374664514,0,17514955564288,[(7, 9548698348)],[23,31,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4921030294670,0,31158233715068,[(23, -13643278150780),(15, -13643278150780)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,2197149013688,0,19709717403389,[(2, 4774349174)],[34,35,39,43,47,55,63,127,191,255,319,383,447,511,895,1023]⟩]) (HAppend.hAppend [⟨13,2194761839101,0,19702555879628,[(34, 7161523761),(3, 7161523761)],[35,39,43,47,55,63,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2192374664514,0,19693007181280,[(35, 9548698348),(7, 9548698348)],[39,47,55,63,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,2192374664514,0,19693007181280,[(35, 9548698348),(11, 9548698348)],[43,47,63,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2189987489927,0,19681071308345,[(43, 11935872935),(39, 11935872935),(15, 11935872935)],[47,63,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,2189987489927,0,19681071308345,[(39, 11935872935),(23, 11935872935)],[55,63,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,4918643120083,0,36053005089281,[(55, -16371933780936),(47, -16371933780936),(31, 14323047522)],[63,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,486849461847,0,4553148718130,[(31, 26605084996938)],[95,127,223,255,351,383,479,511,895,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,484462287260,0,5013739259520,[(95, 16710222109),(63, 31039265829761)],[127,255,383,511,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨21,4441342356584,0,32234598981289,[(31, 2878127628516)],[159,191,223,255,415,447,479,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,4438955181997,0,36649682417416,[(159, 16710222109),(63, 3357815566602)],[191,255,447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,7161523761,0,1195333151528,[(159, 31039265829761),(95, 3357815566602)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,4774349174,0,1176235754832,[(223, 19097396696),(191, 35473446662584),(127, 3837503504688)],[255,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,6049522557762,0,46054642117711,[(31, -6770953578552)],[287,319,351,383,415,447,479,511,895,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,6047135383175,0,50469725553838,[(287, 16710222109),(63, -7899445841644)],[319,383,447,511,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨27,1615341724939,0,15015376287950,[(287, 31039265829761),(95, -7899445841644)],[351,383,479,511,895,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,1612954550352,0,14996278891254,[(351, 19097396696),(319, 35473446662584),(127, -9027938104736)],[383,511,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨29,5569834619676,0,46827597356527,[(287, 3357815566602),(159, -7899445841644)],[415,447,479,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,5567447445089,0,51240293618067,[(415, 19097396696),(319, 3837503504688),(191, -9027938104736)],[447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨31,1135653786853,0,11354150693943,[(415, 35473446662584),(351, 3837503504688),(223, -9027938104736)],[479,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,1133266612266,0,11332666122660,[(479, 21484571283),(447, 39907627495407),(383, 4317191442774),(255, -10156430367828)],[511,1023]⟩] (List.replicate 383 (default : Site))) (HAppend.hAppend [⟨33,479687938086,0,4796879380860,[(383, 10199399510394)],[895,1023]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨34,0,0,0,[(895, 4796879380860),(511, 11332666122660)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,895]⟩
def initial : Sparse.Cells := [(34, 562, 1545214329476399),(33, 124, -423871902203041),(32, 438, -3589434573272280),(31, 66, -644897927102616),(30, 124, -5235777568070986),(29, 22, -890692976380548),(28, 124, -1688597441491897),(27, 22, -325200492433157),(26, 51, -2318611459711445),(25, 11, -473437468316417),(24, 124, -246059801035231),(23, 22, -95230723664703),(22, 51, -1762181110103857),(21, 11, -367297575038669),(20, 51, -393926568524855),(19, 11, -106301043986027),(18, 40, -1529379970172467),(17, 9, -203522420202120),(16, 20, -452272044893600),(15, 6, -135753228705690),(14, 6, -135753228705690),(13, 3, -67905260447889),(12, 1, -22642248339724),(11, 11, -398956978952345),(10, 3, -67876614352845),(9, 8, -181004304940920),(8, 2, -45270173631926),(7, 3, -67905260447889),(6, 1, -22642248339724),(5, 3, -67905260447889),(4, 1, -22642248339724),(3, 2, -45284496679448),(2, 1, -22647022688898),(1, 1, -22647022688898),(0, 1, -22649409863485)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,26,[]⟩,⟨3,24,[]⟩,⟨5,22,[]⟩,⟨7,20,[]⟩]
def batchB004 : List Choice := [⟨9,20,[]⟩,⟨11,18,[]⟩,⟨13,17,[]⟩,⟨15,16,[]⟩,⟨23,16,[]⟩]
def batchB009 : List Choice := [⟨31,12,[]⟩,⟨34,8,[]⟩,⟨35,7,[]⟩,⟨39,5,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,20,[]⟩,⟨127,4,[]⟩,⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩]
def batchB028 : List Choice := [⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨895,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB004) (HAppend.hAppend batchB009 batchB028))⟩
end NOTTKernel.R04145

namespace NOTTKernel.R04145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04145

namespace NOTTKernel.R04145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04145

namespace NOTTKernel.R04145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04145

namespace NOTTKernel.R04145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04145

namespace NOTTKernel.R04145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04145

namespace NOTTKernel.R04145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04145

namespace NOTTKernel.R04145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB028 : batchB028.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04145

namespace NOTTKernel.R04145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB004) (Sparse.both passB009 passB028))
end NOTTKernel.R04145

namespace NOTTKernel.R04145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,31,31,383],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04145
