import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,2,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10091342612584,[],[[50000000000000000,7,5,6],[30202520576640000000,1,7],[1991165768909000000000,5,6,7],[114178265730000000,1,0],[114178265730000000,1,1],[114178265730000000,1,2],[114178265730000000,1,3],[114178265730000000,1,4],[114178265730000000,1,5],[114178265730000000,1,6]]⟩
def wire : List Int := (([8,2,-27032206122846,29,0,0,0,3100176843675,0,0,1,1,0,3088759017102,0,1,0,11417826573,2,1,1,6322674786011,0,1,0,-3222497942336,3,2,1,6311256959438,0,2,2,22835653146,1,-6444995884672,5,2,1,3077341190529,0,1,1,22835653146,7,3,1,6299839132865] ++ ([0,2,5,-9667493827008,3,34253479719,9,2,1,3077341190529,0,1,1,22835653146,11,3,1,6299839132865,0,2,9,-9667493827008,3,34253479719,13,3,1,3065923363956,0,2,9,34253479719,5,34253479719,15,4,1,6288421306292,0,3,13,-12889991769344,11,45671306292,7,45671306292,23,4] ++ [1,6288421306292,0,1,7,45671306292,31,5,1,6277003479719,0,2,23,57089132865,15,57089132865,39,4,1,45671306292,0,1,7,25016671306292,47,5,1,34253479719,0,2,39,57089132865,15,31270839132865,55,5,1,34253479719,0,2,39,57089132865,23,31270839132865,63,6,1,22835653146])) ++ (([0,3,55,68506959438,47,68506959438,31,37525006959438,66,2,1,7328925421620,0,1,2,-2012501271218,67,3,1,7317507595047,0,2,66,34253479719,3,-3018751906827,71,4,1,7306089768474,0,2,67,45671306292,7,-4025002542436,75,4,1,7306089768474,0,2,67,45671306292,11,-4025002542436,79,5] ++ [1,7294671941901,0,3,75,57089132865,71,57089132865,15,-5031253178045,87,5,1,7294671941901,0,2,71,57089132865,23,-5031253178045,95,6,1,7283254115328,0,3,87,68506959438,79,68506959438,31,-6037503813654,103,5,1,1051921941901,0,2,71,31270839132865,39,-5031253178045,111,6,1,1040504115328,0,3]) ++ ([103,68506959438,79,37525006959438,47,-6037503813654,119,6,1,1040504115328,0,3,103,68506959438,87,37525006959438,55,-6037503813654,127,7,1,1029086288755,0,4,119,79924786011,111,79924786011,95,43779174786011,63,-7043754449263,223,7,1,6254167826573,0,1,95,7203604021285,255,8,1,0,0,2,223,50033342612584] ++ [127,8232690310040])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,223,255],29,255,-27032206122846,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3100176843675,0,16697962912083,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend [⟨1,3088759017102,0,16686545085510,[(0, 11417826573)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,223,255]⟩] [⟨2,6322674786011,0,26388292392237,[(0, -3222497942336)],[2,3,7,11,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,223,255]⟩])) (HAppend.hAppend [⟨3,6311256959438,0,26365456739091,[(2, 22835653146),(1, -6444995884672)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3077341190529,0,16663709432364,[(1, 22835653146)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6299839132865,0,26331203259372,[(5, -9667493827008),(3, 34253479719)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3077341190529,0,19672543663455,[(1, 22835653146)],[9,11,13,15,31,47,63,75,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6299839132865,0,32573953259372,[(9, -9667493827008),(3, 34253479719)],[11,15,31,47,63,75,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3065923363956,0,19638290183736,[(9, 34253479719),(5, 34253479719)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6288421306292,0,32528281953080,[(13, -12889991769344),(11, 45671306292),(7, 45671306292)],[15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6288421306292,0,32528281953080,[(7, 45671306292)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,6277003479719,0,38713942820215,[(23, 57089132865),(15, 57089132865)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,45671306292,0,1314531953080,[(7, 25016671306292)],[39,47,55,63,103,111,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,34253479719,0,1257442820215,[(39, 57089132865),(15, 31270839132865)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,34253479719,0,1257442820215,[(39, 57089132865),(23, 31270839132865)],[55,63,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,22835653146,0,1188935860777,[(55, 68506959438),(47, 68506959438),(31, 37525006959438)],[63,127,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨16,7328925421620,0,39731885974365,[(2, -2012501271218)],[66,67,71,75,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend [⟨17,7317507595047,0,39697632494646,[(66, 34253479719),(3, -3018751906827)],[67,71,75,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,7306089768474,0,39651961188354,[(67, 45671306292),(7, -4025002542436)],[71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,7306089768474,0,45894711188354,[(67, 45671306292),(11, -4025002542436)],[75,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,7294671941901,0,45837622055489,[(75, 57089132865),(71, 57089132865),(15, -5031253178045)],[79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,7294671941901,0,45837622055489,[(71, 57089132865),(23, -5031253178045)],[87,95,119,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,7283254115328,0,52011865096051,[(87, 68506959438),(79, 68506959438),(31, -6037503813654)],[95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1051921941901,0,8381122055489,[(71, 31270839132865),(39, -5031253178045)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,1040504115328,0,8312615096051,[(103, 68506959438),(79, 37525006959438),(47, -6037503813654)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1040504115328,0,8312615096051,[(103, 68506959438),(87, 37525006959438),(55, -6037503813654)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1029086288755,0,8232690310040,[(119, 79924786011),(111, 79924786011),(95, 43779174786011),(63, -7043754449263)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨27,6254167826573,0,50033342612584,[(95, 7203604021285)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(223, 50033342612584),(127, 8232690310040)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,223]⟩
def initial : Sparse.Cells := [(28, 172, 1530684261748080),(27, 40, -1232932194446600),(26, 132, -324432369233960),(25, 24, -125325263178800),(24, 40, -185127855298000),(23, 9, -66913996997173),(22, 40, -1521076355298000),(21, 9, -329109496997173),(20, 20, -747988882215940),(19, 6, -214200694075426),(18, 6, -214200694075426),(17, 3, -101968108263316),(16, 1, -32267205336400),(15, 28, -51959948624940),(14, 6, -31418371572414),(13, 11, -54929135958395),(12, 3, -25244578184802),(11, 11, -379552135958395),(10, 3, -100157578184802),(9, 8, -280022538235108),(8, 2, -53927398326816),(7, 3, -100294592103678),(6, 1, -26997952643127),(5, 3, -100294592103678),(4, 1, -26997952643127),(3, 2, -63697652592981),(2, 1, -30254704065182),(1, 1, -27020788296273),(0, 1, -27032206122846)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,15,[]⟩,⟨3,15,[]⟩,⟨5,24,[]⟩,⟨7,22,[]⟩,⟨9,7,[]⟩,⟨11,0,[]⟩,⟨13,5,[]⟩]
def batchB007 : List Choice := [⟨15,4,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨39,22,[]⟩,⟨47,4,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R05593

namespace NOTTKernel.R05593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05593

namespace NOTTKernel.R05593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05593

namespace NOTTKernel.R05593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05593

namespace NOTTKernel.R05593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05593

namespace NOTTKernel.R05593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05593

namespace NOTTKernel.R05593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R05593

namespace NOTTKernel.R05593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,2,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05593
