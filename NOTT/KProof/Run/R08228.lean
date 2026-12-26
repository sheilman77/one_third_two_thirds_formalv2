import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,15,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019445801643,[],[[17120083682460000,7,4,5],[180617478370800000,4,5,6],[32409084240230000,7,6,7],[18083354283350000000,1,8],[1434733640315000000000,5,7,8],[21606446270000000,1,0],[21606446270000000,1,1],[21606446270000000,1,2],[21606446270000000,1,3],[21606446270000000,1,4],[21606446270000000,1,5],[21606446270000000,1,6],[21606446270000000,1,7]]⟩
def wire : List Int := (([9,7,-16483160464956,31,0,0,0,1825620585348,0,0,1,1,0,1823459940721,0,1,0,2160644627,2,1,0,1823459940721,0,1,0,2160644627,3,2,1,1821299296094,0,2,2,4321289254,1,4321289254,5,2,1,2378308500276,0,1,1,-1109697119110,7,3,1,2376147855649] ++ ([0,2,5,6481933881,3,-1664545678665,11,3,1,1819138651467,0,1,3,6481933881,15,4,1,4745738164382,0,2,11,-11706398051660,7,-9478361234932,21,3,1,238619807476,0,1,5,6419066078400,23,4,1,236459162849,0,2,21,8642578508,7,8558754771200,31,5,1,2606049471582,0,2] ++ [23,-11847951543665,15,10698443464000,37,3,1,2150491915934,0,1,5,683449753026,39,4,1,2148331271307,0,2,37,8642578508,7,911266337368,47,5,1,4517921580040,0,2,39,-11847951543665,15,1139082921710,53,4,1,10803223134,0,2,37,8558754771200,21,911266337368,55,5,1,8642578507,0,3])) ++ (([53,10803223135,39,10698443464000,23,1139082921710,63,6,1,2378232887240,0,3,55,-14217541852398,47,12838132156800,31,1366899506052,79,5,1,2371826566396,0,1,15,11869557989930,95,6,1,232137873596,0,2,79,12838132156800,31,14243469587916,111,6,1,2144009982054,0,2,79,1366899506052,47,14243469587916,127,7] ++ [1,4321289254,0,3,111,14977820849600,95,1594716090394,63,16617381185902,143,5,1,5115018663148,0,1,15,-1846402493830,159,6,1,2975329970348,0,2,143,12838132156800,31,-2215682992596,175,6,1,4887202078806,0,2,143,1366899506052,47,-2215682992596,191,7,1,2747513386006,0,3,175,14977820849600,159,1594716090394]) ++ ([63,-2584963491362,207,6,1,2741107065162,0,2,143,14243469587916,79,-2215682992596,223,7,1,601418372362,0,3,207,14977820849600,159,16617381185902,95,-2584963491362,239,7,1,2513290480820,0,3,207,1594716090394,175,16617381185902,111,-2584963491362,255,8,1,373601788020,0,4,239,17117509542400,223,1822532674736,191,18991292783888] ++ [127,-2954243990128,479,8,1,227816584342,0,1,223,2988814304160,511,9,1,0,0,2,479,2050349259078,255,3362416092180])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511],31,511,-16483160464956,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1825620585348,0,9041610599976,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] (HAppend.hAppend [⟨1,1823459940721,0,9039449955349,[(0, 2160644627)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] [⟨2,1823459940721,0,10845624739055,[(0, 2160644627)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1821299296094,0,10841303449801,[(2, 4321289254),(1, 4321289254)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2378308500276,0,10149147074459,[(1, -1109697119110)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2376147855649,0,12505849128466,[(5, 6481933881),(3, -1664545678665)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1819138651467,0,15004180287516,[(3, 6481933881)],[11,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4745738164382,0,26710578339176,[(11, -11706398051660),(7, -9478361234932)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,238619807476,0,3730080996059,[(5, 6419066078400)],[21,23,31,53,55,63,95,127,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,236459162849,0,3947094357266,[(21, 8642578508),(7, 8558754771200)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2606049471582,0,16246357780362,[(23, -11847951543665),(15, 10698443464000)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,2150491915934,0,11377569429891,[(5, 683449753026)],[37,39,47,53,55,63,111,127,175,191,239,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,2148331271307,0,13506454899556,[(37, 8642578508),(7, 911266337368)],[39,47,55,63,111,127,175,191,239,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4517921580040,0,29629462539568,[(39, -11847951543665),(15, 1139082921710)],[47,63,111,127,175,191,239,255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,10803223134,0,2818814658691,[(37, 8558754771200),(21, 911266337368)],[53,55,63,127,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,8642578507,0,2808011435556,[(53, 10803223135),(39, 10698443464000),(23, 1139082921710)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,2378232887240,0,17025553287954,[(55, -14217541852398),(47, 12838132156800),(31, 1366899506052)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,2371826566396,0,14841020349246,[(15, 11869557989930)],[79,95,111,127,207,223,239,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,232137873596,0,2002888192446,[(79, 12838132156800),(31, 14243469587916)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,2144009982054,0,15385992951652,[(79, 1366899506052),(47, 14243469587916)],[111,127,239,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,4321289254,0,408172102052,[(111, 14977820849600),(95, 1594716090394),(63, 16617381185902)],[127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,5115018663148,0,34260454000754,[(15, -1846402493830)],[143,159,175,191,207,223,239,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,2975329970348,0,21656544749140,[(143, 12838132156800),(31, -2215682992596)],[159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,4887202078806,0,37097306820482,[(143, 1366899506052),(47, -2215682992596)],[175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,2747513386006,0,22353708876068,[(175, 14977820849600),(159, 1594716090394),(63, -2584963491362)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2741107065162,0,20016984412838,[(143, 14243469587916),(79, -2215682992596)],[207,223,239,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,601418372362,0,5039163563238,[(207, 14977820849600),(159, 16617381185902),(95, -2584963491362)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,2513290480820,0,20479925634580,[(207, 1594716090394),(175, 16617381185902),(111, -2584963491362)],[239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,373601788020,0,3362416092180,[(239, 17117509542400),(223, 1822532674736),(191, 18991292783888),(127, -2954243990128)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨29,227816584342,0,2050349259078,[(223, 2988814304160)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,0,0,0,[(479, 2050349259078),(255, 3362416092180)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,479]⟩
def initial : Sparse.Cells := [(30, 226, 468354662473650),(29, 38, -41626682421390),(28, 188, -200066152279764),(27, 38, -556694768755650),(26, 38, -155201625979470),(25, 10, -167055162397984),(24, 56, -1038528048248290),(23, 14, -409376395314287),(22, 14, -275545347722227),(21, 5, -147886948896692),(20, 56, -67438045998082),(19, 14, -192664219670879),(18, 14, -58833172078819),(17, 5, -79307146477892),(16, 28, -513242844613556),(15, 10, -78622001364582),(14, 2, -18608856938884),(13, 9, -248382797014491),(12, 4, -68031469020839),(11, 1, -16907247186413),(10, 9, -171907912676171),(9, 4, -39353387393969),(8, 1, -11171630861039),(7, 5, -138654936427542),(6, 2, -32940393194388),(5, 3, -53866663425038),(4, 1, -17590696939439),(3, 2, -32953357062150),(2, 1, -16480999820329),(1, 1, -16480999820329),(0, 1, -16483160464956)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,25,[]⟩,⟨5,60,[]⟩]
def batchB002 : List Choice := [⟨7,14,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,43,[]⟩,⟨23,14,[]⟩,⟨31,6,[]⟩,⟨37,12,[]⟩]
def batchB009 : List Choice := [⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,11,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨79,4,[]⟩,⟨95,4,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB009))⟩
end NOTTKernel.R08228

namespace NOTTKernel.R08228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08228

namespace NOTTKernel.R08228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08228

namespace NOTTKernel.R08228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08228

namespace NOTTKernel.R08228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08228

namespace NOTTKernel.R08228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08228

namespace NOTTKernel.R08228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08228

namespace NOTTKernel.R08228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB009))
end NOTTKernel.R08228

namespace NOTTKernel.R08228
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,15,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08228
