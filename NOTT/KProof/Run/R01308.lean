import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,127],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002673610569,[],[[600518707929000000,0,3,4],[209774413573100000,0,5,6],[62453204776000000,4,1,2],[31813418430500000,2,5,6],[31813418430500000000,25,7,20,173],[3342013210000000,1,0],[3342013210000000,1,1],[3342013210000000,1,2],[3342013210000000,1,3],[3342013210000000,1,4],[3342013210000000,1,5],[3342013210000000,1,6],[3342013210000000,1,7]]⟩
def wire : List Int := (([8,4,-7557560618290,17,0,0,0,684407912253,0,0,1,1,1,729539644009,0,1,0,-45131731756,2,1,1,14075730096,0,1,0,670332182157,3,2,1,59207461852,0,2,2,-90263463512,1,1340664364314,5,2,1,1308271557372,0,1,1,-1157463826726,7,3,1,637939375215] ++ [0,2,5,2010996546471,3,-1736195740089,9,2,1,729205442688,0,1,1,668402642,11,3,1,58873260531,0,2,9,2010996546471,3,1002603963,13,3,1,1307937356051,0,2,9,-1736195740089,5,1002603963,15,4,1,637605173894,0,3,13,2681328728628,11,-2314927653452,7,1336805284,23,4]) ++ ([1,637605173894,0,1,7,6006523884574,31,5,1,637270972573,0,2,23,1671006605,15,1671006605,55,5,1,1002603963,0,1,23,3183012849655,63,6,1,668402642,0,2,55,2005207926,31,3819615419586,95,6,1,1273205139862,0,1,31,-1717860868003,127,7,1,636602569931,0,2] ++ [95,4456217989517,63,-4451539171023,255,8,1,0,0,1,127,5092820559448]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,255],17,255,-7557560618290,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,684407912253,0,2728711483772,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,255]⟩] (HAppend.hAppend [⟨1,729539644009,0,3489307129441,[(0, -45131731756)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,255]⟩] [⟨2,14075730096,0,2058379301615,[(0, 670332182157)],[2,3,7,11,15,23,31,55,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,59207461852,0,2148642765127,[(2, -90263463512),(1, 1340664364314)],[3,7,11,15,23,31,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1308271557372,0,6474901166371,[(1, -1157463826726)],[5,7,13,15,23,31,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,637939375215,0,4463904619900,[(5, 2010996546471),(3, -1736195740089)],[7,15,23,31,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,729205442688,0,4158636707635,[(1, 668402642)],[9,11,13,15,31,63,95,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,58873260531,0,2147640161164,[(9, 2010996546471),(3, 1002603963)],[11,15,31,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1307937356051,0,7143896543244,[(9, -1736195740089),(5, 1002603963)],[13,15,31,63,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,637605173894,0,4462567814616,[(13, 2681328728628),(11, -2314927653452),(7, 1336805284)],[15,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,637605173894,0,3826299446006,[(7, 6006523884574)],[23,31,55,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,637270972573,0,4460896808011,[(23, 1671006605),(15, 1671006605)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,1002603963,0,643286596351,[(23, 3183012849655)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,668402642,0,641281388425,[(55, 2005207926),(31, 3819615419586)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,1273205139862,0,9549038548965,[(31, -1717860868003)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,636602569931,0,5092820559448,[(95, 4456217989517),(63, -4451539171023)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,0,0,[(127, 5092820559448)],[255]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,55,63,95,127]⟩
def initial : Sparse.Cells := [(16, 25, 6473778992049),(15, 25, -120846734994151),(14, 11, -86284689239302),(13, 14, -21258895245214),(12, 3, 4107539206831),(11, 11, -67388219691269),(10, 3, -5441499342134),(9, 8, -61965101421790),(8, 2, -18097373260302),(7, 3, -18828542078384),(6, 1, -7602023947404),(5, 3, -23461070995856),(4, 1, -8760156176772),(3, 2, -13239519885377),(2, 1, -6887228436133),(1, 1, -7602692350046),(0, 1, -7557560618290)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,91,[]⟩]
def batchB001 : List Choice := [⟨2,102,[]⟩]
def batchB002 : List Choice := [⟨3,49,[]⟩,⟨5,15,[]⟩,⟨7,11,[]⟩]
def batchB005 : List Choice := [⟨9,55,[]⟩,⟨11,24,[]⟩,⟨13,13,[]⟩]
def batchB008 : List Choice := [⟨15,8,[]⟩,⟨23,2,[]⟩,⟨31,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB005 batchB008)))⟩
end NOTTKernel.R01308

namespace NOTTKernel.R01308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01308

namespace NOTTKernel.R01308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01308

namespace NOTTKernel.R01308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01308

namespace NOTTKernel.R01308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01308

namespace NOTTKernel.R01308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 12, 9601306421346182284573320017404426498857278333363482001665846382746563600062837290747174078967704763974043010512878836410434459795837633587795050051113794831241049531172521225788783183692416906551903465529014217558071896445862196676409765123588250225765093426300080375829249099566771671273724209915371909843837324510463011801302870942554937558522141997534181738784147895987470411203109381215512084930523152)] 9 19505869271979781353967196162)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 12, 9601306421346182284573320017404426498857278333363482001665846382746563600062837290747174078967704763974043010512878836410434459795837633587795050051113794831241049531172521225788783183692416906551903465529014217558071896445862196676409765123588250225765093426300080375829249099566771671273724209915371909843837324510463011801302870942554937558522141997534181738784147895987470411203109381215512084930523152)] 4 541396629527)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 102 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 6 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01308

namespace NOTTKernel.R01308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01308

namespace NOTTKernel.R01308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01308

namespace NOTTKernel.R01308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01308

namespace NOTTKernel.R01308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01308

namespace NOTTKernel.R01308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB005 passB008)))
end NOTTKernel.R01308

namespace NOTTKernel.R01308
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,127],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01308
