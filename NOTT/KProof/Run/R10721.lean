import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,15,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011201410980,[],[[47463008962530000,7,5,6],[25369910374700000,3,7,8,7],[1737820780799000000000,5,6,8],[16310896096005000000,32,8,200,1849,9245,3],[12446012200000000,1,0],[12446012200000000,1,1],[12446012200000000,1,2],[12446012200000000,1,3],[12446012200000000,1,4],[12446012200000000,1,5],[12446012200000000,1,6],[12446012200000000,1,7],[12446012200000000,1,8]]⟩
def wire : List Int := (([9,7,-28536824197556,18,0,0,0,3273380630179,0,0,1,1,0,3272136028959,0,1,0,1244601220,2,1,0,3272136028959,0,1,0,1244601220,3,2,1,3270891427739,0,2,2,2489202440,1,2489202440,5,2,1,3270891427739,0,1,1,2489202440,7,3,1,3269646826519] ++ [0,2,5,3733803660,3,3733803660,15,4,1,3291996241948,0,1,7,-89397661716,31,5,1,6208265509291,0,1,15,-14581346336715,63,6,1,281026924055,0,1,31,35563431511416,95,6,1,7477680242726,0,1,31,-7616488400610,127,7,1,1550441657490,0,2,95,41490670096652,63,-8885903134045]) ++ ([143,5,1,3013458520333,0,1,15,1392688608075,159,6,1,5929727787676,0,2,143,-17497615604058,31,1671226329690,191,7,1,2489202440,0,2,159,41490670096652,63,1949764051305,223,7,1,7199142521111,0,2,159,-8885903134045,95,1949764051305,255,8,1,1271903935875,0,3,223,47417908681888,191,-10155317867480] ++ [127,2228301772920,383,8,1,278537721615,0,1,127,10175231487000,511,9,1,0,0,2,383,2506839494535,255,11447135422875]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,383,511],18,511,-28536824197556,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3273380630179,0,24141736727005,[],[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,383,511]⟩] [⟨1,3272136028959,0,24140492125785,[(0, 1244601220)],[1,3,5,7,15,31,63,95,127,143,159,191,223,255,383,511]⟩]) (HAppend.hAppend [⟨2,3272136028959,0,24140492125785,[(0, 1244601220)],[2,3,7,15,31,63,95,127,143,159,191,223,255,383,511]⟩] [⟨3,3270891427739,0,24138002923345,[(2, 2489202440),(1, 2489202440)],[3,7,15,31,63,95,127,143,159,191,223,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3270891427739,0,24138002923345,[(1, 2489202440)],[5,7,15,31,63,95,127,143,159,191,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3269646826519,0,24134269119685,[(5, 3733803660),(3, 3733803660)],[7,15,31,63,95,127,143,159,191,223,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3291996241948,0,24223666781401,[(7, -89397661716)],[15,31,63,95,127,143,159,191,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6208265509291,0,38805013118116,[(15, -14581346336715)],[31,63,95,127,159,191,223,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,281026924055,0,3241581606700,[(31, 35563431511416)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,7477680242726,0,54172741078187,[(31, -7616488400610)],[95,127,223,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1550441657490,0,12682070981535,[(95, 41490670096652),(63, -8885903134045)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,3013458520333,0,25284872047989,[(15, 1392688608075)],[143,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5929727787676,0,42782487652047,[(143, -17497615604058),(31, 1671226329690)],[159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,2489202440,0,1291817555395,[(159, 41490670096652),(63, 1949764051305)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,7199142521111,0,58865044104763,[(159, -8885903134045),(95, 1949764051305)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,1271903935875,0,11447135422875,[(223, 47417908681888),(191, -10155317867480),(127, 2228301772920)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,278537721615,0,2506839494535,[(127, 10175231487000)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(383, 2506839494535),(255, 11447135422875)],[511]⟩])))))).toArray,[3,5,7,15,31,63,95,127,143,159,191,223,255,383]⟩
def initial : Sparse.Cells := [(17, 30, 58917936224292),(16, 6, -16494084389763),(15, 24, -214360266502155),(14, 9, -458673560138922),(13, 9, -26874361018662),(12, 6, -258757666520736),(11, 3, -81678196931631),(10, 6, -77545473311763),(9, 3, -152449766967831),(8, 3, -22910007231753),(7, 3, -129600301766001),(6, 3, -85856262755856),(5, 3, -85588069770708),(4, 1, -28533090393896),(3, 2, -57066180787792),(2, 1, -28535579596336),(1, 1, -28535579596336),(0, 1, -28536824197556)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,5,[]⟩,⟨31,4,[]⟩,⟨63,6,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10721

namespace NOTTKernel.R10721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10721

namespace NOTTKernel.R10721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10721

namespace NOTTKernel.R10721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10721

namespace NOTTKernel.R10721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10721

namespace NOTTKernel.R10721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10721

namespace NOTTKernel.R10721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,15,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10721
