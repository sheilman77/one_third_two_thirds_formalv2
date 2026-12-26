import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,31,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004485093759,[],[[350700151459400000,0,3,4],[255069665084800000,0,6,7],[326596803359200000,0,7,8],[33816690048300000000,26,8,20,177],[4983437510000000,1,0],[4983437510000000,1,1],[4983437510000000,1,2],[4983437510000000,1,3],[4983437510000000,1,4],[4983437510000000,1,5],[4983437510000000,1,6],[4983437510000000,1,7],[4983437510000000,1,8]]⟩
def wire : List Int := (([9,4,-9125386755479,30,0,0,0,680818894725,0,0,1,1,1,680320550974,0,1,0,498343751,2,1,1,680320550974,0,1,0,498343751,3,2,1,679822207223,0,2,2,996687502,1,996687502,5,2,1,679822207223,0,1,1,996687502,7,3,1,679323863472] ++ ([0,2,5,1495031253,3,1495031253,9,2,1,679822207223,0,1,1,996687502,11,3,1,679323863472,0,2,9,1495031253,3,1495031253,13,3,1,679323863472,0,2,9,1495031253,5,1495031253,15,4,1,678825519721,0,3,13,1993375004,11,1993375004,7,1993375004,23,4] ++ [1,678825519721,0,1,7,3508994889598,31,5,1,678327175970,0,2,23,2491718755,15,2491718755,39,4,1,678825519721,0,1,7,1993375004,47,5,1,678327175970,0,2,39,2491718755,15,2491718755,55,5,1,678327175970,0,2,39,3509493233349,23,2491718755,63,6,1,677828832219])) ++ (([0,3,55,2990062506,47,2990062506,31,2990062506,87,5,1,678327175970,0,1,23,2491718755,95,6,1,677828832219,0,2,87,2990062506,31,2990062506,119,6,1,677828832219,0,2,87,2990062506,55,2990062506,127,7,1,677330488468,0,3,119,3488406257,95,3488406257,63,3488406257] ++ [159,6,1,677828832219,0,1,31,2553686713354,191,7,1,677330488468,0,2,159,3488406257,63,2554185057105,223,7,1,677330488468,0,2,159,3488406257,95,3488406257,255,8,1,676832144717,0,3,223,3986750008,191,3986750008,127,3986750008,311,6,1,1495031253,0,1,55,7326960901894]) ++ ([319,7,1,996687502,0,2,311,3488406257,63,8003793046611,375,7,1,996687502,0,2,311,3488406257,119,8003793046611,383,8,1,498343751,0,3,375,3986750008,319,3986750008,127,8680625191328,447,8,1,498343751,0,2,319,2554683400856,191,5414657157736,511,9,1,0,0,3] ++ [447,4485093759,383,4485093759,255,6091489302453])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,311,319,375,383,447,511],30,511,-9125386755479,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,680818894725,0,6109429677489,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,311,319,375,383,447,511]⟩] (HAppend.hAppend [⟨1,680320550974,0,6108931333738,[(0, 498343751)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,311,319,375,383,447,511]⟩] [⟨2,680320550974,0,6108931333738,[(0, 498343751)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,311,319,375,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,679822207223,0,6107934646236,[(2, 996687502),(1, 996687502)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,311,319,375,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,679822207223,0,6107934646236,[(1, 996687502)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,311,319,375,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,679323863472,0,6106439614983,[(5, 1495031253),(3, 1495031253)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,311,319,375,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,679822207223,0,6107934646236,[(1, 996687502)],[9,11,13,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,679323863472,0,6106439614983,[(9, 1495031253),(3, 1495031253)],[11,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,679323863472,0,6106439614983,[(9, 1495031253),(5, 1495031253)],[13,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,678825519721,0,6104446239979,[(13, 1993375004),(11, 1993375004),(7, 1993375004)],[15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,678825519721,0,6104446239979,[(7, 3508994889598)],[23,31,55,63,87,95,119,127,159,191,223,255,311,319,375,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,678327175970,0,6101954521224,[(23, 2491718755),(15, 2491718755)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,678825519721,0,6104446239979,[(7, 1993375004)],[39,47,55,63,119,127,191,255,311,319,375,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,678327175970,0,6101954521224,[(39, 2491718755),(15, 2491718755)],[47,63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,678327175970,0,6101954521224,[(39, 3509493233349),(23, 2491718755)],[55,63,119,127,191,255,311,319,375,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,677828832219,0,6098964458718,[(55, 2990062506),(47, 2990062506),(31, 2990062506)],[63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨16,678327175970,0,6101954521224,[(23, 2491718755)],[87,95,119,127,223,255,375,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,677828832219,0,6098964458718,[(87, 2990062506),(31, 2990062506)],[95,127,223,255,383,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,677828832219,0,6098964458718,[(87, 2990062506),(55, 2990062506)],[119,127,255,375,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,677330488468,0,6095476052461,[(119, 3488406257),(95, 3488406257),(63, 3488406257)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,677828832219,0,5422630657752,[(31, 2553686713354)],[159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,677330488468,0,5419142251495,[(159, 3488406257),(63, 2554185057105)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,677330488468,0,6095476052461,[(159, 3488406257),(95, 3488406257)],[223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,676832144717,0,6091489302453,[(223, 3986750008),(191, 3986750008),(127, 3986750008)],[255,511]⟩] (List.replicate 55 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1495031253,0,11960250024,[(55, 7326960901894)],[311,319,375,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,996687502,0,8471843767,[(311, 3488406257),(63, 8003793046611)],[319,383,447,511]⟩] (List.replicate 55 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,996687502,0,8471843767,[(311, 3488406257),(119, 8003793046611)],[375,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,498343751,0,4485093759,[(375, 3986750008),(319, 3986750008),(127, 8680625191328)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,498343751,0,4485093759,[(319, 2554683400856),(191, 5414657157736)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 4485093759),(383, 4485093759),(255, 6091489302453)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,311,319,375,383,447]⟩
def initial : Sparse.Cells := [(29, 288, 139346495468672),(28, 73, 95014811501235),(27, 100, 105040926016850),(26, 15, 31880092561659),(25, 34, 10768651249816),(24, 6, 10296304903644),(23, 115, -762006433051815),(22, 25, -168165151470601),(21, 39, -213784704529389),(20, 11, -61685469200678),(19, 51, -380515053302745),(18, 9, -50471280199026),(17, 14, -106566892426348),(16, 3, -16832730253860),(15, 28, -223654789396478),(14, 6, -33665460507720),(13, 11, -100297027591354),(12, 3, -27361209953907),(11, 11, -89776023047572),(10, 3, -16840205410125),(9, 8, -72963226543752),(8, 2, -18244793385946),(7, 3, -27367190078919),(6, 1, -9123891724226),(5, 3, -27367190078919),(4, 1, -9123891724226),(3, 2, -18247783448452),(2, 1, -9124888411728),(1, 1, -9124888411728),(0, 1, -9125386755479)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,89,[]⟩]
def batchB001 : List Choice := [⟨2,53,[]⟩,⟨3,41,[]⟩]
def batchB003 : List Choice := [⟨5,37,[]⟩,⟨7,22,[]⟩]
def batchB005 : List Choice := [⟨9,49,[]⟩,⟨11,31,[]⟩]
def batchB007 : List Choice := [⟨13,31,[]⟩,⟨15,20,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨39,6,[]⟩,⟨47,3,[]⟩,⟨55,4,[]⟩,⟨63,2,[]⟩,⟨87,6,[]⟩]
def batchB016 : List Choice := [⟨95,4,[]⟩,⟨119,3,[]⟩,⟨127,2,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨375,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003)) (HAppend.hAppend batchB005 (HAppend.hAppend batchB007 batchB016)))⟩
end NOTTKernel.R01146

namespace NOTTKernel.R01146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01146

namespace NOTTKernel.R01146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01146

namespace NOTTKernel.R01146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01146

namespace NOTTKernel.R01146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01146

namespace NOTTKernel.R01146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01146

namespace NOTTKernel.R01146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01146

namespace NOTTKernel.R01146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01146

namespace NOTTKernel.R01146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01146

namespace NOTTKernel.R01146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01146

namespace NOTTKernel.R01146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB003)) (Sparse.both passB005 (Sparse.both passB007 passB016)))
end NOTTKernel.R01146

namespace NOTTKernel.R01146
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,31,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01146
