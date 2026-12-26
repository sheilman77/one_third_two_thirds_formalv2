import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08904
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,31,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018298960956,[],[[21885212253680000,7,6,7],[2188521225368000000000,5,7,8],[2811478774632000,28,5,7,5],[28114787746320000000,32,8,100,997,9970,5],[20332178840000000,1,0],[20332178840000000,1,1],[20332178840000000,1,2],[20332178840000000,1,3],[20332178840000000,1,4],[20332178840000000,1,5],[20332178840000000,1,6],[20332178840000000,1,7],[20332178840000000,1,8]]⟩
def wire : List Int := (([9,7,-23581175002686,22,0,0,0,2829777735587,0,0,1,1,0,2827744517703,0,1,0,2033217884,2,1,0,2827744517703,0,1,0,2033217884,3,2,1,2825711299819,0,2,2,4066435768,1,4066435768,5,2,1,2825711299819,0,1,1,4066435768,7,3,1,2823678081935] ++ [0,2,5,6099653652,3,6099653652,11,3,1,2823678081935,0,1,3,6099653652,15,4,1,2821644864051,0,2,11,8132871536,7,8132871536,21,3,1,2823678081935,0,1,5,6099653652,23,4,1,2821644864051,0,2,21,8132871536,7,8132871536,31,5,1,5552089822101,0,2]) ++ ([23,-13652224790250,15,-13652224790250,43,4,1,10166089419,0,1,11,11254047970064,47,5,1,8132871535,0,2,43,10166089420,15,14067559962580,63,6,1,2738577829585,0,2,47,-16382669748300,31,16881071955096,95,6,1,2817578428284,0,1,31,16407068362902,127,7,1,4066435768,0,2,95,19694583947612] ++ ([63,19141579756719,159,6,1,6173014153481,0,1,31,-3725545988280,191,7,1,3359502160965,0,2,159,19694583947612,63,-4346470319660,223,7,1,3438502759664,0,2,159,19141579756719,95,-4346470319660,255,8,1,624990767148,0,3,223,22508095940128,191,21876091150536,127,-4967394651040,447,8,1,2734511393817,0,1] ++ [191,4999926137184,511,9,1,0,0,2,447,24610602544353,255,5624916904332])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,159,191,223,255,447,511],22,511,-23581175002686,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2829777735587,0,14692845628499,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,159,191,223,255,447,511]⟩] [⟨1,2827744517703,0,14690812410615,[(0, 2033217884)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,2827744517703,0,14690812410615,[(0, 2033217884)],[2,3,7,11,15,23,31,43,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend [⟨3,2825711299819,0,14686745974847,[(2, 4066435768),(1, 4066435768)],[3,7,11,15,23,31,43,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2825711299819,0,17498224749479,[(1, 4066435768)],[5,7,15,21,23,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2823678081935,0,17492125095827,[(5, 6099653652),(3, 6099653652)],[7,15,23,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2823678081935,0,14680646321195,[(3, 6099653652)],[11,15,31,43,47,63,95,127,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2821644864051,0,17483992224291,[(11, 8132871536),(7, 8132871536)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2823678081935,0,23036082046393,[(5, 6099653652)],[21,23,31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2821644864051,0,23027949174857,[(21, 8132871536),(7, 8132871536)],[23,31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,5552089822101,0,36680173965107,[(23, -13652224790250),(15, -13652224790250)],[31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,10166089419,0,3426598351131,[(11, 11254047970064)],[43,47,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,8132871535,0,3416432261711,[(43, 10166089420),(15, 14067559962580)],[47,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,2738577829585,0,19799102010011,[(47, -16382669748300),(31, 16881071955096)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,2817578428284,0,20352106200904,[(31, 16407068362902)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,4066435768,0,657522253292,[(95, 19694583947612),(63, 19141579756719)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,6173014153481,0,47195592002480,[(31, -3725545988280)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,3359502160965,0,27501008054868,[(159, 19694583947612),(63, -4346470319660)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,3438502759664,0,28133012844460,[(159, 19141579756719),(95, -4346470319660)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,624990767148,0,5624916904332,[(223, 22508095940128),(191, 21876091150536),(127, -4967394651040)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨20,2734511393817,0,24610602544353,[(191, 4999926137184)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 24610602544353),(255, 5624916904332)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,95,127,159,191,223,255,447]⟩
def initial : Sparse.Cells := [(21, 93, 193630369312822),(20, 25, -505484225325062),(19, 68, -298644818465517),(18, 18, -422545530748599),(17, 25, -630482378754662),(16, 9, -368447522421384),(15, 25, -73480048371960),(14, 9, -187253993260746),(13, 16, -369742586747226),(12, 7, -72075937578126),(11, 2, -24629855450636),(10, 9, -334917608526864),(9, 4, -94243371295384),(8, 1, -23568975695382),(7, 5, -117804214119230),(6, 2, -47137951390764),(5, 3, -70706927086146),(4, 1, -23575075349034),(3, 2, -47150150698068),(2, 1, -23579141784802),(1, 1, -23579141784802),(0, 1, -23581175002686)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,32,[]⟩,⟨5,13,[]⟩,⟨7,11,[]⟩,⟨11,23,[]⟩,⟨15,6,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def batchB008 : List Choice := [⟨43,22,[]⟩,⟨47,8,[]⟩,⟨63,2,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R08904

namespace NOTTKernel.R08904
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08904

namespace NOTTKernel.R08904
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08904

namespace NOTTKernel.R08904
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08904

namespace NOTTKernel.R08904
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08904

namespace NOTTKernel.R08904
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08904

namespace NOTTKernel.R08904
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R08904

namespace NOTTKernel.R08904
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,31,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08904
