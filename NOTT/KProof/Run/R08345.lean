import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08345
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,23,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004848673801,[],[[647214024100000000,0,3,4],[214575610028400000,0,4,5],[6126376424880000,7,4,5],[1574344579660000000,1,6],[6132437267130000000,1,7],[6060842250000000,1,0],[6060842250000000,1,1],[6060842250000000,1,2],[6060842250000000,1,3],[6060842250000000,1,4],[6060842250000000,1,5]]⟩
def wire : List Int := (([8,7,-9745478555127,25,0,0,0,774314690028,0,0,1,1,0,773708605803,0,1,0,606084225,2,1,0,773708605803,0,1,0,606084225,3,2,1,773102521578,0,2,2,1212168450,1,1212168450,5,2,1,925373607619,0,1,1,-303330003632,7,3,1,924767523394] ++ ([0,2,5,1818252675,3,-454995005448,11,3,1,772496437353,0,1,3,1818252675,15,4,1,924161439169,0,2,11,-606660007264,7,2424336900,21,3,1,159858794866,0,1,5,8768684679259,23,4,1,159252710641,0,2,21,2424336900,7,9534199492012,31,5,1,158646626416,0,2] ++ [23,3030421125,15,3827574063765,37,3,1,1537405165882,0,1,5,309661425495,39,4,1,1536799081657,0,2,37,2424336900,7,-302370132768,47,5,1,1536192997432,0,2,39,3030421125,15,-914401691031,53,4,1,771890353129,0,2,37,9534199492012,21,-2448126233052,55,5,1,771284268904,0,3])) ++ ([53,3030421125,39,10299714304765,23,-3060157791315,63,6,1,770678184679,0,3,55,3636505350,47,4593088876518,31,-3672189349578,87,5,1,1818252675,0,1,23,787172289830,95,6,1,1212168450,0,2,87,3636505350,31,944606747796,119,6,1,613849810938,0,2,87,-3672189349578,55,944606747796,127,7] ++ ([1,613243726713,0,3,119,4242589575,95,-4284220907841,63,1102041205762,183,6,1,158040542191,0,1,55,3679462360278,191,7,1,157434457966,0,2,183,4242589575,63,4292706086991,247,7,1,606084225,0,2,183,1102041205762,119,4292706086991,255,8,1,0,0,3,247,4848673800,191,1259475663728] ++ [127,4905949813704])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,183,191,247,255],25,255,-9745478555127,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,774314690028,0,4790886215510,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,183,191,247,255]⟩] [⟨1,773708605803,0,4790280131285,[(0, 606084225)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,183,191,247,255]⟩]) (HAppend.hAppend [⟨2,773708605803,0,4790280131285,[(0, 606084225)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend [⟨3,773102521578,0,4789067962835,[(2, 1212168450),(1, 1212168450)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,925373607619,0,5398152306999,[(1, -303330003632)],[5,7,15,21,23,31,37,39,47,53,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,924767523394,0,5396334054324,[(5, 1818252675),(3, -454995005448)],[7,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,772496437353,0,4787249710160,[(3, 1818252675)],[11,15,31,47,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,924161439169,0,5393909717424,[(11, -606660007264),(7, 2424336900)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,159858794866,0,1414962037943,[(5, 8768684679259)],[21,23,31,53,55,63,87,95,119,127,183,191,247,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,159252710641,0,1412537701043,[(21, 2424336900),(7, 9534199492012)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,158646626416,0,1566335653659,[(23, 3030421125),(15, 3827574063765)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,1537405165882,0,10150725385262,[(5, 309661425495)],[37,39,47,53,55,63,119,127,183,191,247,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,1536799081657,0,10148301048362,[(37, 2424336900),(7, -302370132768)],[39,47,55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,1536192997432,0,10145270627237,[(39, 3030421125),(15, -914401691031)],[47,63,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,771890353129,0,4789382660965,[(37, 9534199492012),(21, -2448126233052)],[53,55,63,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,771284268904,0,4786352239840,[(53, 3030421125),(39, 10299714304765),(23, -3060157791315)],[55,63,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,770678184679,0,5552181750719,[(55, 3636505350),(47, 4593088876518),(31, -3672189349578)],[63,127,191,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨17,1818252675,0,625365411213,[(23, 787172289830)],[87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,1212168450,0,621728905863,[(87, 3636505350),(31, 944606747796)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨19,613849810938,0,4297554760791,[(87, -3672189349578),(55, 944606747796)],[119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,613243726713,0,4905949813704,[(119, 4242589575),(95, -4284220907841),(63, 1102041205762)],[127,255]⟩] (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨21,158040542191,0,1106889879562,[(55, 3679462360278)],[183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,157434457966,0,1259475663728,[(183, 4242589575),(63, 4292706086991)],[191,255]⟩] (List.replicate 55 (default : Site)))) (HAppend.hAppend [⟨23,606084225,0,4848673800,[(183, 1102041205762),(119, 4292706086991)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,0,0,0,[(247, 4848673800),(191, 1259475663728),(127, 4905949813704)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,183,191,247]⟩
def initial : Sparse.Cells := [(24, 117, 158839945356173),(23, 24, 64355109382436),(22, 38, -4870198602082),(21, 10, 17621813145376),(20, 55, -218448648570765),(19, 14, -24385001038434),(18, 13, -26555117666828),(17, 4, 30499339322),(16, 28, -142730208078956),(15, 10, -19172810457404),(14, 2, -3931985585354),(13, 9, -96780234659798),(12, 4, -41086921948102),(11, 1, -9738541049039),(10, 9, -35101623757714),(9, 4, -3118189819998),(8, 1, -1279517795275),(7, 5, -51133425941041),(6, 2, -19483684099554),(5, 3, -30443694837659),(4, 1, -10048202474534),(3, 2, -19487320604904),(2, 1, -9744872470902),(1, 1, -9744872470902),(0, 1, -9745478555127)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,67,[]⟩]
def batchB001 : List Choice := [⟨5,37,[]⟩,⟨7,31,[]⟩]
def batchB003 : List Choice := [⟨11,29,[]⟩,⟨15,13,[]⟩,⟨21,7,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R08345

namespace NOTTKernel.R08345
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08345

namespace NOTTKernel.R08345
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08345

namespace NOTTKernel.R08345
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08345

namespace NOTTKernel.R08345
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08345

namespace NOTTKernel.R08345
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08345

namespace NOTTKernel.R08345
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08345

namespace NOTTKernel.R08345
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R08345

namespace NOTTKernel.R08345
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,23,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08345
