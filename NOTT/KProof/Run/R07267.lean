import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041825497905,[],[[18209953212200000,4,6,7],[47985606751480000,7,7,8],[50193397927300000000,25,8,100,943],[46472775450000000,1,0],[46472775450000000,1,1],[46472775450000000,1,2],[46472775450000000,1,3],[46472775450000000,1,4],[46472775450000000,1,5],[46472775450000000,1,6],[46472775450000000,1,7],[46472775450000000,1,8]]⟩
def wire : List Int := (([9,1,-43929845047928,29,0,0,0,5061165290632,0,0,1,1,1,5056518013087,0,1,0,4647277545,2,1,1,5056518013087,0,1,0,4647277545,3,2,1,5051870735542,0,2,2,9294555090,1,9294555090,5,2,1,6244552991351,0,1,1,-2376069956528,7,3,1,6239905713806] ++ ([0,2,5,13941832635,3,-3564104934792,11,3,1,5047223457997,0,1,3,13941832635,15,4,1,6235258436261,0,2,11,-4752139913056,7,18589110180,21,3,1,6239905713806,0,1,5,13941832635,23,4,1,6235258436261,0,2,21,18589110180,7,18589110180,31,5,1,6243868004655,0,2] ++ [23,-43047841970,15,-43047841970,47,5,1,6230611158716,0,1,15,23236387725,63,6,1,6252477573049,0,2,47,-131198485998,31,-51657410364,95,6,1,6043864349050,0,1,31,1200021933630,127,7,1,6052473917444,0,2,95,-60266978758,63,1400025589235,191,7,1,425430050732,0,1,63,40789332656219])) ++ ([255,8,1,225426395127,0,2,191,1600029244840,127,46616380178536,261,3,1,6019126596224,0,1,5,676279185381,263,4,1,6014479318679,0,2,261,18589110180,7,901705580508,271,5,1,6009832041134,0,2,263,23236387725,15,1127131975635,277,4,1,6014479318679,0,2,261,18589110180,21,901705580508] ++ ([279,5,1,6009832041134,0,3,277,23236387725,263,23236387725,23,1127131975635,287,6,1,6018441609528,0,3,279,-51657410364,271,-51657410364,31,1352558370762,303,6,1,6005184763589,0,2,271,27883665270,47,1352558370762,319,7,1,6027051177922,0,3,303,-153064900331,287,-60266978758,63,1577984765889,351,7] ++ [1,5818437953923,0,2,287,1400025589235,95,1577984765889,383,8,1,5827047522317,0,3,351,-68876547152,319,1600029244840,127,1803411161016,447,8,1,200003655605,0,2,319,46616380178536,191,1803411161016,511,9,1,0,0,3,447,1800032900445,383,52443427700853,255,2028837556143])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,261,263,271,277,279,287,303,319,351,383,447,511],29,511,-43929845047928,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5061165290632,0,39560558371621,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,261,263,271,277,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5056518013087,0,39555911094076,[(0, 4647277545)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,261,263,271,277,279,287,303,319,351,383,447,511]⟩] [⟨2,5056518013087,0,39555911094076,[(0, 4647277545)],[2,3,7,11,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,5051870735542,0,39546616538986,[(2, 9294555090),(1, 9294555090)],[3,7,11,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6244552991351,0,44317345562222,[(1, -2376069956528)],[5,7,15,21,23,31,47,63,95,127,191,255,261,263,271,277,279,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6239905713806,0,44303403729587,[(5, 13941832635),(3, -3564104934792)],[7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5047223457997,0,39532674706351,[(3, 13941832635)],[11,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6235258436261,0,44284814619407,[(11, -4752139913056),(7, 18589110180)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6239905713806,0,44316660575526,[(5, 13941832635)],[21,23,31,63,95,127,191,255,277,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6235258436261,0,44298071465346,[(21, 18589110180),(7, 18589110180)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6243868004655,0,44341119307316,[(23, -43047841970),(15, -43047841970)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6230611158716,0,44261578231682,[(15, 23236387725)],[47,63,127,191,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,6252477573049,0,44392776717680,[(47, -131198485998),(31, -51657410364)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6043864349050,0,48584950755921,[(31, 1200021933630)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,6052473917444,0,48645217734679,[(95, -60266978758),(63, 1400025589235)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,425430050732,0,3603444061461,[(63, 40789332656219)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,225426395127,0,2028837556143,[(191, 1600029244840),(127, 46616380178536)],[255,511]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,6019126596224,0,48333057341825,[(5, 676279185381)],[261,263,271,277,279,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,6014479318679,0,48314468231645,[(261, 18589110180),(7, 901705580508)],[263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,6009832041134,0,48291231843920,[(263, 23236387725),(15, 1127131975635)],[271,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,6014479318679,0,48327725077584,[(261, 18589110180),(21, 901705580508)],[277,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,6009832041134,0,48304488689859,[(277, 23236387725),(263, 23236387725),(23, 1127131975635)],[279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,6018441609528,0,48356146100223,[(279, -51657410364),(271, -51657410364),(31, 1352558370762)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,6005184763589,0,48263348178650,[(271, 27883665270),(47, 1352558370762)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,6027051177922,0,48416413078981,[(303, -153064900331),(287, -60266978758),(63, 1577984765889)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,5818437953923,0,52374551153701,[(287, 1400025589235),(95, 1577984765889)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,5827047522317,0,52443427700853,[(351, -68876547152),(319, 1600029244840),(127, 1803411161016)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,200003655605,0,1800032900445,[(319, 46616380178536),(191, 1803411161016)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 1800032900445),(383, 52443427700853),(255, 2028837556143)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,261,263,271,277,279,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(28, 223, 1005103593701421),(27, 70, -44945382176345),(26, 116, -5171892325270767),(25, 37, -1652173534986972),(24, 56, -2585909061294610),(23, 14, -648289647586000),(22, 28, -1290028792100157),(21, 10, -457953010048502),(20, 2, -90992019745118),(19, 9, -416919796910531),(18, 4, -184148624884272),(17, 1, -45624988541530),(16, 37, -62565604758856),(15, 14, -94801367133975),(14, 23, -1062341391158969),(13, 9, -415547322278396),(12, 14, -665852024321041),(11, 5, -238383595516709),(10, 9, -426347519681066),(9, 4, -187460311648002),(8, 1, -46287325894276),(7, 5, -238499777455334),(6, 2, -87803922765316),(5, 3, -141247342194446),(4, 1, -46301267726911),(3, 2, -87831806430586),(2, 1, -43925197770383),(1, 1, -43925197770383),(0, 1, -43929845047928)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,15,[1,2,3,5,6,8,9,11,12,14]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨277,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07267

namespace NOTTKernel.R07267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07267

namespace NOTTKernel.R07267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07267

namespace NOTTKernel.R07267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07267

namespace NOTTKernel.R07267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07267

namespace NOTTKernel.R07267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07267

namespace NOTTKernel.R07267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07267
