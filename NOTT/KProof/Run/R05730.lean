import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,111],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048983175952,[],[[50000000000000000,7,4,5],[1556415300477000000000,5,5,7],[3443584699523000000,27,8688],[61228969940000000,1,0],[61228969940000000,1,1],[61228969940000000,1,2],[61228969940000000,1,3],[61228969940000000,1,4],[61228969940000000,1,5],[61228969940000000,1,6],[61228969940000000,1,7]]⟩
def wire : List Int := (([8,6,-28539155290584,23,0,0,0,3492567875475,-20661508197138,0,1,1,0,3486444978481,-20661508197138,1,0,6122896994,2,1,1,3486444978481,0,1,0,6122896994,3,2,1,3480322081487,0,2,2,12245793988,1,12245793988,5,2,1,3480322081487,-20661508197138,1,1,12245793988,7,3,1,6273364484970] ++ [0,2,5,-8379127210449,3,-8379127210449,9,2,1,3480322081487,-20661508197138,1,1,12245793988,11,3,1,3474199184493,0,2,9,18368690982,3,18368690982,13,3,1,3474199184493,-20661508197138,2,9,18368690982,5,18368690982,15,4,1,6267241587976,0,3,13,-11172169613932,11,-11172169613932,7,24491587976,23,4]) ++ ([1,24491587976,0,1,7,24995491587976,31,5,1,18368690982,0,2,23,30614484970,15,31244364484970,39,4,1,8154410987022,0,1,7,-7524186008208,47,5,1,8148288090028,0,2,39,30614484970,15,-9405232510260,55,5,1,1905538090028,0,2,39,31244364484970,23,-9405232510260,63,6,1,1899415193034] ++ ([0,3,55,36737381964,47,37493237381964,31,-11286279012312,75,4,1,3468076287499,0,1,11,24491587976,79,5,1,6261118690982,0,2,75,-13965212017415,15,30614484970,95,6,1,12245793988,0,2,79,37493237381964,31,36737381964,111,6,1,8142165193034,0,2,79,-11286279012312,47,36737381964,127,7] ++ [1,1893292296040,0,3,111,43742110278958,95,-13167325514364,63,42860278958,239,7,1,6248872896994,0,1,111,13253046072280,255,8,1,0,0,2,239,49990983175952,127,15146338368320])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,239,255],23,255,-28539155290584,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3492567875475,-20661508197138,18681097789399,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] [⟨1,3486444978481,-20661508197138,18674974892405,[(0, 6122896994)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,3486444978481,0,18674974892405,[(0, 6122896994)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,3480322081487,0,18662729098417,[(2, 12245793988),(1, 12245793988)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3480322081487,-20661508197138,18662729098417,[(1, 12245793988)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6273364484970,0,27041856308866,[(5, -8379127210449),(3, -8379127210449)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3480322081487,-20661508197138,22106313797940,[(1, 12245793988)],[9,11,13,15,31,47,63,75,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3474199184493,0,22087945106958,[(9, 18368690982),(3, 18368690982)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3474199184493,-20661508197138,22087945106958,[(9, 18368690982),(5, 18368690982)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6267241587976,0,33260114720890,[(13, -11172169613932),(11, -11172169613932),(7, 24491587976)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,24491587976,0,2046364720890,[(7, 24995491587976)],[23,31,55,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,18368690982,0,2015750235920,[(23, 30614484970),(15, 31244364484970)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,8154410987022,0,46470300514212,[(7, -7524186008208)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,8148288090028,0,52682436029242,[(39, 30614484970),(15, -9405232510260)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1905538090028,0,15225936029242,[(39, 31244364484970),(23, -9405232510260)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1899415193034,0,15189198647278,[(55, 36737381964),(47, 37493237381964),(31, -11286279012312)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨16,3468076287499,0,25507038218505,[(11, 24491587976)],[75,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,6261118690982,0,39472250235920,[(75, -13965212017415),(15, 30614484970)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,12245793988,0,1979012853956,[(79, 37493237381964),(31, 36737381964)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,8142165193034,0,58888448647278,[(79, -11286279012312),(47, 36737381964)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1893292296040,0,15146338368320,[(111, 43742110278958),(95, -13167325514364),(63, 42860278958)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨21,6248872896994,0,49990983175952,[(111, 13253046072280)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 49990983175952),(127, 15146338368320)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(22, 94, 456271866764590),(21, 22, -785683168118002),(20, 72, -948382957507392),(19, 22, -1077250181708162),(18, 22, -117919692620734),(17, 11, -436083703413402),(16, 3, -85433778961932),(15, 28, -427058435810388),(14, 6, -103468170196872),(13, 11, -517421520360932),(12, 3, -133272299454777),(11, 11, -94665711610540),(10, 3, -35713266666225),(9, 8, -308999204278985),(8, 2, -98327852211516),(7, 3, -85507253725860),(6, 1, -49182294796740),(5, 3, -110699741430153),(4, 1, -49182294796740),(3, 2, -57041573199204),(2, 1, -28533032393590),(1, 1, -49194540590728),(0, 1, -49200663487722)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,34,[]⟩,⟨3,19,[]⟩]
def batchB002 : List Choice := [⟨5,58,[]⟩,⟨7,16,[]⟩]
def batchB004 : List Choice := [⟨9,34,[]⟩,⟨11,8,[]⟩,⟨13,12,[]⟩,⟨15,6,[]⟩,⟨23,23,[1]⟩,⟨31,5,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]
def batchB012 : List Choice := [⟨55,1,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB012))⟩
end NOTTKernel.R05730

namespace NOTTKernel.R05730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05730

namespace NOTTKernel.R05730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05730

namespace NOTTKernel.R05730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05730

namespace NOTTKernel.R05730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05730

namespace NOTTKernel.R05730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05730

namespace NOTTKernel.R05730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05730

namespace NOTTKernel.R05730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05730

namespace NOTTKernel.R05730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB012))
end NOTTKernel.R05730

namespace NOTTKernel.R05730
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,111],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05730
