import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01740
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,23,255],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020304837927,[],[[154247668937200000,4,3,4],[84312703658100000,4,5,6],[38071981370240000,7,6,7],[22744877823870000000,1,8],[1534966447739000000000,5,7,8],[22560931030000000,1,0],[22560931030000000,1,1],[22560931030000000,1,2],[22560931030000000,1,3],[22560931030000000,1,4],[22560931030000000,1,5],[22560931030000000,1,6],[22560931030000000,1,7]]⟩
def wire : List Int := (([9,5,-21473329731846,29,0,0,0,2292536527206,0,0,1,1,0,2402572737090,0,1,0,-110036209884,2,1,0,2290280434103,0,1,0,2256093103,3,2,0,2400316643987,0,2,2,-220072419768,1,4512186206,5,2,1,2400316643987,0,1,1,4512186206,7,3,1,2571732502135] ++ ([0,2,5,-514247574444,3,-514247574444,9,2,1,745547651629,0,1,1,3314050170922,11,3,1,743291558526,0,2,9,6768279309,3,4971075256383,13,3,1,743291558526,0,2,9,6768279309,5,4971075256383,15,4,1,914707416674,0,3,13,-685663432592,11,-685663432592,7,6628100341844,23,4] ++ [1,6542285988379,0,1,7,-15882213944976,31,5,1,4885260902918,0,2,23,8285125427305,15,-19852767431220,39,4,1,1664969724188,0,1,7,3627051111788,47,5,1,7944638727,0,2,39,8285125427305,15,4533813889735,55,5,1,5635523210432,0,2,39,-19852767431220,23,4533813889735,63,6,1,3978498124971])) ++ ([0,3,55,9942150512766,47,-23823320917464,31,5440576667682,87,5,1,2568300049613,0,1,23,19869929693830,95,6,1,911274964152,0,2,87,9942150512766,31,23843915632596,119,6,1,1661537271666,0,2,87,5440576667682,55,23843915632596,127,7,1,4512186205,0,3,119,11599175598227,95,6347339445629,63,27817901571362] ++ ([151,5,1,7277295136822,0,1,23,-3675045742215,159,6,1,5620270051361,0,2,151,9942150512766,31,-4410054890658,183,6,1,6370532358875,0,2,151,5440576667682,55,-4410054890658,191,7,1,4713507273414,0,3,183,11599175598227,159,6347339445629,63,-5145064039101,215,6,1,3303309198056,0,2,151,23843915632596] ++ [87,-4410054890658,223,7,1,1646284112595,0,3,215,11599175598227,159,27817901571362,95,-5145064039101,247,7,1,2396546420109,0,3,215,6347339445629,183,27817901571362,119,-5145064039101,255,8,1,739521334648,0,4,247,13256200683688,223,7254102223576,191,31791887510128,127,-5880073187544,511,9,1,0,0,1,255,6655692011832])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,511],29,511,-21473329731846,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2292536527206,0,11829132175676,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,511]⟩] (HAppend.hAppend [⟨1,2402572737090,0,11939168385560,[(0, -110036209884)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,511]⟩] [⟨2,2290280434103,0,13369352771944,[(0, 2256093103)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,511]⟩])) (HAppend.hAppend [⟨3,2400316643987,0,13589425191712,[(2, -220072419768),(1, 4512186206)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2400316643987,0,13589425191712,[(1, 4512186206)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2571732502135,0,15932113709765,[(5, -514247574444),(3, -514247574444)],[7,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,745547651629,0,8625118214638,[(1, 3314050170922)],[9,11,13,15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,743291558526,0,8618349935329,[(9, 6768279309),(3, 4971075256383)],[11,15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,743291558526,0,8618349935329,[(9, 6768279309),(5, 4971075256383)],[13,15,31,47,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,914707416674,0,9304013367921,[(13, -685663432592),(11, -685663432592),(7, 6628100341844)],[15,31,47,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6542285988379,0,36935038476513,[(7, -15882213944976)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4885260902918,0,30966873902513,[(23, 8285125427305),(15, -19852767431220)],[31,63,95,127,159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,1664969724188,0,13055324905491,[(7, 3627051111788)],[39,47,55,63,119,127,183,191,247,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,7944638727,0,4770199478186,[(39, 8285125427305),(15, 4533813889735)],[47,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,5635523210432,0,36218710055111,[(39, -19852767431220),(23, 4533813889735)],[55,63,119,127,183,191,247,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3978498124971,0,28593520395650,[(55, 9942150512766),(47, -23823320917464),(31, 5440576667682)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,2568300049613,0,17065108782683,[(23, 19869929693830)],[87,95,119,127,215,223,247,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,911274964152,0,7122958269917,[(87, 9942150512766),(31, 23843915632596)],[95,127,223,255,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1661537271666,0,12374794422515,[(87, 5440576667682),(55, 23843915632596)],[119,127,247,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,4512186205,0,775618824288,[(119, 11599175598227),(95, 6347339445629),(63, 27817901571362)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,7277295136822,0,49352885466231,[(23, -3675045742215)],[151,159,183,191,215,223,247,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5620270051361,0,41727695806770,[(151, 9942150512766),(31, -4410054890658)],[159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨22,6370532358875,0,47729794266882,[(151, 5440576667682),(55, -4410054890658)],[183,191,247,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,4713507273414,0,38447579521960,[(183, 11599175598227),(159, 6347339445629),(63, -5145064039101)],[191,255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨24,3303309198056,0,25508969833635,[(151, 23843915632596),(87, -4410054890658)],[215,223,247,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1646284112595,0,13909794235408,[(215, 11599175598227),(159, 27817901571362),(95, -5145064039101)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,2396546420109,0,19911892695520,[(215, 6347339445629),(183, 27817901571362),(119, -5145064039101)],[247,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,739521334648,0,6655692011832,[(247, 13256200683688),(223, 7254102223576),(191, 31791887510128),(127, -5880073187544)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨28,0,0,0,[(255, 6655692011832)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩
def initial : Sparse.Cells := [(28, 160, 340584605247201),(27, 160, -724326116645919),(26, 24, -340306951073531),(25, 34, -409044589315624),(24, 6, -121190242174979),(23, 51, -1702907893661598),(22, 9, -350707516405167),(21, 14, -528148864122795),(20, 3, -125063375354464),(19, 51, -158357505057046),(18, 9, -110548766957508),(17, 14, -146720262058866),(16, 3, -54428449046329),(15, 28, -873245052661657),(14, 6, -215505541709801),(13, 11, -130780890771459),(12, 3, -55510442957527),(11, 11, -384401336509391),(10, 3, -114038238127819),(9, 8, -136396335213727),(8, 2, -34870325990640),(7, 3, -51590396792768),(6, 1, -18269315770808),(5, 3, -66391596292891),(4, 1, -21578853755524),(3, 2, -43269999814035),(2, 1, -21471073638743),(1, 1, -21583365941730),(0, 1, -21473329731846)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,37,[]⟩,⟨7,16,[]⟩]
def batchB002 : List Choice := [⟨9,66,[]⟩,⟨11,23,[]⟩]
def batchB004 : List Choice := [⟨13,19,[]⟩,⟨15,10,[]⟩,⟨23,0,[]⟩,⟨31,6,[]⟩,⟨39,8,[]⟩,⟨47,3,[]⟩,⟨55,0,[]⟩,⟨63,2,[]⟩,⟨87,6,[]⟩,⟨95,4,[]⟩,⟨119,2,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R01740

namespace NOTTKernel.R01740
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01740

namespace NOTTKernel.R01740
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01740

namespace NOTTKernel.R01740
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01740

namespace NOTTKernel.R01740
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01740

namespace NOTTKernel.R01740
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01740

namespace NOTTKernel.R01740
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01740

namespace NOTTKernel.R01740
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB004))
end NOTTKernel.R01740

namespace NOTTKernel.R01740
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,23,255],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01740
