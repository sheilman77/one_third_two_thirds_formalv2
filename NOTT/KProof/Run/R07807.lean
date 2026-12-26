import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038570810329,[],[[40151162961720000,7,7,8],[358014622246000000,26,6,5000,37427],[209740529629950000000,26,8,20,177],[42856455920000000,1,0],[42856455920000000,1,1],[42856455920000000,1,2],[42856455920000000,1,3],[42856455920000000,1,4],[42856455920000000,1,5],[42856455920000000,1,6],[42856455920000000,1,7],[42856455920000000,1,8]]⟩
def wire : List Int := (([9,1,-48594812656465,23,0,0,0,6023454514156,0,0,1,1,1,6019168868564,0,1,0,4285645592,2,1,1,6019168868564,0,1,0,4285645592,3,2,1,6014883222972,0,2,2,8571291184,1,8571291184,5,2,1,6014883222972,0,1,1,8571291184,7,3,1,6010597577380] ++ [0,2,5,12856936776,3,12856936776,15,4,1,7004269087202,0,1,7,-3974686039288,23,4,1,6006311931788,0,1,7,17142582368,31,5,1,6999983441610,0,2,23,-4968357549110,15,21428227960,47,5,1,6999983441610,0,1,15,21428227960,63,6,1,6995697796018,0,2,47,25713873552]) ++ ([31,25713873552,95,6,1,5205624684788,0,1,31,10766152540932,127,7,1,5201339039196,0,2,95,29999519144,63,12560511297754,191,7,1,1978338698841,0,1,63,35121513680239,255,8,1,183979942019,0,2,191,14354870054576,127,40138872777416,271,5,1,6820289145183,0,1,15,919899710095,287,6] ++ ([1,6816003499591,0,2,271,25713873552,31,1103879652114,303,6,1,6816003499591,0,2,271,25713873552,47,1103879652114,319,7,1,6811717853999,0,3,303,29999519144,287,29999519144,63,1287859594133,351,7,1,5021644742769,0,2,287,12560511297754,95,1287859594133,383,8,1,5017359097177,0,3,351,34285164736] ++ [319,14354870054576,127,1471839536152,447,8,1,1794358756822,0,2,319,40138872777416,191,1471839536152,511,9,1,0,0,3,447,16149228811398,383,45156231874593,255,1655819478171])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511],23,511,-48594812656465,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,6023454514156,0,46232415993348,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] [⟨1,6019168868564,0,46228130347756,[(0, 4285645592)],[1,3,5,7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,6019168868564,0,46228130347756,[(0, 4285645592)],[2,3,7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,6014883222972,0,46219559056572,[(2, 8571291184),(1, 8571291184)],[3,7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6014883222972,0,46219559056572,[(1, 8571291184)],[5,7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6010597577380,0,46206702119796,[(5, 12856936776),(3, 12856936776)],[7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,7004269087202,0,51179345314498,[(7, -3974686039288)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6006311931788,0,46189559537428,[(7, 17142582368)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6999983441610,0,51157917086538,[(23, -4968357549110),(15, 21428227960)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6999983441610,0,51157917086538,[(15, 21428227960)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6995697796018,0,51132203212986,[(47, 25713873552),(31, 25713873552)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,5205624684788,0,41824691774731,[(31, 10766152540932)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5201339039196,0,41794692255587,[(95, 29999519144),(63, 12560511297754)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,1978338698841,0,16010689532747,[(63, 35121513680239)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,183979942019,0,1655819478171,[(191, 14354870054576),(127, 40138872777416)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,6820289145183,0,56343814981510,[(15, 919899710095)],[271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,6816003499591,0,56318101107958,[(271, 25713873552),(31, 1103879652114)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,6816003499591,0,56318101107958,[(271, 25713873552),(47, 1103879652114)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,6811717853999,0,56288101588814,[(303, 29999519144),(287, 29999519144),(63, 1287859594133)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,5021644742769,0,45190517039329,[(287, 12560511297754),(95, 1287859594133)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,5017359097177,0,45156231874593,[(351, 34285164736),(319, 14354870054576),(127, 1471839536152)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,1794358756822,0,16149228811398,[(319, 40138872777416),(191, 1471839536152)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 16149228811398),(383, 45156231874593),(255, 1655819478171)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(22, 111, 459182724625050),(21, 33, -421562648541735),(20, 54, -2086492102691718),(19, 15, -599058583376178),(18, 24, -1238772118194795),(17, 6, -309049944542043),(16, 9, -466299246834666),(15, 3, -154871655336318),(14, 24, -43863263621757),(13, 9, -159370032830292),(12, 15, -615770152943889),(11, 6, -253531095786096),(10, 9, -475463655952443),(9, 3, -157567069782723),(8, 6, -318128011031688),(7, 3, -145655868601635),(6, 3, -157631354466603),(5, 3, -145707296348739),(4, 1, -48581955719689),(3, 2, -97163911439378),(2, 1, -48590527010873),(1, 1, -48590527010873),(0, 1, -48594812656465)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07807

namespace NOTTKernel.R07807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07807

namespace NOTTKernel.R07807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07807

namespace NOTTKernel.R07807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07807

namespace NOTTKernel.R07807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07807

namespace NOTTKernel.R07807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07807

namespace NOTTKernel.R07807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07807
