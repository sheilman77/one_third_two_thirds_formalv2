import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨324000000000,3240436291465752,[1,1,1,2,1,3,3,3,6,3,6,6,18,3,9,9,36],[[120262393721761200000,0,3,4],[13288994506267200000,0,5,6],[949439950437600000,2,1,2],[1203247210738680000000,1,6],[19613721388773600000,31],[623273522040000000,1,0],[623273522040000000,1,1],[623273522040000000,1,2],[623273522040000000,1,3],[623273522040000000,1,4],[623273522040000000,1,5],[1,34,3,1,882617462494812000000000],[1,34,5,1,1765234924989624000000000]]⟩
def wire : List Int := (([7,7,-4327753161396,17,0,0,0,372526806133,0,0,1,1,0,372334437762,0,1,0,192368371,2,1,0,313727033414,0,1,0,58799772719,3,2,1,313534665043,-2724127970663,2,2,384736742,1,117599545438,5,2,1,430749473739,-5448255941326,1,1,-116830071954,7,3,1,371949701020] ++ [0,2,5,176399318157,3,-175245107931,15,4,1,371757332649,0,1,7,769473484,23,4,1,371757332649,0,1,7,3712571748847,31,5,1,371564964278,0,2,23,961841855,15,961841855,39,4,1,371757332649,0,1,7,769473484,47,5,1,371564964278,0,2,39,961841855]) ++ ([15,961841855,55,5,1,371564964278,0,2,39,3712764117218,23,961841855,63,6,1,371372595907,0,3,55,1154210226,47,1154210226,31,1154210226,87,5,1,384736742,0,1,23,2267017130963,95,6,1,192368371,0,2,87,1154210226,31,2638389726870,119,6,1,192368371,0,2] ++ [87,1154210226,55,2228235575442,127,7,1,0,0,3,119,1346578597,95,1346578597,63,2599608171349]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,87,95,119,127],17,127,-4327753161396,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,372526806133,0,2486433098444,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend [⟨1,372334437762,0,2544848134421,[(0, 192368371)],[1,3,5,7,15,23,31,39,47,55,63,87,95,119,127]⟩] [⟨2,313727033414,0,2427633325725,[(0, 58799772719)],[2,3,7,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,313534665043,-2724127970663,2427248588983,[(2, 384736742),(1, 117599545438)],[3,7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,430749473739,-5448255941326,2778893015071,[(1, -116830071954)],[5,7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,371949701020,0,2602493696914,[(5, 176399318157),(3, -175245107931)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,371757332649,0,2601724223430,[(7, 769473484)],[15,31,47,63,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,371757332649,0,2230543995894,[(7, 3712571748847)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,371564964278,0,2600762381575,[(23, 961841855),(15, 961841855)],[31,63,95,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,371757332649,0,2601724223430,[(7, 769473484)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,371564964278,0,2600762381575,[(39, 961841855),(15, 961841855)],[47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,371564964278,0,2229582154039,[(39, 3712764117218),(23, 961841855)],[55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,371372595907,0,2599608171349,[(55, 1154210226),(47, 1154210226),(31, 1154210226)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,384736742,0,2500788823,[(23, 2267017130963)],[87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,192368371,0,1346578597,[(87, 1154210226),(31, 2638389726870)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨15,192368371,0,1346578597,[(87, 1154210226),(55, 2228235575442)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,0,0,0,[(119, 1346578597),(95, 1346578597),(63, 2599608171349)],[127]⟩])))))).toArray,[3,5,7,15,23,31,39,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(16, 36, 21622412107416),(15, 9, 14301809280354),(14, 9, 5627327362833),(13, 3, 4841754977224),(12, 18, -45123910034799),(11, 6, -3912821780200),(10, 6, -26183635432378),(9, 3, -13094703241754),(8, 6, -15048228606289),(7, 3, -1959296415665),(6, 3, -13094703241754),(5, 3, -13097011662206),(4, 1, -9892646806305),(3, 2, -13926785840848),(2, 1, -4268953388677),(1, 1, -4327560793025),(0, 1, -4327753161396)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,58,[1,22,23,40,41,47]⟩]
def batchB001 : List Choice := [⟨5,78,[1,2,23,24,41,42,60,61,67]⟩,⟨7,8,[]⟩]
def batchB003 : List Choice := [⟨15,10,[1,7]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R10168

namespace NOTTKernel.R10168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10168

namespace NOTTKernel.R10168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10168

namespace NOTTKernel.R10168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10168

namespace NOTTKernel.R10168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10168

namespace NOTTKernel.R10168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10168

namespace NOTTKernel.R10168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10168

namespace NOTTKernel.R10168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R10168

namespace NOTTKernel.R10168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10168
