import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,13,223],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10081395893521,[],[[5000000000000000,12,5,7],[5000000000000000000,27,9418],[90439881690000000,1,0],[90439881690000000,1,1],[90439881690000000,1,2],[90439881690000000,1,3],[90439881690000000,1,4],[90439881690000000,1,5],[90439881690000000,1,6],[90439881690000000,1,7],[90439881690000000,1,8]]⟩
def wire : List Int := (([9,6,-40784677892875,24,0,0,0,5081395893521,-30000000000000,0,1,1,0,5072351905352,-30000000000000,1,0,9043988169,2,1,1,5072351905352,0,1,0,9043988169,3,2,1,5063307917183,0,2,2,18087976338,1,18087976338,5,2,1,5063307917183,-30000000000000,1,1,18087976338,7,3,1,5054263929014] ++ [0,2,5,27131964507,3,27131964507,9,2,1,5063307917183,-30000000000000,1,1,18087976338,11,3,1,5054263929014,0,2,9,27131964507,3,27131964507,13,3,1,5054263929014,-30000000000000,2,9,27131964507,5,27131964507,15,4,1,5045219940845,0,3,13,36175952676,11,36175952676,7,36175952676,23,4]) ++ ([1,5045219940845,0,1,7,36175952676,31,5,1,5036175952676,0,2,23,45219940845,15,45219940845,55,5,1,36175952676,0,1,23,25045219940845,63,6,1,27131964507,0,2,55,54263929014,31,30054263929014,95,6,1,5027131964507,0,1,31,54263929014,127,7,1,18087976338,0,2] ++ ([95,35063307917183,63,63307917183,141,4,1,10045219940845,-30000000000000,1,13,-19963824047324,143,5,1,10036175952676,0,2,141,45219940845,15,-24954780059155,159,6,1,10027131964507,0,2,143,54263929014,31,-29945736070986,191,7,1,5018087976338,0,2,159,35063307917183,63,-34936692082817,223,7,1,10018087976338,0,2] ++ [159,63307917183,95,-34936692082817,255,8,1,5009043988169,0,3,223,40072351905352,191,72351905352,127,-39927648094648,479,8,1,5009043988169,0,1,223,40072351905352,511,9,1,0,0,2,479,45081395893521,255,45081395893521])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,479,511],24,511,-40784677892875,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5081395893521,-30000000000000,30406979467605,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,479,511]⟩] [⟨1,5072351905352,-30000000000000,30397935479436,[(0, 9043988169)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,5072351905352,0,30397935479436,[(0, 9043988169)],[2,3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,479,511]⟩] (HAppend.hAppend [⟨3,5063307917183,0,30379847503098,[(2, 18087976338),(1, 18087976338)],[3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5063307917183,-30000000000000,30379847503098,[(1, 18087976338)],[5,7,13,15,23,31,55,63,95,127,141,143,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5054263929014,0,30352715538591,[(5, 27131964507),(3, 27131964507)],[7,15,23,31,55,63,95,127,143,159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,5063307917183,-30000000000000,35379847503098,[(1, 18087976338)],[9,11,13,15,31,63,95,127,141,143,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5054263929014,0,35352715538591,[(9, 27131964507),(3, 27131964507)],[11,15,31,63,95,127,143,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,5054263929014,-30000000000000,35352715538591,[(9, 27131964507),(5, 27131964507)],[13,15,31,63,95,127,141,143,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5045219940845,0,35316539585915,[(13, 36175952676),(11, 36175952676),(7, 36175952676)],[15,31,63,95,127,143,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5045219940845,0,30316539585915,[(7, 36175952676)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,5036175952676,0,35271319645070,[(23, 45219940845),(15, 45219940845)],[31,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,36175952676,0,5271319645070,[(23, 25045219940845)],[55,63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,27131964507,0,5217055716056,[(55, 54263929014),(31, 30054263929014)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,5027131964507,0,40217055716056,[(31, 54263929014)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,18087976338,0,5153747798873,[(95, 35063307917183),(63, 63307917183)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨16,10045219940845,-30000000000000,80316539585915,[(13, -19963824047324)],[141,143,159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,10036175952676,0,80271319645070,[(141, 45219940845),(15, -24954780059155)],[143,159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,10027131964507,0,80217055716056,[(143, 54263929014),(31, -29945736070986)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,5018087976338,0,45153747798873,[(159, 35063307917183),(63, -34936692082817)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,10018087976338,0,85153747798873,[(159, 63307917183),(95, -34936692082817)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,5009043988169,0,45081395893521,[(223, 40072351905352),(191, 72351905352),(127, -39927648094648)],[255,511]⟩] (List.replicate 223 (default : Site)))) (HAppend.hAppend [⟨22,5009043988169,0,45081395893521,[(223, 40072351905352)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(479, 45081395893521),(255, 45081395893521)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(23, 124, 1093165395266520),(22, 32, -969691018201312),(21, 92, -3527236677328772),(20, 32, -2252006279172576),(19, 35, -1338600617845005),(18, 21, -1422489836967846),(17, 10, -646490180703400),(16, 2, -181388476022370),(15, 25, -223286155603575),(14, 11, -446542295554586),(13, 14, -163326557978564),(12, 3, -46947054211020),(11, 11, -447139198773740),(10, 3, -122082714033555),(9, 8, -325553904089480),(8, 2, -141460827927722),(7, 3, -122191241891583),(6, 1, -70757545928368),(5, 3, -122191241891583),(4, 1, -70757545928368),(3, 2, -81515091856736),(2, 1, -40775633904706),(1, 1, -70775633904706),(0, 1, -70784677892875)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,41,[]⟩,⟨3,33,[]⟩]
def batchB002 : List Choice := [⟨5,102,[]⟩]
def batchB003 : List Choice := [⟨7,23,[]⟩,⟨9,40,[]⟩,⟨11,8,[]⟩,⟨13,15,[]⟩]
def batchB007 : List Choice := [⟨15,7,[]⟩,⟨23,18,[]⟩,⟨31,6,[]⟩,⟨55,13,[]⟩,⟨63,4,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨141,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R06463

namespace NOTTKernel.R06463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06463

namespace NOTTKernel.R06463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06463

namespace NOTTKernel.R06463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06463

namespace NOTTKernel.R06463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06463

namespace NOTTKernel.R06463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(72057594037927936, 18, 5511729787588608058983725139075279417479828770246214221787918449668912283512417220882181353007880080720344114259912575395719796844412118371880320794265582971374834302453783444385042167421750075598970683910158326203974639832515966638072792637765497011938123365170037969980641394251467202311371266294072610126496017343197107913594296481243599385034025871205994434577885179706557955607402176845810494372489874905526812375543278732423867554045937577034185759518543250462363042293393472364389963181483098197948243748087455769073200257996044632372522206113305036468440055703269940036103585694953285660844255585361978040280608166462703170531498380538203039570355574693911)] 11 183108989487067449730935442735380485)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(72057594037927936, 18, 5511729787588608058983725139075279417479828770246214221787918449668912283512417220882181353007880080720344114259912575395719796844412118371880320794265582971374834302453783444385042167421750075598970683910158326203974639832515966638072792637765497011938123365170037969980641394251467202311371266294072610126496017343197107913594296481243599385034025871205994434577885179706557955607402176845810494372489874905526812375543278732423867554045937577034185759518543250462363042293393472364389963181483098197948243748087455769073200257996044632372522206113305036468440055703269940036103585694953285660844255585361978040280608166462703170531498380538203039570355574693911)] 4 1211713648703)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 102 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 6 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06463

namespace NOTTKernel.R06463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R06463

namespace NOTTKernel.R06463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06463

namespace NOTTKernel.R06463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06463

namespace NOTTKernel.R06463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB007))
end NOTTKernel.R06463

namespace NOTTKernel.R06463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,13,223],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06463
