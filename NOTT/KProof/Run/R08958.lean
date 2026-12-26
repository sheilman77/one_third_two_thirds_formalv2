import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,127,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013938069420,[],[[47049033231080000,7,7,8],[52950966768920000000,32,8,100,997,9970,5],[15486743800000000,1,0],[15486743800000000,1,1],[15486743800000000,1,2],[15486743800000000,1,3],[15486743800000000,1,4],[15486743800000000,1,5],[15486743800000000,1,6],[15486743800000000,1,7],[15486743800000000,1,8]]⟩
def wire : List Int := (([9,7,-50333290095842,26,0,0,0,5309034746311,0,0,1,1,0,5307486071931,0,1,0,1548674380,2,1,0,5307486071931,0,1,0,1548674380,3,2,1,5305937397551,0,2,2,3097348760,1,3097348760,5,2,1,5305937397551,0,1,1,3097348760,7,3,1,6473792444130] ++ ([0,2,5,-3503565139737,3,-3503565139737,11,3,1,5304388723171,0,1,3,4646023140,15,4,1,6472243769750,0,2,11,-4671420186316,7,6194697520,21,3,1,5304388723171,0,1,5,4646023140,23,4,1,6472243769750,0,2,21,-4671420186316,7,6194697520,31,5,1,6470695095370,0,2] ++ [23,7743371900,15,7743371900,43,4,1,5302840048791,0,1,11,6194697520,47,5,1,6470695095370,0,2,43,-5839275232895,15,7743371900,63,6,1,6469146420990,0,2,47,9292046280,31,9292046280,95,6,1,6469146420990,0,1,31,9292046280,127,7,1,6467597746610,0,2,95,10840720660])) ++ ([63,10840720660,255,8,1,591742028164,0,1,127,47006845747568,263,4,1,5882050415966,0,1,7,2366968112656,271,5,1,5880501741586,0,2,263,7743371900,15,2958710140820,279,5,1,5880501741586,0,2,263,7743371900,23,2958710140820,287,6,1,5878953067206,0,3,279,9292046280,271,9292046280] ++ ([31,3550452168984,303,6,1,5878953067206,0,2,271,9292046280,47,3550452168984,319,7,1,5877404392826,0,3,303,10840720660,287,10840720660,63,4142194197148,351,7,1,5877404392826,0,2,287,10840720660,95,4142194197148,383,8,1,5875855718446,0,3,351,12389395040,319,12389395040,127,4733936225312,511,9] ++ [1,0,0,2,383,52882701466014,255,5325678253476])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,255,263,271,279,287,303,319,351,383,511],26,511,-50333290095842,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5309034746311,0,46528868278889,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩] (HAppend.hAppend [⟨1,5307486071931,0,46527319604509,[(0, 1548674380)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩] [⟨2,5307486071931,0,46527319604509,[(0, 1548674380)],[2,3,7,11,15,23,31,43,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩])) (HAppend.hAppend [⟨3,5305937397551,0,46524222255749,[(2, 3097348760),(1, 3097348760)],[3,7,11,15,23,31,43,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5305937397551,0,47693625976708,[(1, 3097348760)],[5,7,15,21,23,31,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6473792444130,0,52366594837404,[(5, -3503565139737),(3, -3503565139737)],[7,15,23,31,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,5304388723171,0,46519576232609,[(3, 4646023140)],[11,15,31,43,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6472243769750,0,52360400139884,[(11, -4671420186316),(7, 6194697520)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,5304388723171,0,47688979953568,[(5, 4646023140)],[21,23,31,63,95,127,255,279,287,319,351,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6472243769750,0,52360400139884,[(21, -4671420186316),(7, 6194697520)],[23,31,63,95,127,255,279,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6470695095370,0,52352656767984,[(23, 7743371900),(15, 7743371900)],[31,63,95,127,255,287,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,5302840048791,0,46513381535089,[(11, 6194697520)],[43,47,63,127,255,303,319,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,6470695095370,0,52352656767984,[(43, -5839275232895),(15, 7743371900)],[47,63,127,255,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6469146420990,0,52343364721704,[(47, 9292046280),(31, 9292046280)],[63,127,255,319,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,6469146420990,0,52343364721704,[(31, 9292046280)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,6467597746610,0,52332524001044,[(95, 10840720660),(63, 10840720660)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,591742028164,0,5325678253476,[(127, 47006845747568)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,5882050415966,0,52922966999894,[(7, 2366968112656)],[263,271,279,287,303,319,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,5880501741586,0,52915223627994,[(263, 7743371900),(15, 2958710140820)],[271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5880501741586,0,52915223627994,[(263, 7743371900),(23, 2958710140820)],[279,287,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,5878953067206,0,52905931581714,[(279, 9292046280),(271, 9292046280),(31, 3550452168984)],[287,319,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,5878953067206,0,52905931581714,[(271, 9292046280),(47, 3550452168984)],[303,319,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,5877404392826,0,52895090861054,[(303, 10840720660),(287, 10840720660),(63, 4142194197148)],[319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,5877404392826,0,52895090861054,[(287, 10840720660),(95, 4142194197148)],[351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,5875855718446,0,52882701466014,[(351, 12389395040),(319, 12389395040),(127, 4733936225312)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨25,0,0,0,[(383, 52882701466014),(255, 5325678253476)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,95,127,255,263,271,279,287,303,319,351,383]⟩
def initial : Sparse.Cells := [(25, 138, 208964010701396),(24, 113, -5716108050930803),(23, 33, -1676087236095414),(22, 55, -2800473183178226),(21, 15, -769864641269821),(20, 24, -1225838138132058),(19, 7, -359011114401004),(18, 8, -411047822496062),(17, 3, -154395723299349),(16, 25, -183815160364283),(15, 25, -1358986304053483),(14, 9, -487789023033528),(13, 16, -871468299036455),(12, 7, -383744320326887),(11, 2, -100635606704084),(10, 9, -487872651450048),(9, 4, -216473461780635),(8, 1, -50323998049562),(7, 5, -271468880016513),(6, 2, -100647996099124),(5, 3, -161496627637317),(4, 1, -50328644072702),(3, 2, -100657288145404),(2, 1, -50331741421462),(1, 1, -50331741421462),(0, 1, -50333290095842)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,3,[1,2]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08958

namespace NOTTKernel.R08958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08958

namespace NOTTKernel.R08958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08958

namespace NOTTKernel.R08958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08958

namespace NOTTKernel.R08958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08958

namespace NOTTKernel.R08958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08958

namespace NOTTKernel.R08958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,127,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08958
