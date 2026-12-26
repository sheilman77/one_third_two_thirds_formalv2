import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09032
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,23,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055104634719,[],[[48656388365470000,7,5,6],[2748450640970000000,1,7],[26973477914920000000,1,8],[2174413782246000000000,5,6,8],[61227371910000000,1,0],[61227371910000000,1,1],[61227371910000000,1,2],[61227371910000000,1,3],[61227371910000000,1,4],[61227371910000000,1,5],[61227371910000000,1,6]]⟩
def wire : List Int := (([9,7,-29125810450871,30,0,0,0,3015052015925,0,0,1,1,0,3008929278734,0,1,0,6122737191,2,1,0,3008929278734,0,1,0,6122737191,3,2,1,3002806541543,0,2,2,12245474382,1,12245474382,5,2,1,6386574856613,0,1,1,-6755291155758,7,3,1,6380452119422] ++ ([0,2,5,18368211573,3,-10132936733637,11,3,1,2996683804352,0,1,3,18368211573,15,4,1,6374329382231,0,2,11,-13510582311516,7,24490948764,21,3,1,6380452119422,0,1,5,18368211573,23,4,1,6374329382231,0,2,21,24490948764,7,24490948764,31,5,1,6368206645040,0,2] ++ [23,30613685955,15,30613685955,47,5,1,293213275670,0,1,15,30405580532805,63,6,1,287090538479,0,2,47,36736423146,31,36486696639366,69,3,1,6897263391477,0,1,5,-1532065604592,71,4,1,6891140654286,0,2,69,24490948764,7,-2042754139456,79,5,1,6885017917095,0,2,71,30613685955])) ++ (([15,-2553442674320,85,4,1,6891140654286,0,2,69,24490948764,21,-2042754139456,87,5,1,6885017917095,0,3,85,30613685955,71,30613685955,23,-2553442674320,95,6,1,6878895179904,0,3,87,36736423146,79,36736423146,31,-3064131209184,111,6,1,803901810534,0,2,79,36486696639366,47,-3064131209184,127,7] ++ [1,797779073343,0,3,111,42859160337,95,42567812745927,63,-3574819744048,151,5,1,6099484318134,0,1,23,1374225320485,159,6,1,6093361580943,0,2,151,36736423146,31,1649070384582,191,7,1,12245474382,0,2,159,42567812745927,63,1923915448679,215,6,1,6610172852998,0,2,151,-3064131209184,87,1649070384582]) ++ ([223,7,1,6604050115807,0,3,215,42859160337,159,-3574819744048,95,1923915448679,255,8,1,522934009246,0,3,223,48648928852488,191,-4085508278912,127,2198760512776,367,7,1,280967801288,0,1,111,3660538064722,383,8,1,274845064097,0,2,367,48981897528,127,4183472073968,511,9,1,0,0,2] ++ [383,2473605576873,255,4706406083214])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,367,383,511],30,511,-29125810450871,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3015052015925,0,19513284320562,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,367,383,511]⟩] (HAppend.hAppend [⟨1,3008929278734,0,19507161583371,[(0, 6122737191)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,367,383,511]⟩] [⟨2,3008929278734,0,19507161583371,[(0, 6122737191)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3002806541543,0,19494916108989,[(2, 12245474382),(1, 12245474382)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,367,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6386574856613,0,33029989369269,[(1, -6755291155758)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,367,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6380452119422,0,33011621157696,[(5, 18368211573),(3, -10132936733637)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2996683804352,0,19476547897416,[(3, 18368211573)],[11,15,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6374329382231,0,32987130208932,[(11, -13510582311516),(7, 24490948764)],[15,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6380452119422,0,39086614527066,[(5, 18368211573)],[21,23,31,63,85,87,95,127,151,159,191,215,223,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6374329382231,0,39062123578302,[(21, 24490948764),(7, 24490948764)],[23,31,63,87,95,127,151,159,191,215,223,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6368206645040,0,39031509892347,[(23, 30613685955),(15, 30613685955)],[31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,293213275670,0,2581549676127,[(15, 30405580532805)],[47,63,111,127,191,255,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,287090538479,0,2544813252981,[(47, 36736423146),(31, 36486696639366)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,6897263391477,0,42724926813208,[(5, -1532065604592)],[69,71,79,85,87,95,111,127,215,223,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,6891140654286,0,42700435864444,[(69, 24490948764),(7, -2042754139456)],[71,79,87,95,111,127,215,223,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6885017917095,0,42669822178489,[(71, 30613685955),(15, -2553442674320)],[79,95,111,127,223,255,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,6891140654286,0,49292240505869,[(69, 24490948764),(21, -2042754139456)],[85,87,95,127,215,223,255,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,6885017917095,0,49261626819914,[(85, 30613685955),(71, 30613685955),(23, -2553442674320)],[87,95,127,215,223,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,6878895179904,0,49224890396768,[(87, 36736423146),(79, 36736423146),(31, -3064131209184)],[95,127,223,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,803901810534,0,6183125539123,[(79, 36486696639366),(47, -3064131209184)],[111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,797779073343,0,6657077650841,[(111, 42859160337),(95, 42567812745927),(63, -3574819744048)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,6099484318134,0,43225446973375,[(23, 1374225320485)],[151,159,191,215,223,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,6093361580943,0,43188710550229,[(151, 36736423146),(31, 1649070384582)],[159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,12245474382,0,620897804302,[(159, 42567812745927),(63, 1923915448679)],[191,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6610172852998,0,53398194096039,[(151, -3064131209184),(87, 1649070384582)],[215,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,6604050115807,0,53355334935702,[(215, 42859160337),(159, -3574819744048),(95, 1923915448679)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,522934009246,0,4706406083214,[(223, 48648928852488),(191, -4085508278912),(127, 2198760512776)],[255,511]⟩] (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨27,280967801288,0,2522587474401,[(111, 3660538064722)],[367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,274845064097,0,2473605576873,[(367, 48981897528),(127, 4183472073968)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨29,0,0,0,[(383, 2473605576873),(255, 4706406083214)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,367,383]⟩
def initial : Sparse.Cells := [(29, 208, 1243577048260117),(28, 70, 12465034246880),(27, 14, -53084310768492),(26, 138, 408475584148595),(25, 55, -2143893621819000),(24, 14, -533621142093570),(23, 27, 33267091588151),(22, 13, -478894235759656),(21, 4, -144599114184604),(20, 56, -169410837692228),(19, 14, -104331843674600),(18, 28, -1139375248100880),(17, 10, -393256206918050),(16, 2, -75281918322587),(15, 9, -369956151611074),(14, 4, -157848184547369),(13, 1, -37407044474030),(12, 14, -68155054630750),(11, 5, -47435305771900),(10, 9, -349283700728874),(9, 4, -150096015466544),(8, 1, -35856610657865),(7, 5, -199463208435925),(6, 2, -58178148055450),(5, 3, -114337368603735),(4, 1, -35874978869438),(3, 2, -58214884478596),(2, 1, -29119687713680),(1, 1, -29119687713680),(0, 1, -29125810450871)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,12,[]⟩,⟨5,8,[]⟩,⟨7,10,[]⟩,⟨11,12,[]⟩,⟨15,9,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,29,[]⟩,⟨63,3,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩]
def batchB013 : List Choice := [⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,2,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨367,1,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB013)⟩
end NOTTKernel.R09032

namespace NOTTKernel.R09032
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09032

namespace NOTTKernel.R09032
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09032

namespace NOTTKernel.R09032
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09032

namespace NOTTKernel.R09032
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09032

namespace NOTTKernel.R09032
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09032

namespace NOTTKernel.R09032
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB013)
end NOTTKernel.R09032

namespace NOTTKernel.R09032
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,23,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09032
