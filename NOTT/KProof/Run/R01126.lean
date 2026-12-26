import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,11,175],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10086701281426,[],[[500000000000000000,4,6,7],[183750000000000000000,5,3,7],[240812500000000000000,26,8,20,177],[96334757140000000,1,0],[96334757140000000,1,1],[96334757140000000,1,2],[96334757140000000,1,3],[96334757140000000,1,4],[96334757140000000,1,5],[96334757140000000,1,6],[96334757140000000,1,7],[96334757140000000,1,8]]⟩
def wire : List Int := (([9,4,-41230732659957,30,0,0,0,4902951281426,0,0,1,1,1,5077067805712,0,1,0,-174116524286,2,1,1,4893317805712,0,1,0,9633475714,3,2,1,5067434329998,0,2,2,-348233048572,1,19266951428,5,2,1,5067434329998,0,1,1,19266951428,7,3,1,5057800854284] ++ ([0,2,5,28900427142,3,28900427142,9,2,1,4699934329998,0,1,1,754266951428,11,3,1,5054300854284,0,2,9,-1063099572858,3,39400427142,13,3,1,4690300854284,0,2,9,28900427142,5,1131400427142,15,4,1,5044667378570,0,3,13,-1417466097144,11,38533902856,7,52533902856,23,4] ++ [1,5412167378570,0,1,7,-1417466097144,31,5,1,5399033902856,0,2,23,65667378570,15,-1771832621430,39,4,1,5048167378570,0,1,7,38533902856,47,5,1,5035033902856,0,2,39,65667378570,15,48167378570,55,5,1,5402533902856,0,2,39,-1771832621430,23,48167378570,63,6,1,5389400427142])) ++ (([0,3,55,78800854284,47,-2126199145716,31,57800854284,87,5,1,38533902856,0,1,23,26868167378570,95,6,1,25400427142,0,2,87,78800854284,31,32241800854284,119,6,1,28900427142,0,2,87,57800854284,55,32241800854284,127,7,1,15766951428,0,3,119,91934329998,95,67434329998,63,37615434329998] ++ [139,4,1,9864417378570,0,1,11,-19240466097144,143,5,1,9854783902856,0,2,139,48167378570,15,-24050582621430,159,6,1,10209150427142,0,2,143,-2126199145716,31,-28860699145716,175,6,1,9845150427142,0,2,143,57800854284,47,-28860699145716,191,7,1,10199516951428,0,3,175,-2480565670002,159,67434329998]) ++ ([63,-33670815670002,223,7,1,4835516951428,0,2,159,37615434329998,95,-33670815670002,255,8,1,4825883475714,0,3,223,77067805712,191,42989067805712,127,-38480932194288,431,7,1,5019266951428,0,1,175,33781184329998,447,8,1,5373633475714,0,2,431,-2834932194288,191,38607067805712,511,9,1,0,0,2] ++ [447,48362701281426,255,43432951281426])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,431,447,511],30,511,-41230732659957,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4902951281426,0,30239256407130,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend [⟨1,5077067805712,0,30597122931416,[(0, -174116524286)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,431,447,511]⟩] [⟨2,4893317805712,0,30229622931416,[(0, 9633475714)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5067434329998,0,30577855979988,[(2, -348233048572),(1, 19266951428)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5067434329998,0,30577855979988,[(1, 19266951428)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5057800854284,0,30548955552846,[(5, 28900427142),(3, 28900427142)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4699934329998,0,34100855979988,[(1, 754266951428)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5054300854284,0,35527955552846,[(9, -1063099572858),(3, 39400427142)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4690300854284,0,34071955552846,[(9, 28900427142),(5, 1131400427142)],[13,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5044667378570,0,35489421649990,[(13, -1417466097144),(11, 38533902856),(7, 52533902856)],[15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5412167378570,0,31966421649990,[(7, -1417466097144)],[23,31,55,63,87,95,119,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5399033902856,0,37261254271420,[(23, 65667378570),(15, -1771832621430)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,5048167378570,0,35513921649990,[(7, 38533902856)],[39,47,55,63,119,127,175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5035033902856,0,40441254271420,[(39, 65667378570),(15, 48167378570)],[47,63,127,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5402533902856,0,37285754271420,[(39, -1771832621430),(23, 48167378570)],[55,63,119,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5389400427142,0,42567453417136,[(55, 78800854284),(47, -2126199145716),(31, 57800854284)],[63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨16,38533902856,0,5098254271420,[(23, 26868167378570)],[87,95,119,127,223,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,25400427142,0,5019453417136,[(87, 78800854284),(31, 32241800854284)],[95,127,223,255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,28900427142,0,5043953417136,[(87, 57800854284),(55, 32241800854284)],[119,127,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,15766951428,0,4952019087138,[(119, 91934329998),(95, 67434329998),(63, 37615434329998)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨20,9864417378570,0,79047421649990,[(11, -19240466097144)],[139,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,9854783902856,0,78999254271420,[(139, 48167378570),(15, -24050582621430)],[143,159,175,191,223,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,10209150427142,0,81125453417136,[(143, -2126199145716),(31, -28860699145716)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,9845150427142,0,79308953417136,[(143, 57800854284),(47, -28860699145716)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,10199516951428,0,86422019087138,[(175, -2480565670002),(159, 67434329998),(63, -33670815670002)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,4835516951428,0,43510019087138,[(159, 37615434329998),(95, -33670815670002)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4825883475714,0,43432951281426,[(223, 77067805712),(191, 42989067805712),(127, -38480932194288)],[255,511]⟩] (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨27,5019266951428,0,45527769087138,[(175, 33781184329998)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,5373633475714,0,48362701281426,[(431, -2834932194288),(191, 38607067805712)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 48362701281426),(255, 43432951281426)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,431,447]⟩
def initial : Sparse.Cells := [(29, 253, 2381618008034769),(28, 94, -3227558688219782),(27, 22, -736335397479230),(26, 159, -5842756477946227),(25, 36, -1334095832238740),(24, 72, -5208563664477480),(23, 22, -1479521452739186),(22, 22, -1522473452739186),(21, 11, -706852535766717),(20, 3, -182311193708451),(19, 51, -435556762338215),(18, 9, -112092867029667),(17, 14, -167770515379482),(16, 3, -47901691572741),(15, 28, -1210697030758964),(14, 6, -257815383145482),(13, 11, -455837035766717),(12, 3, -124138193708451),(11, 11, -474765035766717),(10, 3, -128506193708451),(9, 8, -332281183222536),(8, 2, -80875863611346),(7, 3, -124589795417019),(6, 1, -40650582232815),(5, 3, -124253795417019),(4, 1, -41385582232815),(3, 2, -82954914465630),(2, 1, -41221099184243),(1, 1, -41404849184243),(0, 1, -41230732659957)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,90,[]⟩]
def batchB001 : List Choice := [⟨2,78,[]⟩]
def batchB002 : List Choice := [⟨3,52,[]⟩]
def batchB003 : List Choice := [⟨5,49,[]⟩,⟨7,36,[]⟩,⟨9,8,[]⟩]
def batchB006 : List Choice := [⟨11,6,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,24,[]⟩,⟨31,6,[]⟩,⟨39,8,[]⟩,⟨47,3,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩,⟨87,20,[]⟩]
def batchB016 : List Choice := [⟨95,4,[]⟩,⟨119,4,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB016)))⟩
end NOTTKernel.R01126

namespace NOTTKernel.R01126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01126

namespace NOTTKernel.R01126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01126

namespace NOTTKernel.R01126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01126

namespace NOTTKernel.R01126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01126

namespace NOTTKernel.R01126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01126

namespace NOTTKernel.R01126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01126

namespace NOTTKernel.R01126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01126

namespace NOTTKernel.R01126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01126

namespace NOTTKernel.R01126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01126

namespace NOTTKernel.R01126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB006 passB016)))
end NOTTKernel.R01126

namespace NOTTKernel.R01126
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,11,175],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01126
