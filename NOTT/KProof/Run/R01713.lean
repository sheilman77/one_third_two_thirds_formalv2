import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,15,175],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006867496144,[],[[236066044060400000,0,5,6],[631796398728100000,0,6,7],[20719000612700000,4,5,6],[20719000612700000,4,6,7],[9077586149890000000,1,8],[7630551270000000,1,0],[7630551270000000,1,1],[7630551270000000,1,2],[7630551270000000,1,3],[7630551270000000,1,4],[7630551270000000,1,5],[7630551270000000,1,6],[7630551270000000,1,7]]⟩
def wire : List Int := (([9,5,-12175055870467,29,0,0,0,913863056002,0,0,1,1,0,913100000875,0,1,0,763055127,2,1,0,913100000875,0,1,0,763055127,3,2,0,912336945748,0,2,2,1526110254,1,1526110254,5,2,1,912336945748,0,1,1,1526110254,7,3,1,926657323068] ++ ([0,2,5,-42961131960,3,-42961131960,9,2,1,912336945748,0,1,1,1526110254,11,3,1,911573890621,0,2,9,2289165381,3,2289165381,13,3,1,911573890621,0,2,9,2289165381,5,2289165381,15,4,1,940977700388,0,3,13,-117615239068,11,-117615239068,7,-57281509280,23,4] ++ [1,956061132834,0,1,7,-117615239064,31,5,1,970381510154,0,2,23,-71601886600,15,-147019048830,39,4,1,703620829368,0,1,7,892145974800,47,5,1,717941206688,0,2,39,-71601886600,15,1115182468500,55,5,1,733024639134,0,2,39,-147019048830,23,1115182468500,63,6,1,747345016454])) ++ ([0,3,55,-85922263920,47,-176422858596,31,1338218962200,87,5,1,925131212815,0,1,23,2515310040699,95,6,1,939451590135,0,2,87,-85922263920,31,2546239960718,119,6,1,702094719115,0,2,87,1338218962200,55,185579520114,127,7,1,716415096435,0,3,119,-100242641240,95,1561255455900,63,216509440133] ++ ([143,5,1,1132321218942,0,1,15,5361246394511,159,6,1,1161725028708,0,2,143,-176422858596,31,5169902875957,175,6,1,909284725242,0,2,143,1338218962200,47,5169902875957,191,7,1,938688535008,0,3,175,-205826668362,159,1561255455900,63,4978559357403,223,7,1,1130795108689,0,2,159,2577169880737] ++ [95,-1339404629878,255,8,1,907758614989,0,3,223,1784291949600,191,247439360152,127,-1530748148432,431,7,1,1526110253,0,1,175,6354310304923,447,8,1,30929920019,0,2,431,-235230478128,191,7262068919912,511,9,1,0,0,2,447,278369280171,255,8169827534901])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447,511],29,511,-12175055870467,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,913863056002,0,7428871224734,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend [⟨1,913100000875,0,7428108169607,[(0, 763055127)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447,511]⟩] [⟨2,913100000875,0,7428108169607,[(0, 763055127)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend [⟨3,912336945748,0,7426582059353,[(2, 1526110254),(1, 1526110254)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,912336945748,0,7426582059353,[(1, 1526110254)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,926657323068,0,7469543191313,[(5, -42961131960),(3, -42961131960)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,912336945748,0,7679022362819,[(1, 1526110254)],[9,11,13,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,911573890621,0,7676733197438,[(9, 2289165381),(3, 2289165381)],[11,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,911573890621,0,7676733197438,[(9, 2289165381),(5, 2289165381)],[13,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,940977700388,0,7794348436506,[(13, -117615239068),(11, -117615239068),(7, -57281509280)],[15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,956061132834,0,7839598733843,[(7, -117615239064)],[23,31,55,63,87,95,119,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,970381510154,0,8193807788802,[(23, -71601886600),(15, -147019048830)],[31,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,703620829368,0,6577397216513,[(7, 892145974800)],[39,47,55,63,119,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,717941206688,0,6679165968006,[(39, -71601886600),(15, 1115182468500)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,733024639134,0,6724416265343,[(39, -147019048830),(23, 1115182468500)],[55,63,119,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,747345016454,0,6855588826602,[(55, -85922263920),(47, -176422858596),(31, 1338218962200)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,925131212815,0,7877055707429,[(23, 2515310040699)],[87,95,119,127,223,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,939451590135,0,8200334842369,[(87, -85922263920),(31, 2546239960718)],[95,127,223,255,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,702094719115,0,6538836745229,[(87, 1338218962200),(55, 185579520114)],[119,127,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,716415096435,0,6639079386469,[(119, -100242641240),(95, 1561255455900),(63, 216509440133)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1132321218942,0,7735668069166,[(15, 5361246394511)],[143,159,175,191,223,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,1161725028708,0,9101693655983,[(143, -176422858596),(31, 5169902875957)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,909284725242,0,6397449106966,[(143, 1338218962200),(47, 5169902875957)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,938688535008,0,7540438200083,[(175, -205826668362),(159, 1561255455900),(63, 4978559357403)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,1130795108689,0,9954119484501,[(159, 2577169880737),(95, -1339404629878)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,907758614989,0,8169827534901,[(223, 1784291949600),(191, 247439360152),(127, -1530748148432)],[255,511]⟩] (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨26,1526110253,0,43138802043,[(175, 6354310304923)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,30929920019,0,278369280171,[(431, -235230478128),(191, 7262068919912)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 278369280171),(255, 8169827534901)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447]⟩
def initial : Sparse.Cells := [(28, 235, 168706250844608),(27, 85, 85536457779248),(26, 19, 9413474918528),(25, 150, -1165965725984325),(24, 33, -244701593847606),(23, 66, -398704186769040),(22, 19, -111318420875009),(21, 19, -136562451221609),(20, 8, -55369520776755),(19, 51, -519704421904479),(18, 9, -92392249655007),(17, 14, -138353705541708),(16, 3, -29454099106233),(15, 28, -315976123642928),(14, 6, -68066284556058),(13, 11, -123523583431381),(12, 3, -33970745586738),(11, 11, -136650479211613),(10, 3, -37000029228330),(9, 8, -98259491932843),(8, 2, -24340955079410),(7, 3, -36511432619115),(6, 1, -12172766705086),(5, 3, -36647183511138),(4, 1, -12172766705086),(3, 2, -24345533410172),(2, 1, -12174292815340),(1, 1, -12174292815340),(0, 1, -12175055870467)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,96,[]⟩]
def batchB001 : List Choice := [⟨7,57,[]⟩]
def batchB002 : List Choice := [⟨9,47,[]⟩,⟨11,29,[]⟩]
def batchB004 : List Choice := [⟨13,29,[]⟩,⟨15,21,[]⟩,⟨23,26,[]⟩,⟨31,10,[]⟩]
def batchB008 : List Choice := [⟨39,21,[]⟩,⟨47,8,[]⟩,⟨55,10,[]⟩,⟨63,4,[]⟩,⟨87,4,[]⟩,⟨95,2,[]⟩,⟨119,2,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB008)))⟩
end NOTTKernel.R01713

namespace NOTTKernel.R01713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01713

namespace NOTTKernel.R01713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01713

namespace NOTTKernel.R01713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01713

namespace NOTTKernel.R01713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01713

namespace NOTTKernel.R01713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01713

namespace NOTTKernel.R01713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01713

namespace NOTTKernel.R01713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01713

namespace NOTTKernel.R01713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01713

namespace NOTTKernel.R01713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB008)))
end NOTTKernel.R01713

namespace NOTTKernel.R01713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,15,175],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01713
