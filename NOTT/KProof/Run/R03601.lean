import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,15,21,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037141884232,[],[[361556244712200000,4,1,2],[276887510575600000,4,5,6],[3439499046240000000,27,8688],[176063400882000000,21],[46427355290000000,1,0],[46427355290000000,1,1],[46427355290000000,1,2],[46427355290000000,1,3],[46427355290000000,1,4],[46427355290000000,1,5],[46427355290000000,1,6],[46427355290000000,1,7]]⟩
def wire : List Int := (([8,6,-28364500537800,22,0,0,0,4091980678383,-20636994277440,0,1,1,0,4174487488123,-20636994277440,1,0,-82506809740,2,1,1,32499148700,0,1,0,4059481529683,3,2,1,115005958440,0,2,2,-165013619480,1,8118963059366,5,2,1,7522194253566,-20636994277440,1,1,-6695413530886,7,3,1,3462712723883] ++ [0,2,5,12178444589049,3,-10043120296329,9,2,1,4169844752594,-20636994277440,1,1,9285471058,11,3,1,110363222911,0,2,9,12178444589049,3,13928206587,13,3,1,7517551518037,-20636994277440,2,9,-10043120296329,5,13928206587,15,4,1,3659644096054,0,3,13,15431629687932,11,-14197123492572,7,-787725488684,21,3]) ++ ([1,7719125625737,-20636994277440,1,5,-590794116513,23,4,1,3659644096054,0,2,21,16237926118732,7,-787725488684,29,4,1,7714482890208,-20636994277440,2,21,18570942116,13,-787725488684,31,5,1,3856575468225,0,3,29,19289537109915,23,-984656860855,15,-984656860855,47,5,1,684552147070,0,1,15,14875459744920,63,6] ++ ([1,881483519241,0,2,47,-1181588233026,31,17850551693904,85,4,1,10281783888265,-20636994277440,1,21,-10250633050112,87,5,1,6222302358582,0,2,85,20297407648415,23,-12813291312640,93,5,1,10277141152736,-20636994277440,2,85,23213677645,29,-12813291312640,95,6,1,6419233730753,0,3,93,23147444531898,87,-1181588233026,31,-15375949575168] ++ [127,7,1,3444141781769,0,2,95,20825643642888,63,-17938607837696,255,8,1,0,0,1,127,27553134254152])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,255],22,255,-28364500537800,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4091980678383,-20636994277440,13019670552568,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,255]⟩] [⟨1,4174487488123,-20636994277440,17244165701731,[(0, -82506809740)],[1,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,255]⟩]) (HAppend.hAppend [⟨2,32499148700,0,8960189022885,[(0, 4059481529683)],[2,3,7,11,15,23,31,47,63,87,95,127,255]⟩] (HAppend.hAppend [⟨3,115005958440,0,9125202642365,[(2, -165013619480),(1, 8118963059366)],[3,7,11,15,23,31,47,63,87,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7522194253566,-20636994277440,34699117028715,[(1, -6695413530886)],[5,7,13,15,21,23,29,31,47,63,85,87,93,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3462712723883,0,22520672439666,[(5, 12178444589049),(3, -10043120296329)],[7,15,23,31,47,63,87,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4169844752594,-20636994277440,21289719024827,[(1, 9285471058)],[9,11,13,15,29,31,47,63,93,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,110363222911,0,9111274435778,[(9, 12178444589049),(3, 13928206587)],[11,15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,7517551518037,-20636994277440,38740027616282,[(9, -10043120296329),(5, 13928206587)],[13,15,29,31,47,63,93,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3659644096054,0,23308397928350,[(13, 15431629687932),(11, -14197123492572),(7, -787725488684)],[15,31,47,63,95,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨10,7719125625737,-20636994277440,42718347368237,[(5, -590794116513)],[21,23,29,31,63,85,87,93,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,3659644096054,0,26480421249505,[(21, 16237926118732),(7, -787725488684)],[23,31,63,87,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,7714482890208,-20636994277440,46754615220275,[(21, 18570942116),(13, -787725488684)],[29,31,63,93,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,3856575468225,0,27465078110360,[(29, 19289537109915),(23, -984656860855),(15, -984656860855)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,684552147070,0,8432938183430,[(15, 14875459744920)],[47,63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,881483519241,0,9614526416456,[(47, -1181588233026),(31, 17850551693904)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨16,10281783888265,-20636994277440,67494597312429,[(21, -10250633050112)],[85,87,93,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,6222302358582,0,47197189664014,[(85, 20297407648415),(23, -12813291312640)],[87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨18,10277141152736,-20636994277440,71526222428938,[(85, 23213677645),(29, -12813291312640)],[93,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6419233730753,0,48378777897040,[(93, 23147444531898),(87, -1181588233026),(31, -15375949575168)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,3444141781769,0,27553134254152,[(95, 20825643642888),(63, -17938607837696)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(127, 27553134254152)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127]⟩
def initial : Sparse.Cells := [(21, 47, 174788152946662),(20, 47, -1120209156998482),(19, 24, -937035583648297),(18, 4, -277847915289927),(17, 5, -186646364787261),(16, 1, -66620842322491),(15, 23, -270401040512489),(14, 8, -117574736041030),(13, 15, -411131874015811),(12, 3, -172810412707161),(11, 4, -109706759140065),(10, 1, -56370209272379),(9, 8, -236578414000390),(8, 2, -114883323399530),(7, 3, -61029497790030),(6, 1, -49074716153922),(5, 3, -87848293797806),(4, 1, -55779415155866),(3, 2, -44798076915771),(2, 1, -24305019008117),(1, 1, -49084001624980),(0, 1, -49001494815240)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,74,[]⟩]
def batchB001 : List Choice := [⟨3,31,[]⟩,⟨5,25,[]⟩,⟨7,6,[]⟩]
def batchB004 : List Choice := [⟨9,40,[]⟩,⟨11,12,[]⟩,⟨13,11,[]⟩,⟨15,4,[]⟩,⟨21,2,[]⟩,⟨23,0,[]⟩,⟨29,1,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R03601

namespace NOTTKernel.R03601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03601

namespace NOTTKernel.R03601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03601

namespace NOTTKernel.R03601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03601

namespace NOTTKernel.R03601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03601

namespace NOTTKernel.R03601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03601

namespace NOTTKernel.R03601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03601

namespace NOTTKernel.R03601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R03601

namespace NOTTKernel.R03601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,15,21,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03601
