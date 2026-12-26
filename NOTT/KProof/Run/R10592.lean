import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,63,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010693780595,[],[[612040981505800000,0,4,5],[13177553565170000,7,4,5],[9567429989040000,7,7,8],[114934589201200000,32,6,2500,19701,9245,3],[6588776782585000000,32,8,200,1849,9245,3],[11881978440000000,1,0],[11881978440000000,1,1],[11881978440000000,1,2],[11881978440000000,1,3],[11881978440000000,1,4],[11881978440000000,1,5],[11881978440000000,1,6],[11881978440000000,1,7],[11881978440000000,1,8]]⟩
def wire : List Int := (([9,7,-15799618695631,20,0,0,0,1615785610114,0,0,1,1,0,1614597412270,0,1,0,1188197844,2,1,0,1614597412270,0,1,0,1188197844,3,2,1,1613409214426,0,2,2,2376395688,1,2376395688,5,2,1,1613409214426,0,1,1,2376395688,7,3,1,1612221016582] ++ [0,2,5,3564593532,3,3564593532,15,4,1,1938560912601,0,1,7,-1305359584076,31,5,1,292089264378,0,1,15,8232358241115,47,5,1,3255128071274,0,1,15,-462425978307,63,6,1,1846454895429,0,2,47,8452039055070,31,-9326193786306,79,5,1,1650036241754,0,1,15,1442623354235]) ++ ([95,6,1,3564593531,0,2,79,9878829889338,31,1731148025082,111,6,1,2966603400427,0,2,79,-1778993136980,47,1731148025082,127,7,1,1557930224582,0,3,111,9860712230915,95,-10880559417357,63,2019672695929,191,7,1,650725226304,0,1,63,8370107683875,255,8,1,362200555457,0,2,191,2308197366776] ++ [127,9565837353000,319,7,1,1484254339972,0,1,63,2535403888199,383,8,1,1195729669125,0,2,319,2308197366776,127,2897604443656,447,8,1,288524670847,0,2,319,9565837353000,191,2897604443656,511,9,1,0,0,3,447,2596722037623,383,10761567022125,255,3259804999113]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,319,383,447,511],20,511,-15799618695631,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1615785610114,0,10610358803941,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,319,383,447,511]⟩] [⟨1,1614597412270,0,10609170606097,[(0, 1188197844)],[1,3,5,7,15,31,47,63,79,95,111,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,1614597412270,0,10609170606097,[(0, 1188197844)],[2,3,7,15,31,47,63,79,95,111,127,191,255,319,383,447,511]⟩] [⟨3,1613409214426,0,10606794210409,[(2, 2376395688),(1, 2376395688)],[3,7,15,31,47,63,79,95,111,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1613409214426,0,10606794210409,[(1, 2376395688)],[5,7,15,31,47,63,79,95,111,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1612221016582,0,10603229616877,[(5, 3564593532),(3, 3564593532)],[7,15,31,47,63,79,95,111,127,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1938560912601,0,11908589200953,[(7, -1305359584076)],[15,31,47,63,79,95,111,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,292089264378,0,3676230959838,[(15, 8232358241115)],[31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,3255128071274,0,22316473220224,[(15, -462425978307)],[47,63,111,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,1846454895429,0,13864434165154,[(47, 8452039055070),(31, -9326193786306)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1650036241754,0,11823912824094,[(15, 1442623354235)],[79,95,111,127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,3564593531,0,1945082934756,[(79, 9878829889338),(31, 1731148025082)],[95,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,2966603400427,0,22686354583028,[(79, -1778993136980),(47, 1731148025082)],[111,127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1557930224582,0,12825642352113,[(111, 9860712230915),(95, -10880559417357),(63, 2019672695929)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,650725226304,0,5494326481279,[(63, 8370107683875)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,362200555457,0,3259804999113,[(191, 2308197366776),(127, 9565837353000)],[255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,1484254339972,0,12162559390623,[(63, 2535403888199)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1195729669125,0,10761567022125,[(319, 2308197366776),(127, 2897604443656)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,288524670847,0,2596722037623,[(319, 9565837353000),(191, 2897604443656)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 2596722037623),(383, 10761567022125),(255, 3259804999113)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(19, 60, 68915530113492),(18, 12, -23585803709904),(17, 24, -215104337140020),(16, 6, -66687338631948),(15, 24, -60067921997772),(14, 6, -31679115857892),(13, 18, -214423062694536),(12, 6, -99790037763768),(11, 6, -38732216026548),(10, 3, -46965677215224),(9, 6, -81899761961142),(8, 3, -52680825212850),(7, 3, -26596472554584),(6, 3, -51293547277929),(5, 3, -47377468525701),(4, 1, -15796054102099),(3, 2, -31592108204198),(2, 1, -15798430497787),(1, 1, -15798430497787),(0, 1, -15799618695631)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,31,[]⟩,⟨5,31,[]⟩,⟨7,22,[]⟩]
def batchB003 : List Choice := [⟨15,14,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R10592

namespace NOTTKernel.R10592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10592

namespace NOTTKernel.R10592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10592

namespace NOTTKernel.R10592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10592

namespace NOTTKernel.R10592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10592

namespace NOTTKernel.R10592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10592

namespace NOTTKernel.R10592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R10592

namespace NOTTKernel.R10592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,63,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10592
