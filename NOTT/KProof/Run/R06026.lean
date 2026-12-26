import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001589949097,[],[[493619392361300000,0,1,2],[139279886429600000,0,3,4],[136768483017700000,0,4,5],[198497623978000000,0,5,6],[318346142135000000,27,8688],[1987436370000000,1,0],[1987436370000000,1,1],[1987436370000000,1,2],[1987436370000000,1,3],[1987436370000000,1,4],[1987436370000000,1,5],[1987436370000000,1,6],[1987436370000000,1,7]]⟩
def wire : List Int := (([8,6,-6005876286943,22,0,0,0,319936091231,-1910076852810,0,1,1,0,319737347594,-1910076852810,1,0,198743637,2,1,1,319737347594,0,1,0,198743637,3,2,1,319538603957,0,2,2,397487274,1,397487274,5,2,1,319538603957,-1910076852810,1,1,4936591410887,7,3,1,319339860320] ++ [0,2,5,596230911,3,596230911,9,2,1,319538603957,-1910076852810,1,1,397487274,11,3,1,319339860320,0,2,9,596230911,3,596230911,13,3,1,319339860320,-1910076852810,2,9,4936790154524,5,596230911,15,4,1,319141116683,0,3,13,794974548,11,794974548,7,794974548,23,4]) ++ ([1,319141116683,0,1,7,1393593838844,31,5,1,318942373046,0,2,23,993718185,15,993718185,39,4,1,319141116683,0,1,7,1368479804725,47,5,1,318942373046,0,2,39,993718185,15,1368678548362,55,5,1,318942373046,0,2,39,1393792582481,23,993718185,63,6,1,318743629409] ++ ([0,3,55,1192461822,47,1192461822,31,1192461822,87,5,1,318942373046,0,1,23,1985969957965,95,6,1,318743629409,0,2,87,1192461822,31,1986168701602,119,6,1,318743629409,0,2,87,1192461822,55,1192461822,127,7,1,318544885772,0,3,119,1391205459,95,1391205459,63,1391205459] ++ [223,7,1,198743637,0,1,95,2229814200404,255,8,1,0,0,2,223,1589949096,127,2548359086176])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,223,255],22,255,-6005876286943,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,319936091231,-1910076852810,2553923908012,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] [⟨1,319737347594,-1910076852810,2553725164375,[(0, 198743637)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩]) (HAppend.hAppend [⟨2,319737347594,0,2553725164375,[(0, 198743637)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend [⟨3,319538603957,0,2553327677101,[(2, 397487274),(1, 397487274)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,319538603957,-1910076852810,2553327677101,[(1, 4936591410887)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,319339860320,0,2552731446190,[(5, 596230911),(3, 596230911)],[7,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,319538603957,-1910076852810,2553327677101,[(1, 397487274)],[9,11,13,15,31,47,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,319339860320,0,2552731446190,[(9, 596230911),(3, 596230911)],[11,15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,319339860320,-1910076852810,2552731446190,[(9, 4936790154524),(5, 596230911)],[13,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,319141116683,0,2551936471642,[(13, 794974548),(11, 794974548),(7, 794974548)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,319141116683,0,2551936471642,[(7, 1393593838844)],[23,31,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,318942373046,0,2550942753457,[(23, 993718185),(15, 993718185)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,319141116683,0,2551936471642,[(7, 1368479804725)],[39,47,55,63,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,318942373046,0,2550942753457,[(39, 993718185),(15, 1368678548362)],[47,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,318942373046,0,2550942753457,[(39, 1393792582481),(23, 993718185)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,318743629409,0,2549750291635,[(55, 1192461822),(47, 1192461822),(31, 1192461822)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,318942373046,0,2232596611322,[(23, 1985969957965)],[87,95,119,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,318743629409,0,2231404149500,[(87, 1192461822),(31, 1986168701602)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,318743629409,0,2549750291635,[(87, 1192461822),(55, 1192461822)],[119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,318544885772,0,2548359086176,[(119, 1391205459),(95, 1391205459),(63, 1391205459)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,198743637,0,1589949096,[(95, 2229814200404)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 1589949096),(127, 2548359086176)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,223]⟩
def initial : Sparse.Cells := [(21, 65, 11267581097763),(20, 14, 8020991578493),(19, 51, -126741983163050),(18, 9, -16613569275720),(17, 14, -23196407227163),(16, 3, -2939166161323),(15, 28, -87002958138576),(14, 6, -13685135270795),(13, 11, -31242537629869),(12, 3, -8972418137575),(11, 11, -42108674168928),(10, 3, -8897076035218),(9, 8, -33222529033745),(8, 2, -5957133508636),(7, 3, -18014051475363),(6, 1, -7915356908842),(5, 3, -13077857551750),(4, 1, -2979162985229),(3, 2, -12010560112064),(2, 1, -6005677543306),(1, 1, -7915754396116),(0, 1, -7915953139753)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,118,[]⟩]
def batchB001 : List Choice := [⟨3,56,[]⟩,⟨5,10,[]⟩,⟨7,14,[]⟩]
def batchB004 : List Choice := [⟨9,45,[]⟩,⟨11,16,[]⟩,⟨13,10,[]⟩,⟨15,6,[]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩,⟨39,2,[]⟩,⟨47,2,[]⟩]
def batchB012 : List Choice := [⟨55,2,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 batchB012))⟩
end NOTTKernel.R06026

namespace NOTTKernel.R06026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06026

namespace NOTTKernel.R06026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06026

namespace NOTTKernel.R06026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06026

namespace NOTTKernel.R06026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 17, 959233140591567040781184809720002393947657750251161995002133750167348739131005789008314583776050266461862146976720677031754901208719449520002636986375708196657514632362814503999845883792902518234395045981552810686880790600194717795051975784736856776272520768935066210871460544365177966043358786954929930842496744097887489696074025653702422829672965351237785771035580013128957033288613911082794514728298959180562653426438759387886460345622370856633968910405679567413212224164758308295224402223189156409288721917820329430535817998045932440865446296992166123013576295134659309589)] 11 81813550465121074656927472544651266)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 14, 38740714082318514615853974318458509786836088112856033656072927180844080665310114311109453723198104371722786530086855973425124014622199400260203558222510336248097675410881666483649762277864786796930201099296100954021203168481115981829553734536465566831039214189042465921313696345313120994527678649599522337121403461211937809714275474362977801748446641763872059366099758399422805909213014532805271598934552170032374032231912473305899704278076611469677465747121707639492240708679155733)] 1 63),(Sparse.frame 127 [(2251799813685248, 17, 959233140591567040781184809720002393947657750251161995002133750167348739131005789008314583776050266461862146976720677031754901208719449520002636986375708196657514632362814503999845883792902518234395045981552810686880790600194717795051975784736856776272520768935066210871460544365177966043358786954929930842496744097887489696074025653702422829672965351237785771035580013128957033288613911082794514728298959180562653426438759387886460345622370856633968910405679567413212224164758308295224402223189156409288721917820329430535817998045932440865446296992166123013576295134659309589)] 8 9524350807201242383677451)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 118 :=
  Sparse.segment view sB000P00000_1 96 [] [] 22 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06026

namespace NOTTKernel.R06026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06026

namespace NOTTKernel.R06026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06026

namespace NOTTKernel.R06026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06026

namespace NOTTKernel.R06026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06026

namespace NOTTKernel.R06026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 passB012))
end NOTTKernel.R06026

namespace NOTTKernel.R06026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06026
