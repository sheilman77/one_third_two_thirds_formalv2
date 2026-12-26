import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058711820426,[],[[161144431914500000,4,6,7],[41942778404270000,7,7,8],[209713892021350000000,26,8,20,177],[65235356030000000,1,0],[65235356030000000,1,1],[65235356030000000,1,2],[65235356030000000,1,3],[65235356030000000,1,4],[65235356030000000,1,5],[65235356030000000,1,6],[65235356030000000,1,7],[65235356030000000,1,8]]⟩
def wire : List Int := (([9,1,-33721415569178,27,0,0,0,4252989660851,0,0,1,1,1,4246466125248,0,1,0,6523535603,2,1,1,4246466125248,0,1,0,6523535603,3,2,1,4239942589645,0,2,2,13047071206,1,13047071206,5,2,1,4239942589645,0,1,1,13047071206,7,3,1,5275906811281] ++ ([0,2,5,-3107892664908,3,-3107892664908,15,4,1,5269383275678,0,1,7,26094142412,23,4,1,5269383275678,0,1,7,26094142412,31,5,1,5380172886509,0,2,23,-553948054155,15,-553948054155,47,5,1,5380172886509,0,1,15,-553948054155,63,6,1,5490962497340,0,2,47,-664737664986] ++ [31,-664737664986,95,6,1,3644891885328,0,1,31,10411686007086,127,7,1,3755681496159,0,2,95,-775527275817,63,12146967008267,175,6,1,1631014925953,0,1,47,22494947763336,191,7,1,1741804536784,0,2,175,-775527275817,63,26244105723892,255,8,1,6523535603,0,2,191,13882248009448,127,29993263684448])) ++ ([263,4,1,5269383275678,0,1,7,26094142412,271,5,1,5262859740075,0,2,263,32617678015,15,32617678015,279,5,1,5262859740075,0,2,263,32617678015,23,32617678015,287,6,1,5373649350906,0,3,279,-664737664986,271,-664737664986,31,39141213618,303,6,1,5373649350906,0,2,271,-664737664986] ++ ([47,39141213618,319,7,1,5484438961737,0,3,303,-775527275817,287,-775527275817,63,45664749221,351,7,1,3638368349725,0,2,287,12146967008267,95,45664749221,383,8,1,3749157960556,0,3,351,-886316886648,319,13882248009448,127,52188284824,431,7,1,1624491390350,0,2,303,26244105723892,175,45664749221,447,8] ++ [1,1735281001181,0,3,431,-886316886648,319,29993263684448,191,52188284824,511,9,1,0,0,3,447,15617529010629,383,33742421645004,255,58711820427])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511],27,511,-33721415569178,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4252989660851,0,32044204347552,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,4246466125248,0,32037680811949,[(0, 6523535603)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] [⟨2,4246466125248,0,32037680811949,[(0, 6523535603)],[2,3,7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,4239942589645,0,32024633740743,[(2, 13047071206),(1, 13047071206)],[3,7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4239942589645,0,32024633740743,[(1, 13047071206)],[5,7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5275906811281,0,35132526405651,[(5, -3107892664908),(3, -3107892664908)],[7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,5269383275678,0,35106432263239,[(7, 26094142412)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5269383275678,0,38966379834626,[(7, 26094142412)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,5380172886509,0,39520327888781,[(23, -553948054155),(15, -553948054155)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,5380172886509,0,35660380317394,[(15, -553948054155)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5490962497340,0,40185065553767,[(47, -664737664986),(31, -664737664986)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,3644891885328,0,29276448229058,[(31, 10411686007086)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3755681496159,0,30051975504875,[(95, -775527275817),(63, 12146967008267)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨13,1631014925953,0,13165432554058,[(47, 22494947763336)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1741804536784,0,13940959829875,[(175, -775527275817),(63, 26244105723892)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,6523535603,0,58711820427,[(191, 13882248009448),(127, 29993263684448)],[255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5269383275678,0,40343197860902,[(7, 26094142412)],[263,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,5262859740075,0,40310580182887,[(263, 32617678015),(15, 32617678015)],[271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,5262859740075,0,44170527754274,[(263, 32617678015),(23, 32617678015)],[279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,5373649350906,0,44835265419260,[(279, -664737664986),(271, -664737664986),(31, 39141213618)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,5373649350906,0,40975317847873,[(271, -664737664986),(47, 39141213618)],[303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5484438961737,0,45610792695077,[(303, -775527275817),(287, -775527275817),(63, 45664749221)],[319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,3638368349725,0,32856104758356,[(287, 12146967008267),(95, 45664749221)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3749157960556,0,33742421645004,[(351, -886316886648),(319, 13882248009448),(127, 52188284824)],[383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨24,1624491390350,0,14731212123981,[(303, 26244105723892),(175, 45664749221)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1735281001181,0,15617529010629,[(431, -886316886648),(319, 29993263684448),(191, 52188284824)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 15617529010629),(383, 33742421645004),(255, 58711820427)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(26, 162, 1028216005671390),(25, 60, -599233504390662),(24, 12, -144583917371583),(23, 75, -1906769623398927),(22, 24, -615415902161916),(21, 36, -1371719011961790),(20, 9, -336389931807222),(19, 18, -672779863614444),(18, 6, -220506154841100),(17, 6, -220506154841100),(16, 3, -110350930454595),(15, 27, 64900550296410),(14, 12, -152678524475529),(13, 3, -44527931327052),(12, 15, -398906856608157),(11, 6, -161555433191604),(10, 9, -342020962836054),(9, 3, -112012774617060),(8, 6, -224025549234120),(7, 3, -110350930454595),(6, 3, -110350930454595),(5, 3, -110429212881831),(4, 1, -33701844962369),(3, 2, -67403689924738),(2, 1, -33714892033575),(1, 1, -33714892033575),(0, 1, -33721415569178)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07791

namespace NOTTKernel.R07791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07791

namespace NOTTKernel.R07791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07791

namespace NOTTKernel.R07791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07791

namespace NOTTKernel.R07791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07791

namespace NOTTKernel.R07791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07791

namespace NOTTKernel.R07791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07791
