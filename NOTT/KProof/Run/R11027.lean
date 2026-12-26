import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,3,7,7,31,55],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216957517385588655930080,[],[[9316500785532104527420800000,4,3,4],[465557966254158161603556000,12,3,5],[78385191302000000,24,6,2429423538340000,17370884141003613],[383266201966800000,24,7,1214711769170000,9492800247880647],[2807185269485819912600000000,1,0],[2807185269485819912600000000,1,1],[2807185269485819912600000000,1,2],[2807185269485819912600000000,1,3],[2807185269485819912600000000,1,4],[2807185269485819912600000000,1,5],[2807185269485819912600000000,1,6],[2807185269485819912600000000,1,7]]⟩
def wire : List Int := (([8,0,-35741132152969,17,0,0,1,5418853755946,0,0,1,1,1,5416542767166,0,1,0,2310988780,3,2,1,5470067349787,0,1,1,-107049165242,7,3,1,5523591932408,0,1,3,-160573747863,11,3,1,812286635315,0,1,3,13973342143416,15,4,1,865811217936,0,2] ++ [11,-214098330484,7,18631122857888,23,4,1,6232417506852,0,1,7,-2835302297776,31,5,1,1574636792380,0,2,23,23288903572360,15,-3544127872220,39,4,1,9353942963296,0,1,7,-15321404123552,47,5,1,4696162248824,0,2,39,23288903572360,15,-19151755154440,55,5,1,10062768537740,0,2,39,-3544127872220]) ++ ([23,-19151755154440,63,6,1,5404987823268,0,3,55,27946684286832,47,-4252953446664,31,-22982106185328,95,6,1,4621977560,0,1,31,9420088888920,127,7,1,3834973008448,0,2,95,-26812457216216,63,10990103703740,183,6,1,6227795529292,0,1,55,23009838050688,191,7,1,1570014814820,0,2,183,32604465001304] ++ [63,26844811059136,255,8,1,0,0,2,191,12560118518560,127,30679784067584]))
def view : Image := ⟨[0,1,3,7,11,15,23,31,39,47,55,63,95,127,183,191,255],17,255,-35741132152969,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5418853755946,0,23397793504538,[],[0,1,3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩] [⟨1,5416542767166,0,23395482515758,[(0, 2310988780)],[1,3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨2,5470067349787,0,23502531681000,[(1, -107049165242)],[3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨3,5523591932408,0,28374410725956,[(3, -160573747863)],[7,15,23,31,39,47,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨4,812286635315,0,9529189537584,[(3, 13973342143416)],[11,15,31,47,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨5,865811217936,0,9743287868068,[(11, -214098330484),(7, 18631122857888)],[15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6232417506852,0,36576319312648,[(7, -2835302297776)],[23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1574636792380,0,13287415740288,[(23, 23288903572360),(15, -3544127872220)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,9353942963296,0,58440879703392,[(7, -15321404123552)],[39,47,55,63,127,183,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,4696162248824,0,35151976131032,[(39, 23288903572360),(15, -19151755154440)],[47,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,10062768537740,0,67351613864528,[(39, -3544127872220),(23, -19151755154440)],[55,63,127,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5404987823268,0,39404929577696,[(55, 27946684286832),(47, -4252953446664),(31, -22982106185328)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,4621977560,0,3867326851368,[(31, 9420088888920)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,3834973008448,0,30679784067584,[(95, -26812457216216),(63, 10990103703740)],[127,255]⟩]) (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨14,6227795529292,0,45164583519864,[(55, 23009838050688)],[183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1570014814820,0,12560118518560,[(183, 32604465001304),(63, 26844811059136)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(191, 12560118518560),(127, 30679784067584)],[255]⟩])))))).toArray,[0,1,3,7,11,15,23,31,39,47,55,63,95,127,183,191]⟩
def initial : Sparse.Cells := [(16, 21, 36671631506069),(15, 10, -93463119906718),(14, 2, -66845801501200),(13, 11, -332944058516237),(12, 3, -33842779616295),(11, 8, -306584736881214),(10, 2, -112865477602576),(9, 3, -105804402673271),(8, 1, -51327848200846),(7, 3, -62103046283055),(6, 1, -38841746375070),(5, 2, -39461947735905),(4, 1, -21872528186015),(3, 1, -36006444077294),(2, 1, -35845870329431),(1, 1, -35738821164189),(0, 1, -35741132152969)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,40,[]⟩,⟨1,40,[]⟩]
def batchB002 : List Choice := [⟨3,42,[]⟩,⟨7,17,[]⟩,⟨11,27,[]⟩]
def batchB005 : List Choice := [⟨15,13,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R11027

namespace NOTTKernel.R11027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11027

namespace NOTTKernel.R11027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11027

namespace NOTTKernel.R11027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11027

namespace NOTTKernel.R11027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11027

namespace NOTTKernel.R11027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11027

namespace NOTTKernel.R11027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11027

namespace NOTTKernel.R11027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB005))
end NOTTKernel.R11027

namespace NOTTKernel.R11027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,3,7,7,31,55],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11027
