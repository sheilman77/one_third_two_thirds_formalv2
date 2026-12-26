import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01336
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,9],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053549733132,[],[[47594862645420000,7,7,8],[47754451031200000,26,6,5000,37427],[250087074015100000000,26,8,20,177],[59499703480000000,1,0],[59499703480000000,1,1],[59499703480000000,1,2],[59499703480000000,1,3],[59499703480000000,1,4],[59499703480000000,1,5],[59499703480000000,1,6],[59499703480000000,1,7],[59499703480000000,1,8]]⟩
def wire : List Int := (([9,4,-43816270414255,28,0,0,0,5294063468589,0,0,1,1,1,5288113498241,0,1,0,5949970348,2,1,1,5288113498241,0,1,0,5949970348,3,2,1,5282163527893,0,2,2,11899940696,1,11899940696,5,2,1,5282163527893,0,1,1,11899940696,7,3,1,5276213557545] ++ ([0,2,5,17849911044,3,17849911044,9,2,1,6465133838945,0,1,1,-2354040681408,11,3,1,6459183868597,0,2,9,17849911044,3,-3531061022112,13,3,1,6459183868597,0,2,9,17849911044,5,-3531061022112,15,4,1,6453233898249,0,3,13,23799881392,11,23799881392,7,-4708081362816,23,4] ++ [1,5270263587197,0,1,7,23799881392,31,5,1,6447283927901,0,2,23,-5885101703520,15,29749851740,63,6,1,6441333957553,0,1,31,35699822088,87,5,1,5025541361693,0,1,23,1223611127520,95,6,1,6202561702397,0,2,87,-7062122044224,31,1468333353024,127,7,1,6196611732049,0,2])) ++ ([95,41649792436,63,1713055578528,191,7,1,492927411612,0,1,63,41638845821587,255,8,1,248205186108,0,2,191,1957777804032,127,47587252367528,265,3,1,6216928652837,0,1,9,744615558324,267,4,1,6210978682489,0,2,265,23799881392,11,992820744432,269,4,1,6210978682489,0,2,265,23799881392] ++ ([13,992820744432,271,5,1,6205028712141,0,3,269,29749851740,267,29749851740,15,1241025930540,287,6,1,6199078741793,0,2,271,35699822088,31,1489231116648,319,7,1,6193128771445,0,2,287,41649792436,63,1737436302756,351,7,1,5954356516289,0,2,287,1713055578528,95,1737436302756,383,8,1,5948406545941] ++ [0,3,351,47599762784,319,1957777804032,127,1985641488864,447,8,1,244722225504,0,2,319,47587252367528,191,1985641488864,511,9,1,0,0,3,447,2202500029536,383,53535658913469,255,2233846674972])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,265,267,269,271,287,319,351,383,447,511],28,511,-43816270414255,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5294063468589,0,40037085162035,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,265,267,269,271,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5288113498241,0,40031135191687,[(0, 5949970348)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,265,267,269,271,287,319,351,383,447,511]⟩] [⟨2,5288113498241,0,40031135191687,[(0, 5949970348)],[2,3,7,11,15,23,31,63,87,95,127,191,255,267,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,5282163527893,0,40019235250991,[(2, 11899940696),(1, 11899940696)],[3,7,11,15,23,31,63,87,95,127,191,255,267,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5282163527893,0,40019235250991,[(1, 11899940696)],[5,7,13,15,23,31,63,87,95,127,191,255,269,271,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5276213557545,0,40001385339947,[(5, 17849911044),(3, 17849911044)],[7,15,23,31,63,87,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6465133838945,0,45934086806251,[(1, -2354040681408)],[9,11,13,15,31,63,95,127,191,255,265,267,269,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6459183868597,0,45916236895207,[(9, 17849911044),(3, -3531061022112)],[11,15,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6459183868597,0,45916236895207,[(9, 17849911044),(5, -3531061022112)],[13,15,31,63,95,127,191,255,269,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6453233898249,0,45892437013815,[(13, 23799881392),(11, 23799881392),(7, -4708081362816)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5270263587197,0,39977585458555,[(7, 23799881392)],[23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,6447283927901,0,45862687162075,[(23, -5885101703520),(15, 29749851740)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,6441333957553,0,45826987339987,[(31, 35699822088)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,5025541361693,0,42800626790712,[(23, 1223611127520)],[87,95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6202561702397,0,49862748834936,[(87, -7062122044224),(31, 1468333353024)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨15,6196611732049,0,49821099042500,[(95, 41649792436),(63, 1713055578528)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨16,492927411612,0,4188141518400,[(63, 41638845821587)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,248205186108,0,2233846674972,[(191, 1957777804032),(127, 47587252367528)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨18,6216928652837,0,49920651744720,[(9, 744615558324)],[265,267,269,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6210978682489,0,49896851863328,[(265, 23799881392),(11, 992820744432)],[267,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,6210978682489,0,49896851863328,[(265, 23799881392),(13, 992820744432)],[269,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6205028712141,0,49867102011588,[(269, 29749851740),(267, 29749851740),(15, 1241025930540)],[271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6199078741793,0,49831402189500,[(271, 35699822088),(31, 1489231116648)],[287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,6193128771445,0,49789752397064,[(287, 41649792436),(63, 1737436302756)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,5954356516289,0,53583258676253,[(287, 1713055578528),(95, 1737436302756)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,5948406545941,0,53535658913469,[(351, 47599762784),(319, 1957777804032),(127, 1985641488864)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,244722225504,0,2202500029536,[(319, 47587252367528),(191, 1985641488864)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 2202500029536),(383, 53535658913469),(255, 2233846674972)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,265,267,269,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(27, 186, 1075315327797054),(26, 48, 3945480263589),(25, 102, -4547279813297382),(24, 40, -1793086890596892),(23, 37, -1708728873901411),(22, 26, -1201000223986566),(21, 15, -689601221709549),(20, 3, -136886296936329),(19, 4, -183222957717220),(18, 1, -45419745566991),(17, 36, -28126030059711),(16, 11, -69896039811040),(15, 25, -1169446855281223),(14, 14, -660950219890638),(13, 3, -127599478749765),(12, 11, -527923343848497),(11, 11, -528316041891465),(10, 3, -131270312132325),(9, 8, -379628423462500),(8, 2, -93475992739594),(7, 3, -140805474264917),(6, 1, -46164361125315),(5, 3, -131341711776501),(4, 1, -43798420503211),(3, 2, -87596841006422),(2, 1, -43810320443907),(1, 1, -43810320443907),(0, 1, -43816270414255)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,3,[]⟩,⟨255,0,[]⟩,⟨265,0,[]⟩,⟨267,0,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01336

namespace NOTTKernel.R01336
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01336

namespace NOTTKernel.R01336
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01336

namespace NOTTKernel.R01336
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01336

namespace NOTTKernel.R01336
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01336

namespace NOTTKernel.R01336
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01336

namespace NOTTKernel.R01336
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,9],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01336
