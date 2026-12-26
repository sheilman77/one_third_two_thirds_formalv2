import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,63,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012147745041,[],[[257681534205700000,4,4,5],[84624195859200000,2,6,7],[83102089212100000,4,6,7],[23228645065810000,7,7,8],[25768153420570000000,32,8,100,997,9970,5],[13497494490000000,1,0],[13497494490000000,1,1],[13497494490000000,1,2],[13497494490000000,1,3],[13497494490000000,1,4],[13497494490000000,1,5],[13497494490000000,1,6],[13497494490000000,1,7],[13497494490000000,1,8]]⟩
def wire : List Int := (([9,7,-22060176694665,27,0,0,0,2588963087094,0,0,1,1,0,2587613337645,0,1,0,1349749449,2,1,0,2587613337645,0,1,0,1349749449,3,2,1,2586263588196,0,2,2,2699498898,1,2699498898,5,2,1,2773855745098,0,1,1,-372484814906,7,3,1,3349853968760] ++ ([0,2,5,-1727994670986,3,-2290771141692,11,3,1,2584913838747,0,1,3,4049248347,15,4,1,3536096376213,0,2,11,-3804730149864,7,-744969629812,21,3,1,8098496691,0,1,5,8297271745221,23,4,1,584096720353,0,2,21,-2303992894648,7,11063028993628,31,5,1,770339127806,0,2] ++ [23,-931212037265,15,13828786242035,47,5,1,5984468132867,0,1,15,-12241858783270,63,6,1,3279209205407,0,2,47,16231553564760,31,-15053220465606,111,6,1,3399115253167,0,1,47,15512117278200,127,7,1,693856325707,0,2,111,18936812492220,63,18097470157900,191,7,1,2840653464625,0,1,63,3069890185474])) ++ ([255,8,1,255300584925,0,2,191,20682823037600,127,3508445926256,263,4,1,3094553383835,0,1,7,1021202339700,271,5,1,3280795791288,0,2,263,-931212037265,15,1276502924625,279,5,1,328796135428,0,2,263,13828786242035,23,1276502924625,287,6,1,515038542881,0,3,279,-1117454444718,271,16594543490442] ++ ([31,1531803509550,303,6,1,5729167547942,0,2,271,-14690230539924,47,1531803509550,319,7,1,3023908620482,0,3,303,18936812492220,287,-17562090543207,63,1787104094475,367,7,1,3143814668242,0,2,303,18097470157900,111,1787104094475,383,8,1,438555740782,0,3,367,21642071419680,319,20682823037600,127,2042404679400,447,8] ++ [1,2585352879700,0,2,319,3508445926256,191,2042404679400,511,9,1,0,0,3,447,23268175917300,383,3947001667038,255,2297705264325])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511],27,511,-22060176694665,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2588963087094,0,12848926426454,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩] (HAppend.hAppend [⟨1,2587613337645,0,12847576677005,[(0, 1349749449)],[1,3,5,7,11,15,21,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩] [⟨2,2587613337645,0,16001739992172,[(0, 1349749449)],[2,3,7,11,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩])) (HAppend.hAppend [⟨3,2586263588196,0,15999040493274,[(2, 2699498898),(1, 2699498898)],[3,7,11,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2773855745098,0,13220061491911,[(1, -372484814906)],[5,7,15,21,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3349853968760,0,18289811634966,[(5, -1727994670986),(3, -2290771141692)],[7,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,2584913838747,0,18623593763152,[(3, 4049248347)],[11,15,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3536096376213,0,22428323913016,[(11, -3804730149864),(7, -744969629812)],[15,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,8098496691,0,4922789746690,[(5, 8297271745221)],[21,23,31,63,127,191,255,279,287,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,584096720353,0,7226782641338,[(21, -2303992894648),(7, 11063028993628)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,770339127806,0,8599537670981,[(23, -931212037265),(15, 13828786242035)],[31,63,127,191,255,287,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,5984468132867,0,40135174913241,[(15, -12241858783270)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3279209205407,0,23903621348481,[(47, 16231553564760),(31, -15053220465606)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨13,3399115253167,0,24742963682801,[(47, 15512117278200)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,693856325707,0,5806151190581,[(111, 18936812492220),(63, 18097470157900)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,2840653464625,0,22980528301925,[(63, 3069890185474)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,255300584925,0,2297705264325,[(191, 20682823037600),(127, 3508445926256)],[255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3094553383835,0,19779065958748,[(7, 1021202339700)],[263,271,279,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,3280795791288,0,23662277651873,[(263, -931212037265),(15, 1276502924625)],[271,287,303,319,367,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,328796135428,0,5950279716713,[(263, 13828786242035),(23, 1276502924625)],[279,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,515038542881,0,7067734161431,[(279, -1117454444718),(271, 16594543490442),(31, 1531803509550)],[287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5729167547942,0,43566637196858,[(271, -14690230539924),(47, 1531803509550)],[303,319,367,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,3023908620482,0,24629824704638,[(303, 18936812492220),(287, -17562090543207),(63, 1787104094475)],[319,383,447,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3143814668242,0,25589073086718,[(303, 18097470157900),(111, 1787104094475)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,438555740782,0,3947001667038,[(367, 21642071419680),(319, 20682823037600),(127, 2042404679400)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,2585352879700,0,23268175917300,[(319, 3508445926256),(191, 2042404679400)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 23268175917300),(383, 3947001667038),(255, 2297705264325)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447]⟩
def initial : Sparse.Cells := [(26, 186, 243185094803434),(25, 65, -1361364370640224),(24, 88, -248205684994627),(23, 18, -357123701341667),(22, 51, -1252050505845366),(21, 13, -490875997149158),(20, 24, -251065620238600),(19, 7, -79299175699216),(18, 8, -193002247268932),(17, 3, -69789496588028),(16, 33, -82836704608284),(15, 14, -316838272545514),(14, 19, -122218427188034),(13, 5, -110450336717584),(12, 14, -359816735142150),(11, 5, -188010923108584),(10, 9, -117484595666912),(9, 4, -56102049535793),(8, 1, -14134040014901),(7, 5, -126801629192234),(6, 2, -44104156395942),(5, 3, -72853103607128),(4, 1, -22431311760122),(3, 2, -44112254892636),(2, 1, -22058826945216),(1, 1, -22058826945216),(0, 1, -22060176694665)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,16,[]⟩,⟨5,47,[]⟩,⟨7,14,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩]
def batchB005 : List Choice := [⟨21,42,[]⟩,⟨23,20,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,6,[]⟩,⟨271,2,[]⟩,⟨279,4,[]⟩,⟨287,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩]
def batchB020 : List Choice := [⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB005 batchB020))⟩
end NOTTKernel.R09614

namespace NOTTKernel.R09614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09614

namespace NOTTKernel.R09614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09614

namespace NOTTKernel.R09614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09614

namespace NOTTKernel.R09614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09614

namespace NOTTKernel.R09614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09614

namespace NOTTKernel.R09614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09614

namespace NOTTKernel.R09614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB005 passB020))
end NOTTKernel.R09614

namespace NOTTKernel.R09614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,63,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09614
