import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,13,11],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024854786324,[],[[246018600224100000,4,5,6],[25662212053730000,7,6,7],[251340679014400000,4,7,8],[2460186002241000000,27,9418],[27616429250000000,1,0],[27616429250000000,1,1],[27616429250000000,1,2],[27616429250000000,1,3],[27616429250000000,1,4],[27616429250000000,1,5],[27616429250000000,1,6],[27616429250000000,1,7],[27616429250000000,1,8]]⟩
def wire : List Int := (([9,6,-20538941388630,33,0,0,0,2485040788562,-14761116013446,0,1,1,0,2482279145637,-14761116013446,1,0,2761642925,2,1,1,2482279145637,0,1,0,2761642925,3,2,1,2479517502712,0,2,2,5523285850,1,5523285850,5,2,1,2479517502712,-14761116013446,1,1,5523285850,7,3,1,2476755859787] ++ ([0,2,5,8284928775,3,8284928775,9,2,1,2479517502712,-14761116013446,1,1,5523285850,11,3,1,2659731874110,0,2,9,-540643114194,3,-540643114194,13,3,1,3297566154705,-14761116013446,2,9,-2454145955979,5,-2454145955979,15,4,1,3477780526103,0,3,13,-720857485592,11,-3272194607972,7,-4004098665264,23,4] ++ [1,2653095757826,0,1,7,-705359592156,31,5,1,3833221965106,0,2,23,-5900631036400,15,-1777207195015,55,5,1,11046571697,0,1,23,13210245930645,63,6,1,1191172778977,0,2,55,-7080757243680,31,15852295116774,95,6,1,2907489297491,0,1,31,5554396005690,127,7,1,265440111362,0,2])) ++ (([95,18494344302903,63,6480128673305,141,4,1,3164642912687,-14761116013446,1,13,531692968072,143,5,1,3344857284085,0,2,141,-901071856990,15,664616210090,159,6,1,3700298723088,0,2,143,-2132648634018,31,797539452108,191,7,1,1058249536959,0,2,159,18494344302903,63,930462694126,223,7,1,2774566055473,0,2] ++ [159,6480128673305,95,930462694126,255,8,1,132516869344,0,3,223,21136393489032,191,7405861340920,127,1063385936144,267,4,1,2527215004766,0,1,11,530067477376,271,5,1,3345263656759,0,2,267,-4090243259965,15,662584346720,287,6,1,3700705095762,0,2,271,-2132648634018,31,795101216064,319,7,1,1058655909633]) ++ ([0,2,287,18494344302903,63,927618085408,351,7,1,2774972428147,0,2,287,6480128673305,95,927618085408,383,8,1,132923242018,0,3,351,21136393489032,319,7405861340920,127,1060134954752,399,6,1,3212340414741,0,2,271,797539452108,143,795101216064,415,7,1,3567781853744,0,3,399,-2488090073021,287,930462694126] ++ [159,927618085408,447,8,1,925732667615,0,3,415,21136393489032,319,1063385936144,191,1060134954752,479,8,1,2642049186129,0,3,415,7405861340920,351,1063385936144,223,1060134954752,511,9,1,0,0,4,479,23778442675161,447,8331594008535,383,1196309178162,255,1192651824096])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,267,271,287,319,351,383,399,415,447,479,511],33,511,-20538941388630,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2485040788562,-14761116013446,14176865385904,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,267,271,287,319,351,383,399,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2482279145637,-14761116013446,14174103742979,[(0, 2761642925)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,267,271,287,319,351,383,399,415,447,479,511]⟩] [⟨2,2482279145637,0,14174103742979,[(0, 2761642925)],[2,3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,267,271,287,319,351,383,399,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2479517502712,0,14168580457129,[(2, 5523285850),(1, 5523285850)],[3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,267,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2479517502712,-14761116013446,14168580457129,[(1, 5523285850)],[5,7,13,15,23,31,55,63,95,127,141,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2476755859787,0,14160295528354,[(5, 8284928775),(3, 8284928775)],[7,15,23,31,55,63,95,127,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2479517502712,-14761116013446,18998416633138,[(1, 5523285850)],[9,11,13,15,31,63,95,127,141,143,159,191,223,255,267,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2659731874110,0,19539059747332,[(9, -540643114194),(3, -540643114194)],[11,15,31,63,95,127,143,159,191,223,255,267,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3297566154705,-14761116013446,22090396869712,[(9, -2454145955979),(5, -2454145955979)],[13,15,31,63,95,127,141,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3477780526103,0,22811254355304,[(13, -720857485592),(11, -3272194607972),(7, -4004098665264)],[15,31,63,95,127,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,2653095757826,0,14865655120510,[(7, -705359592156)],[23,31,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,3833221965106,0,24588461550319,[(23, -5900631036400),(15, -1777207195015)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨12,11046571697,0,1655409189865,[(23, 13210245930645)],[55,63,127,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,1191172778977,0,8736166433545,[(55, -7080757243680),(31, 15852295116774)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,2907489297491,0,20750382063143,[(31, 5554396005690)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,265440111362,0,2256037760240,[(95, 18494344302903),(63, 6480128673305)],[127,255,383,511]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨16,3164642912687,-14761116013446,24059136976911,[(13, 531692968072)],[141,143,159,191,223,255,399,415,447,479,511]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,3344857284085,0,24960208833901,[(141, -901071856990),(15, 664616210090)],[143,159,191,223,255,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,3700298723088,0,27092857467919,[(143, -2132648634018),(31, 797539452108)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,1058249536959,0,8598513165016,[(159, 18494344302903),(63, 930462694126)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,2774566055473,0,22329045313128,[(159, 6480128673305),(95, 930462694126)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,132516869344,0,1192651824096,[(223, 21136393489032),(191, 7405861340920),(127, 1063385936144)],[255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨22,2527215004766,0,20873622928002,[(11, 530067477376)],[267,271,287,319,351,383,399,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,3345263656759,0,24963866187967,[(267, -4090243259965),(15, 662584346720)],[271,287,319,351,383,399,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,3700705095762,0,27096514821985,[(271, -2132648634018),(31, 795101216064)],[287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,1058655909633,0,8602170519082,[(287, 18494344302903),(63, 927618085408)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,2774972428147,0,22332702667194,[(287, 6480128673305),(95, 927618085408)],[351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,132923242018,0,1196309178162,[(351, 21136393489032),(319, 7405861340920),(127, 1060134954752)],[383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,3212340414741,0,26979897424546,[(271, 797539452108),(143, 795101216064)],[399,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,3567781853744,0,29467987497567,[(399, -2488090073021),(287, 930462694126),(159, 927618085408)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,925732667615,0,8331594008535,[(415, 21136393489032),(319, 1063385936144),(191, 1060134954752)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,2642049186129,0,23778442675161,[(415, 7405861340920),(351, 1063385936144),(223, 1060134954752)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(479, 23778442675161),(447, 8331594008535),(383, 1196309178162),(255, 1192651824096)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,267,271,287,319,351,383,399,415,447,479]⟩
def initial : Sparse.Cells := [(32, 450, 1218392339721324),(31, 129, -2317663192512726),(30, 135, -774388732123332),(29, 64, -1598145494455373),(28, 21, -481303663967004),(27, 94, -54638149798503),(26, 33, -642710913970757),(25, 36, -307633152950266),(24, 22, -566951942808570),(23, 11, -262614964234101),(22, 3, -61623696290019),(21, 92, -49278912656169),(20, 32, -619797964350292),(19, 35, -296725885133245),(18, 21, -537590155210698),(17, 10, -235412645866731),(16, 2, -74428450922416),(15, 25, -94909450157456),(14, 11, -228525600914385),(13, 14, -160543438001274),(12, 3, -24052455577773),(11, 11, -289623956976975),(10, 3, -63683193369708),(9, 8, -194021212937947),(8, 2, -75491836858560),(7, 3, -63213898722147),(6, 1, -35291772473301),(5, 3, -61567114593240),(4, 1, -35291772473301),(3, 2, -41061312919710),(2, 1, -20536179745705),(1, 1, -35297295759151),(0, 1, -35300057402076)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,23,[]⟩,⟨3,17,[]⟩,⟨5,38,[]⟩,⟨7,11,[]⟩]
def batchB004 : List Choice := [⟨9,13,[]⟩,⟨11,0,[]⟩,⟨13,7,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,0,[]⟩,⟨55,52,[1,7,8,9,10,14,16,18,20,22,24,33,34,35,36,37,43,45,47,49]⟩,⟨63,6,[2]⟩,⟨95,2,[]⟩]
def batchB013 : List Choice := [⟨127,2,[1]⟩,⟨141,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB013))⟩
end NOTTKernel.R06450

namespace NOTTKernel.R06450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06450

namespace NOTTKernel.R06450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06450

namespace NOTTKernel.R06450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06450

namespace NOTTKernel.R06450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06450

namespace NOTTKernel.R06450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06450

namespace NOTTKernel.R06450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06450

namespace NOTTKernel.R06450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB013))
end NOTTKernel.R06450

namespace NOTTKernel.R06450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,13,11],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06450
