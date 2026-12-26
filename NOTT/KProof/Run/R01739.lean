import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,23,247],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021615128506,[],[[134571617695300000,3,3,4,3],[84072180276500000,4,5,6],[39067810101410000,7,6,7],[24260194238330000000,1,8],[1483163267254000000000,5,7,8],[24016809450000000,1,0],[24016809450000000,1,1],[24016809450000000,1,2],[24016809450000000,1,3],[24016809450000000,1,4],[24016809450000000,1,5],[24016809450000000,1,6],[24016809450000000,1,7]]⟩
def wire : List Int := (([9,5,-23023382977267,30,0,0,0,2445232871389,0,0,1,1,0,2567982794901,0,1,0,-122749923512,2,1,0,2442831190444,0,1,0,2401680945,3,2,0,2565581113956,0,2,2,-245499847024,1,4803361890,5,2,1,2565581113956,0,1,1,4803361890,7,3,1,2624383980253] ++ ([0,2,5,-176408598891,3,-176408598891,9,2,1,1094713332547,0,1,1,2946538924708,11,3,1,1092311651602,0,2,9,7205042835,3,4419808387062,13,3,1,1092311651602,0,2,9,7205042835,5,4419808387062,15,4,1,1151114517899,0,3,13,-235211465188,11,-235211465188,7,5893077849416,23,4] ++ [1,6483096710828,0,1,7,-15434850922300,31,5,1,5009827248474,0,2,23,7366347311770,15,-19293563652875,39,4,1,1720055949302,0,1,7,3617312123804,47,5,1,246786486948,0,2,39,7366347311770,15,4521640154755,55,5,1,5578768679877,0,2,39,-19293563652875,23,4521640154755,63,6,1,4105499217523])) ++ (([0,3,55,8839616774124,47,-23152276383450,31,5425968185706,87,5,1,2382400855196,0,1,23,20503479278160,95,6,1,909131392842,0,2,87,8839616774124,31,24604175133792,119,6,1,1478072824245,0,2,87,5425968185706,55,24604175133792,127,7,1,4803361891,0,3,119,10312886236478,95,6330296216657,63,28704870989424] ++ [151,5,1,7421149505516,0,1,23,-4690263973440,159,6,1,5947880043162,0,2,151,8839616774124,31,-5628316768128,183,6,1,6516821474565,0,2,151,5425968185706,55,-5628316768128,191,7,1,5043552012211,0,3,183,10312886236478,159,6330296216657,63,-6566369562816,215,6,1,3320453649884,0,2,151,24604175133792]) ++ ([87,-5628316768128,223,7,1,1847184187530,0,3,215,10312886236478,159,28704870989424,95,-6566369562816,247,7,1,2416125618933,0,3,215,6330296216657,183,28704870989424,119,-6566369562816,255,8,1,942856156579,0,4,247,11786155698832,223,7234624247608,191,32805566845056,127,-7504422357504,503,8,1,1473269462354,0,1,247,7542849252632] ++ [511,9,1,0,0,2,503,13259425161186,255,8485705409211])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,503,511],30,511,-23023382977267,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2445232871389,0,13651300391279,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,503,511]⟩] (HAppend.hAppend [⟨1,2567982794901,0,13774050314791,[(0, -122749923512)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,503,511]⟩] [⟨2,2442831190444,0,14994614887286,[(0, 2401680945)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,503,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2565581113956,0,15240114734310,[(2, -245499847024),(1, 4803361890)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,503,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2565581113956,0,15240114734310,[(1, 4803361890)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,503,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2624383980253,0,16948595661852,[(5, -176408598891),(3, -176408598891)],[7,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,503,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1094713332547,0,10827511390083,[(1, 2946538924708)],[9,11,13,15,31,47,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1092311651602,0,10820306347248,[(9, 7205042835),(3, 4419808387062)],[11,15,31,47,63,95,127,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1092311651602,0,10820306347248,[(9, 7205042835),(5, 4419808387062)],[13,15,31,47,63,95,127,159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1151114517899,0,11055517812436,[(13, -235211465188),(11, -235211465188),(7, 5893077849416)],[15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6483096710828,0,36654675320648,[(7, -15434850922300)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255,503,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5009827248474,0,31915754402156,[(23, 7366347311770),(15, -19293563652875)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1720055949302,0,13900224969451,[(7, 3617312123804)],[39,47,55,63,119,127,183,191,247,255,503,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,246786486948,0,6533877657681,[(39, 7366347311770),(15, 4521640154755)],[47,63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5578768679877,0,35898344421977,[(39, -19293563652875),(23, 4521640154755)],[55,63,119,127,183,191,247,255,503,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,4105499217523,0,29686154041131,[(55, 8839616774124),(47, -23152276383450),(31, 5425968185706)],[63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨16,2382400855196,0,16151196042488,[(23, 20503479278160)],[87,95,119,127,215,223,247,255,503,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,909131392842,0,7311579268364,[(87, 8839616774124),(31, 24604175133792)],[95,127,223,255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,1478072824245,0,11294169288185,[(87, 5425968185706),(55, 24604175133792)],[119,127,247,255,503,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4803361891,0,981283051707,[(119, 10312886236478),(95, 6330296216657),(63, 28704870989424)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,7421149505516,0,50637391027089,[(23, -4690263973440)],[151,159,183,191,215,223,247,255,503,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5947880043162,0,44425200646243,[(151, 8839616774124),(31, -5628316768128)],[159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,6516821474565,0,48976732097467,[(151, 5425968185706),(55, -5628316768128)],[183,191,247,255,503,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,5043552012211,0,41291272254267,[(183, 10312886236478),(159, 6330296216657),(63, -6566369562816)],[191,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,3320453649884,0,26033215893297,[(151, 24604175133792),(87, -5628316768128)],[215,223,247,255,503,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,1847184187530,0,15720329656819,[(215, 10312886236478),(159, 28704870989424),(95, -6566369562816)],[223,255,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,2416125618933,0,20271861108043,[(215, 6330296216657),(183, 28704870989424),(119, -6566369562816)],[247,255,503,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,942856156579,0,8485705409211,[(247, 11786155698832),(223, 7234624247608),(191, 32805566845056),(127, -7504422357504)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 247 (default : Site)) [⟨28,1473269462354,0,13259425161186,[(247, 7542849252632)],[503,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(503, 13259425161186),(255, 8485705409211)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,503]⟩
def initial : Sparse.Cells := [(29, 184, 417147699087276),(28, 24, -188907414553558),(27, 160, -1069883955701390),(26, 24, -369935796616726),(25, 34, -477900465743620),(24, 6, -128398616558242),(23, 51, -1846980290350898),(22, 9, -367870825682109),(21, 14, -564728413626339),(20, 3, -130453710705017),(19, 51, -194270733045938),(18, 9, -110894644515789),(17, 14, -156589772950419),(16, 3, -54872480950217),(15, 28, -911962826445102),(14, 6, -219925118925442),(13, 11, -151203949194934),(12, 3, -59226429646385),(11, 11, -398882068794286),(10, 3, -116382918784697),(9, 8, -150249682721899),(8, 2, -38913910085063),(7, 3, -57760582841347),(6, 1, -20199593976071),(5, 3, -70078366017797),(4, 1, -23141329538889),(3, 2, -46407810682235),(2, 1, -23020981296322),(1, 1, -23146132900779),(0, 1, -23023382977267)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,31,[]⟩,⟨7,20,[]⟩]
def batchB002 : List Choice := [⟨9,53,[]⟩,⟨11,14,[]⟩,⟨13,14,[]⟩,⟨15,10,[]⟩,⟨23,0,[]⟩]
def batchB007 : List Choice := [⟨31,6,[]⟩,⟨39,8,[]⟩,⟨47,3,[]⟩,⟨55,4,[]⟩,⟨63,2,[]⟩,⟨87,6,[]⟩,⟨95,4,[]⟩,⟨119,2,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩,⟨255,0,[]⟩,⟨503,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R01739

namespace NOTTKernel.R01739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01739

namespace NOTTKernel.R01739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01739

namespace NOTTKernel.R01739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01739

namespace NOTTKernel.R01739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01739

namespace NOTTKernel.R01739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01739

namespace NOTTKernel.R01739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01739

namespace NOTTKernel.R01739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R01739

namespace NOTTKernel.R01739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,23,247],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01739
