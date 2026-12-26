import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,21,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006248606320,[],[[375558972715900000,0,1,2],[240687161328200000,0,3,4],[197034837340200000,0,6,7],[90050170540500000,4,1,2],[6618687534700000,4,3,4],[900501705405000000,27,8688],[7810757900000000,1,0],[7810757900000000,1,1],[7810757900000000,1,2],[7810757900000000,1,3],[7810757900000000,1,4],[7810757900000000,1,5],[7810757900000000,1,6],[7810757900000000,1,7]]⟩
def wire : List Int := (([8,6,-10198149072056,26,0,0,0,972306835875,-5403010232430,0,1,1,0,1041900688765,-5403010232430,1,0,-69593852890,2,1,1,5467530527,0,1,0,966839305348,3,2,1,75061383417,0,2,2,-139187705780,1,1933678610696,5,2,1,1880883198753,-5403010232430,1,1,2077624707183,7,3,1,914043893405] ++ ([0,2,5,2900517916044,3,-2516947529964,9,2,1,970114333103,-5403010232430,1,1,143572711324,11,3,1,3275027755,0,2,9,2900517916044,3,215359066986,13,3,1,1809096843091,-5403010232430,2,9,1238642197195,5,215359066986,15,4,1,842257537743,0,3,13,3867357221392,11,-3355930039952,7,287145422648,21,3] ++ [1,1941470593785,-5403010232430,1,5,2225109428186,23,4,1,974631288437,0,2,21,3867357221392,7,2164522033154,29,4,1,1869684238123,-5403010232430,2,21,287145422648,13,-242349580128,31,5,1,902844932775,0,3,29,4834196526740,23,358931778310,15,-302936975160,39,4,1,913262817615,0,1,7,3124303160,47,5])) ++ ([1,841476461953,0,2,39,358931778310,15,3905378950,55,5,1,973850212647,0,2,39,2103934638122,23,3905378950,63,6,1,902063856985,0,3,55,430718133972,47,-363524370192,31,4686454740,85,4,1,1940689517995,-5403010232430,1,21,3124303160,87,5,1,973850212647,0,2,85,4834196526740,23,3905378950] ++ ([93,5,1,1868903162333,-5403010232430,2,85,358931778310,29,3905378950,95,6,1,902063856985,0,3,93,5801035832088,87,430718133972,31,4686454740,119,6,1,973069136857,0,2,87,4686454740,55,4686454740,127,7,1,901282781195,0,3,119,502504489634,95,5467530530,63,5467530530,191,7,1,781075790] ++ [0,1,63,8279327841767,255,8,1,0,0,2,191,6248606320,127,7210262249560])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,191,255],26,255,-10198149072056,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,972306835875,-5403010232430,4543191415450,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,191,255]⟩] (HAppend.hAppend [⟨1,1041900688765,-5403010232430,5649218426578,[(0, -69593852890)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,191,255]⟩] [⟨2,5467530527,0,3576352110102,[(0, 966839305348)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩])) (HAppend.hAppend [⟨3,75061383417,0,3715539815882,[(2, -139187705780),(1, 1933678610696)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1880883198753,-5403010232430,10043774127540,[(1, 2077624707183)],[5,7,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,914043893405,0,7143256211496,[(5, 2900517916044),(3, -2516947529964)],[7,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,970114333103,-5403010232430,6400698664940,[(1, 143572711324)],[9,11,13,15,29,31,47,63,93,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3275027755,0,3500180748896,[(9, 2900517916044),(3, 215359066986)],[11,15,31,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1809096843091,-5403010232430,10723468010240,[(9, 1238642197195),(5, 215359066986)],[13,15,29,31,47,63,93,95,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,842257537743,0,6856110788848,[(13, 3867357221392),(11, -3355930039952),(7, 287145422648)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,1941470593785,-5403010232430,11446705234532,[(5, 2225109428186)],[21,23,29,31,55,63,85,87,93,95,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,974631288437,0,7579348013140,[(21, 3867357221392),(7, 2164522033154)],[23,31,55,63,87,95,119,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,1869684238123,-5403010232430,12054612761570,[(21, 287145422648),(13, -242349580128)],[29,31,63,93,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,902844932775,0,7220416234830,[(29, 4834196526740),(23, 358931778310),(15, -302936975160)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,913262817615,0,7211137188208,[(7, 3124303160)],[39,47,55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,841476461953,0,6852205409898,[(39, 358931778310),(15, 3905378950)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,973850212647,0,7646447914062,[(39, 2103934638122),(23, 3905378950)],[55,63,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,902063856985,0,7215729780090,[(55, 430718133972),(47, -363524370192),(31, 4686454740)],[63,127,191,255]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend [⟨18,1940689517995,-5403010232430,12480644440802,[(21, 3124303160)],[85,87,93,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,973850212647,0,7646447914062,[(85, 4834196526740),(23, 3905378950)],[87,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨20,1868903162333,-5403010232430,13016765612178,[(85, 358931778310),(29, 3905378950)],[93,95,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,902063856985,0,7215729780090,[(93, 5801035832088),(87, 430718133972),(31, 4686454740)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,973069136857,0,7712766739194,[(87, 4686454740),(55, 4686454740)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,901282781195,0,7210262249560,[(119, 502504489634),(95, 5467530530),(63, 5467530530)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,781075790,0,6248606320,[(63, 8279327841767)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 6248606320),(127, 7210262249560)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,191]⟩
def initial : Sparse.Cells := [(25, 102, 79329287728942),(24, 33, 25215196397442),(23, 69, -443600207896700),(22, 12, -70011373029952),(21, 24, -131927915601697),(20, 4, -50226127195366),(19, 5, -24744209060985),(18, 1, -11364894718847),(17, 33, -248002622380869),(16, 7, -45323401425847),(15, 11, -97768125547436),(14, 3, -28018684238905),(13, 15, -103997651094378),(12, 3, -39231880391679),(11, 4, -23632142617108),(10, 1, -11368019022007),(9, 8, -70857479675061),(8, 2, -27666307632064),(7, 3, -24497495950344),(6, 1, -15527180446052),(5, 3, -28028057148385),(4, 1, -13593128450193),(3, 2, -17704561786738),(2, 1, -9231309766708),(1, 1, -15670753157376),(0, 1, -15601159304486)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,82,[]⟩]
def batchB001 : List Choice := [⟨3,27,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨9,26,[]⟩,⟨11,9,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩]
def batchB017 : List Choice := [⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB017))⟩
end NOTTKernel.R03508

namespace NOTTKernel.R03508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03508

namespace NOTTKernel.R03508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03508

namespace NOTTKernel.R03508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03508

namespace NOTTKernel.R03508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03508

namespace NOTTKernel.R03508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03508

namespace NOTTKernel.R03508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03508

namespace NOTTKernel.R03508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB017))
end NOTTKernel.R03508

namespace NOTTKernel.R03508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,21,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03508
