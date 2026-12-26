import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006833767311,[],[[295742236232800000,0,3,4],[626064977548700000,0,4,5],[267246356190000,7,0,1],[3489215340300000,7,2,3],[20314084626800000000,25,6,20,157],[9762524730000000,1,0],[9762524730000000,1,1],[9762524730000000,1,2],[9762524730000000,1,3],[9762524730000000,1,4],[9762524730000000,1,5],[9762524730000000,1,6]]⟩
def wire : List Int := (([7,4,-6176864440172,21,0,0,0,419757868029,0,0,1,1,1,472139019038,0,1,0,-52381151009,2,1,1,445506251175,0,1,0,-25748383146,3,2,1,497887402184,0,2,2,-104762302018,1,-51496766292,5,2,1,35516785252,0,1,1,873244467572,7,3,1,61265168398] ++ [0,2,5,-77245149438,3,1309866701358,9,2,1,820084300595,0,1,1,-695890563114,11,3,1,845832683741,0,2,9,-77245149438,3,-1043835844671,13,3,1,383462066809,0,2,9,1309866701358,5,-1043835844671,15,4,1,409210449955,0,3,13,-102993532584,11,1746488935144,7,-1391781126228,18,2]) ++ ([1,444529998702,0,1,2,2959374867274,19,3,1,496911149711,0,2,18,-157143453027,3,2960351119747,23,4,1,60288915925,0,2,19,1746488935144,7,2961327372220,27,4,1,844856431268,0,2,19,-1391781126228,11,3905009892,31,5,1,408234197482,0,3,27,2183111168930,23,-1739726407785,15,4881262365] ++ ([39,4,1,60288915925,0,1,7,6264554785379,47,5,1,408234197482,0,2,39,-1739726407785,15,6265531037852,55,5,1,59312663452,0,2,39,2962303624693,23,4881262365,63,6,1,407257945009,0,3,55,-2087671689342,47,5857514838,31,5857514838,111,6,1,976252473,0,1,47,2443547670054] ++ [127,7,1,0,0,2,111,6833767311,63,2850805615063])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,111,127],21,127,-6176864440172,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,419757868029,0,2213381433163,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,111,127]⟩] [⟨1,472139019038,0,2265762584172,[(0, -52381151009)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,111,127]⟩]) (HAppend.hAppend [⟨2,445506251175,0,2674867665378,[(0, -25748383146)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,111,127]⟩] [⟨3,497887402184,0,2779629967396,[(2, -104762302018),(1, -51496766292)],[3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,35516785252,0,1392518116600,[(1, 873244467572)],[5,7,13,15,23,31,39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,61265168398,0,1469763266038,[(5, -77245149438),(3, 1309866701358)],[7,15,23,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,820084300595,0,4068417561040,[(1, -695890563114)],[9,11,13,15,27,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,845832683741,0,4608033327410,[(9, -77245149438),(3, -1043835844671)],[11,15,27,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,383462066809,0,2758550859682,[(9, 1309866701358),(5, -1043835844671)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,409210449955,0,2861544392266,[(13, -102993532584),(11, 1746488935144),(7, -1391781126228)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,444529998702,0,2357360670203,[(2, 2959374867274)],[18,19,23,27,31,55,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,496911149711,0,2514504123230,[(18, -157143453027),(3, 2960351119747)],[19,23,27,31,55,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,60288915925,0,768015188086,[(19, 1746488935144),(7, 2961327372220)],[23,31,55,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,844856431268,0,5039774298831,[(19, -1391781126228),(11, 3905009892)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,408234197482,0,2856663129901,[(27, 2183111168930),(23, -1739726407785),(15, 4881262365)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,60288915925,0,710655029580,[(7, 6264554785379)],[39,47,55,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,408234197482,0,2450381437365,[(39, -1739726407785),(15, 6265531037852)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,59312663452,0,763133925721,[(39, 2962303624693),(23, 4881262365)],[55,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,407257945009,0,2850805615063,[(55, -2087671689342),(47, 5857514838),(31, 5857514838)],[63,127]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨19,976252473,0,6833767311,[(47, 2443547670054)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(111, 6833767311),(63, 2850805615063)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,111]⟩
def initial : Sparse.Cells := [(20, 51, 30668891141278),(19, 11, 26939356564391),(18, 40, -110377861466054),(17, 9, 962254367832),(16, 11, 60332193797),(15, 3, 3392034002997),(14, 20, -92792985783583),(13, 6, -35909595477278),(12, 6, -11345978083434),(11, 3, -10067796652386),(10, 1, -3243237956044),(9, 8, -48236770888661),(8, 2, -12015106421217),(7, 3, -21678170475884),(6, 1, -6925136154295),(5, 3, -15401630353140),(4, 1, -5356001123609),(3, 2, -12588117482809),(2, 1, -6202612823318),(1, 1, -6229245591181),(0, 1, -6176864440172)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,114,[]⟩]
def batchB001 : List Choice := [⟨2,55,[]⟩,⟨3,35,[]⟩]
def batchB003 : List Choice := [⟨5,48,[]⟩,⟨7,14,[]⟩,⟨9,26,[]⟩]
def batchB006 : List Choice := [⟨11,12,[]⟩,⟨13,10,[]⟩,⟨15,6,[]⟩,⟨18,16,[]⟩,⟨19,11,[]⟩,⟨23,10,[1]⟩,⟨27,3,[]⟩,⟨31,4,[1]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R00528

namespace NOTTKernel.R00528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00528

namespace NOTTKernel.R00528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00528

namespace NOTTKernel.R00528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00528

namespace NOTTKernel.R00528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 293539005166907282526363267623060133016595056806054562869200254568863182833378968773484274863569811145979989976919782193498253046747178391853812042054005227685506536354343443781749581756011523697455356965715663324547810857750633174776693527914024681656868883817530629406890962374948399580923111980128061987165341663346825817070792074788258735849479923124430818859897169444438184643260582439155493593921285377774693208546911754369748455703601222553598723452571244408964113752975083082779769207936234637529603955756006669712867446522876936541170794727589699668648296801071715294546342753302031854010388)] 12 82447198326324279713311236525094082561)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 293539005166907282526363267623060133016595056806054562869200254568863182833378968773484274863569811145979989976919782193498253046747178391853812042054005227685506536354343443781749581756011523697455356965715663324547810857750633174776693527914024681656868883817530629406890962374948399580923111980128061987165341663346825817070792074788258735849479923124430818859897169444438184643260582439155493593921285377774693208546911754369748455703601222553598723452571244408964113752975083082779769207936234637529603955756006669712867446522876936541170794727589699668648296801071715294546342753302031854010388)] 6 1117367894259300365)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 114 :=
  Sparse.segment view sB000P00000_1 96 [] [] 18 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00528

namespace NOTTKernel.R00528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00528

namespace NOTTKernel.R00528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00528

namespace NOTTKernel.R00528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00528

namespace NOTTKernel.R00528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00528

namespace NOTTKernel.R00528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB006))
end NOTTKernel.R00528

namespace NOTTKernel.R00528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00528
