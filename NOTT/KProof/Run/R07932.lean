import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002503422324,[],[[339882121807500000,0,6,7],[563850687622800000,0,7,8],[48133595284850000000,26,8,20,177],[2781580360000000,1,0],[2781580360000000,1,1],[2781580360000000,1,2],[2781580360000000,1,3],[2781580360000000,1,4],[2781580360000000,1,5],[2781580360000000,1,6],[2781580360000000,1,7],[2781580360000000,1,8]]⟩
def wire : List Int := (([9,1,-11551324526471,20,0,0,0,965175328021,0,0,1,1,1,964897169985,0,1,0,278158036,2,1,1,964897169985,0,1,0,278158036,3,2,1,964619011949,0,2,2,556316072,1,556316072,5,2,1,964619011949,0,1,1,556316072,7,3,1,964340853913] ++ [0,2,5,834474108,3,834474108,15,4,1,964062695877,0,1,7,1112632144,31,5,1,963784537841,0,1,15,1390790180,47,5,1,963784537841,0,1,15,1390790180,63,6,1,963506379805,0,2,47,1668948216,31,1668948216,95,6,1,963506379805,0,1,31,1668948216]) ++ ([127,7,1,963228221769,0,2,95,1947106252,63,1947106252,159,6,1,963506379805,0,1,31,3400490166291,191,7,1,963228221769,0,2,159,1947106252,63,3400768324327,223,7,1,963228221769,0,2,159,1947106252,95,1947106252,255,8,1,962950063733,0,3,223,2225264288,191,2225264288] ++ [127,2225264288,319,7,1,556316072,0,1,63,12379157322359,383,8,1,278158036,0,2,319,2225264288,127,13342107386092,447,8,1,278158036,0,2,319,3401046482363,191,7703600509864,511,9,1,0,0,3,447,2503422324,383,2503422324,255,8666550573597]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,319,383,447,511],20,511,-11551324526471,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,965175328021,0,8676564262893,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩] [⟨1,964897169985,0,8676286104857,[(0, 278158036)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,964897169985,0,8676286104857,[(0, 278158036)],[2,3,7,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩] [⟨3,964619011949,0,8675729788785,[(2, 556316072),(1, 556316072)],[3,7,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,964619011949,0,8675729788785,[(1, 556316072)],[5,7,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,964340853913,0,8674895314677,[(5, 834474108),(3, 834474108)],[7,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,964062695877,0,8673782682533,[(7, 1112632144)],[15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,963784537841,0,8672391892353,[(15, 1390790180)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,963784537841,0,8672391892353,[(15, 1390790180)],[47,63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,963506379805,0,8670722944137,[(47, 1668948216),(31, 1668948216)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,963506379805,0,8670722944137,[(31, 1668948216)],[95,127,223,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,963228221769,0,8668775837885,[(95, 1947106252),(63, 1947106252)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,963506379805,0,7708051038440,[(31, 3400490166291)],[159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,963228221769,0,7706103932188,[(159, 1947106252),(63, 3400768324327)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,963228221769,0,8668775837885,[(159, 1947106252),(95, 1947106252)],[223,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,962950063733,0,8666550573597,[(223, 2225264288),(191, 2225264288),(127, 2225264288)],[255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,556316072,0,4728686612,[(63, 12379157322359)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,278158036,0,2503422324,[(319, 2225264288),(127, 13342107386092)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,278158036,0,2503422324,[(319, 3401046482363),(191, 7703600509864)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 2503422324),(383, 2503422324),(255, 8666550573597)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,319,383,447]⟩
def initial : Sparse.Cells := [(19, 54, 14507543016327),(18, 15, 21438294220326),(17, 15, 21202537835253),(16, 6, 5002044687864),(15, 24, -236205605475300),(14, 6, -59064752954553),(13, 9, -73302433950492),(12, 3, -24439985968920),(11, 9, -103891824913167),(10, 3, -34636449623145),(9, 6, -69272899246290),(8, 3, -34641456467793),(7, 3, -34641456467793),(6, 3, -34645628838333),(5, 3, -34648966734765),(4, 1, -11550490052363),(3, 2, -23100980104726),(2, 1, -11551046368435),(1, 1, -11551046368435),(0, 1, -11551324526471)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,57,[]⟩]
def batchB001 : List Choice := [⟨2,47,[]⟩,⟨3,37,[]⟩]
def batchB003 : List Choice := [⟨5,37,[]⟩,⟨7,28,[]⟩,⟨15,20,[]⟩]
def batchB006 : List Choice := [⟨31,8,[]⟩,⟨47,5,[]⟩,⟨63,4,[]⟩,⟨95,4,[]⟩,⟨127,2,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,2,[]⟩,⟨255,1,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R07932

namespace NOTTKernel.R07932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07932

namespace NOTTKernel.R07932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07932

namespace NOTTKernel.R07932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07932

namespace NOTTKernel.R07932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07932

namespace NOTTKernel.R07932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07932

namespace NOTTKernel.R07932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07932

namespace NOTTKernel.R07932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07932

namespace NOTTKernel.R07932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB006))
end NOTTKernel.R07932

namespace NOTTKernel.R07932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07932
