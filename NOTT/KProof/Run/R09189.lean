import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,23,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007957389105,[],[[25093289352600000,7,0,1],[34792357609200000,4,4,5],[33781329961980000,7,5,6],[19324074812600000,4,7,8],[714121232972000000000,5,6,8],[28572525113520000000,32,8,100,997,9970,5],[8841543450000000,1,0],[8841543450000000,1,1],[8841543450000000,1,2],[8841543450000000,1,3],[8841543450000000,1,4],[8841543450000000,1,5],[8841543450000000,1,6],[8841543450000000,1,7],[8841543450000000,1,8]]⟩
def wire : List Int := (([9,7,-26365549794742,27,0,0,0,3488903607310,0,0,1,1,0,354996810847,0,1,0,3133906796463,2,1,0,5997348388225,0,1,0,-2508444780915,3,2,1,2863441591762,0,2,2,6267813592926,1,-5016889561830,5,2,1,379441492842,0,1,1,-48889363990,7,3,1,2887886273757] ++ ([0,2,5,-7525334342745,3,-73334045985,11,3,1,4416313626595,0,1,3,-4658616104499,15,4,1,4466087144930,0,2,11,-199094073340,7,-6312803484692,21,3,1,5304926066,0,1,5,1122409700328,23,4,1,2527817633445,0,2,21,-10090050829516,7,1440274561248,31,5,1,4106018504618,0,2] ++ [23,-7891004355865,15,1800343201560,47,5,1,570029777935,0,1,15,19480286834975,63,6,1,209961137623,0,2,47,2160411841872,31,23376344201970,75,4,1,6365320002504,0,1,11,-7796025503636,79,5,1,6415093520839,0,2,75,-248867591675,15,-9745031879545,95,6,1,6069092806991,0,2,79,2076004283088])) ++ ([31,-11778445814238,111,6,1,2519036153844,0,2,79,23376344201970,47,-11694038255454,127,7,1,2173035439996,0,3,111,2422004996936,95,27272401568965,63,-13741520116611,151,5,1,2319624804511,0,1,23,1040964144670,159,6,1,3897825675684,0,2,151,-9469205227038,31,1249156973604,191,7,1,1768308689,0,2] ++ ([159,27272401568965,63,1457349802538,223,7,1,5860899978057,0,2,159,-13741520116611,95,1457349802538,255,8,1,1964842611062,0,3,223,31168458935960,191,-15704594418984,127,1665542631472,351,7,1,4104250195929,0,1,95,13753898277434,383,8,1,208192828934,0,2,351,31168458935960,127,15718740888496,479,8,1,3896057366995] ++ [0,2,351,1665542631472,223,15718740888496,511,9,1,0,0,3,479,35064516302955,383,1873735460406,255,17683583499558])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,351,383,479,511],27,511,-26365549794742,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3488903607310,0,13039055032502,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend [⟨1,354996810847,0,9905148236039,[(0, 3133906796463)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩] [⟨2,5997348388225,0,24958713622208,[(0, -2508444780915)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend [⟨3,2863441591762,0,18690900029282,[(2, 6267813592926),(1, -5016889561830)],[3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,379441492842,0,9954037600029,[(1, -48889363990)],[5,7,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2887886273757,0,18764234075267,[(5, -7525334342745),(3, -73334045985)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,351,383,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,4416313626595,0,24877943486619,[(3, -4658616104499)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4466087144930,0,25077037559959,[(11, -199094073340),(7, -6312803484692)],[15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,5304926066,0,8831627899701,[(5, 1122409700328)],[21,23,31,63,95,127,151,159,191,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2527817633445,0,18921678729217,[(21, -10090050829516),(7, 1440274561248)],[23,31,63,95,127,151,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4106018504618,0,26812683085082,[(23, -7891004355865),(15, 1800343201560)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,570029777935,0,5596750724984,[(15, 19480286834975)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,209961137623,0,3436338883112,[(47, 2160411841872),(31, 23376344201970)],[63,127,191,255,383,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨13,6365320002504,0,43141957956133,[(11, -7796025503636)],[75,79,95,111,127,223,255,351,383,479,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6415093520839,0,43390825547808,[(75, -248867591675),(15, -9745031879545)],[79,95,111,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,6069092806991,0,44864877917867,[(79, 2076004283088),(31, -11778445814238)],[95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,2519036153844,0,20014481345838,[(79, 23376344201970),(47, -11694038255454)],[111,127,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,2173035439996,0,17592476348902,[(111, 2422004996936),(95, 27272401568965),(63, -13741520116611)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,2319624804511,0,19782185422501,[(23, 1040964144670)],[151,159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,3897825675684,0,29251390649539,[(151, -9469205227038),(31, 1249156973604)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1768308689,0,1978989080574,[(159, 27272401568965),(63, 1457349802538)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,5860899978057,0,48852042435518,[(159, -13741520116611),(95, 1457349802538)],[223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,1964842611062,0,17683583499558,[(223, 31168458935960),(191, -15704594418984),(127, 1665542631472)],[255,511]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4104250195929,0,33042194396366,[(95, 13753898277434)],[351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,208192828934,0,1873735460406,[(351, 31168458935960),(127, 15718740888496)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨25,3896057366995,0,35064516302955,[(351, 1665542631472),(223, 15718740888496)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(479, 35064516302955),(383, 1873735460406),(255, 17683583499558)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,151,159,191,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(26, 201, 456357684050478),(25, 45, -1221364183606131),(24, 58, -72183399263928),(23, 16, -451326986195800),(22, 98, -1669665806372670),(21, 29, -1252529365280267),(20, 27, -187211618084179),(19, 13, -425817841970188),(18, 4, -105570741568857),(17, 42, -779738873360320),(16, 12, -245052824413626),(15, 16, -671389358634744),(14, 7, -286302684032603),(13, 2, -75763996759110),(12, 14, -136337893746068),(11, 5, -63914358517543),(10, 9, -293612692255615),(9, 4, -109734598147537),(8, 1, -22158122661941),(7, 5, -161315792692418),(6, 2, -60171945751838),(5, 3, -81807248339824),(4, 1, -23280532362269),(3, 2, -50854713542840),(2, 1, -28873994575657),(1, 1, -23231642998279),(0, 1, -26365549794742)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,21,[]⟩,⟨5,72,[]⟩]
def batchB002 : List Choice := [⟨7,19,[]⟩,⟨11,17,[]⟩,⟨15,16,[]⟩,⟨21,26,[]⟩,⟨23,8,[]⟩]
def batchB007 : List Choice := [⟨31,6,[]⟩,⟨47,16,[]⟩,⟨63,5,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R09189

namespace NOTTKernel.R09189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09189

namespace NOTTKernel.R09189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09189

namespace NOTTKernel.R09189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09189

namespace NOTTKernel.R09189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09189

namespace NOTTKernel.R09189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09189

namespace NOTTKernel.R09189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09189

namespace NOTTKernel.R09189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R09189

namespace NOTTKernel.R09189
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,23,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09189
