import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09360
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,15,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040387578786,[],[[282002616532700000,4,6,7],[2076196871789000000000,5,7,8],[2283750797557000,28,5,7,5],[28200261653270000000,32,8,100,997,9970,5],[44875087540000000,1,0],[44875087540000000,1,1],[44875087540000000,1,2],[44875087540000000,1,3],[44875087540000000,1,4],[44875087540000000,1,5],[44875087540000000,1,6],[44875087540000000,1,7],[44875087540000000,1,8]]⟩
def wire : List Int := (([9,7,-24159411365388,25,0,0,0,2860413744111,0,0,1,1,0,2855926235357,0,1,0,4487508754,2,1,0,2855926235357,0,1,0,4487508754,3,2,1,2851438726603,0,2,2,8975017508,1,8975017508,5,2,1,2851438726603,0,1,1,8975017508,7,3,1,2846951217849] ++ [0,2,5,13462526262,3,13462526262,11,3,1,2846951217849,0,1,3,13462526262,15,4,1,5123958485720,0,2,11,-9108029071484,7,-9108029071484,21,3,1,3052249122685,0,1,5,-602431188246,23,4,1,3047761613931,0,2,21,17950035016,7,-803241584328,31,5,1,5324768881802,0,2]) ++ ([23,-11385036339355,15,-1004051980410,47,5,1,2835720179409,0,1,15,11441191531555,63,6,1,3036530575491,0,2,47,-1204862376492,31,13729429837866,85,4,1,22437543769,0,1,21,12119246315664,87,5,1,17950035015,0,2,85,22437543770,23,15149057894580,95,6,1,2294957302886,0,2,87,-13662043607226] ++ ([31,18178869473496,127,7,1,6718996575,0,2,95,16017668144177,63,21208681052412,143,5,1,5865556291437,0,1,15,-3707989028585,159,6,1,6066366687519,0,2,143,-1204862376492,31,-4449586834302,175,6,1,3577317985126,0,2,143,13729429837866,47,-4449586834302,191,7,1,3778128381208,0,3,175,-1405672772574] ++ [159,16017668144177,63,-5191184640019,223,7,1,3036555108603,0,2,159,21208681052412,95,-5191184640019,255,8,1,748316802292,0,3,223,18305906450488,191,24238492631328,127,-5932782445736,447,8,1,3029811578916,0,1,191,5986534418336,511,9,1,0,0,2,447,27268304210244,255,6734851220628])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,447,511],25,511,-24159411365388,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2860413744111,0,14710408509293,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,447,511]⟩] [⟨1,2855926235357,0,14705921000539,[(0, 4487508754)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,2855926235357,0,17525947165865,[(0, 4487508754)],[2,3,7,11,15,23,31,47,63,87,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend [⟨3,2851438726603,0,17516972148357,[(2, 8975017508),(1, 8975017508)],[3,7,11,15,23,31,47,63,87,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2851438726603,0,14696945983031,[(1, 8975017508)],[5,7,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2846951217849,0,17503509622095,[(5, 13462526262),(3, 13462526262)],[7,15,23,31,47,63,87,95,127,143,159,175,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2846951217849,0,23139049910883,[(3, 13462526262)],[11,15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5123958485720,0,32247078982367,[(11, -9108029071484),(7, -9108029071484)],[15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,3052249122685,0,15299377171277,[(5, -602431188246)],[21,23,31,63,85,87,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3047761613931,0,18306751206423,[(21, 17950035016),(7, -803241584328)],[23,31,63,87,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,5324768881802,0,34998606392565,[(23, -11385036339355),(15, -1004051980410)],[31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,2835720179409,0,20805887450812,[(15, 11441191531555)],[47,63,127,175,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,3036530575491,0,22010749827304,[(47, -1204862376492),(31, 13729429837866)],[63,127,191,255,447,511]⟩] (List.replicate 21 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,22437543769,0,3180130855613,[(21, 12119246315664)],[85,87,95,127,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,17950035015,0,3157693311843,[(85, 22437543770),(23, 15149057894580)],[87,95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2294957302886,0,16819736919069,[(87, -13662043607226),(31, 18178869473496)],[95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,6718996575,0,802068774892,[(95, 16017668144177),(63, 21208681052412)],[127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,5865556291437,0,43297100917248,[(15, -3707989028585)],[143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,6066366687519,0,46249438723528,[(143, -1204862376492),(31, -4449586834302)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,3577317985126,0,29567671079382,[(143, 13729429837866),(47, -4449586834302)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,3778128381208,0,30973343851956,[(175, -1405672772574),(159, 16017668144177),(63, -5191184640019)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,3036555108603,0,25040757671116,[(159, 21208681052412),(95, -5191184640019)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,748316802292,0,6734851220628,[(223, 18305906450488),(191, 24238492631328),(127, -5932782445736)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨23,3029811578916,0,27268304210244,[(191, 5986534418336)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 27268304210244),(255, 6734851220628)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,447]⟩
def initial : Sparse.Cells := [(24, 132, 580322900115674),(23, 38, -737207946873328),(22, 94, -351740727739302),(21, 28, -595417828460841),(20, 38, -964696254770096),(19, 10, -247339926310810),(18, 14, -547113711320985),(17, 5, -184742522064665),(16, 28, -59136836631885),(15, 14, -272549066913358),(14, 5, -51548078273550),(13, 1, -12629133711708),(12, 14, -307756658470773),(11, 5, -108996619263965),(10, 9, -316300595865142),(9, 4, -99537613683932),(8, 1, -24748380027372),(7, 5, -166202576921740),(6, 2, -48264972625728),(5, 3, -72397458938592),(4, 1, -24145948839126),(3, 2, -48291897678252),(2, 1, -24154923856634),(1, 1, -24154923856634),(0, 1, -24159411365388)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,13,[]⟩,⟨5,27,[]⟩,⟨7,8,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,18,[]⟩,⟨23,6,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]
def batchB010 : List Choice := [⟨85,20,[]⟩,⟨87,6,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB010)⟩
end NOTTKernel.R09360

namespace NOTTKernel.R09360
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09360

namespace NOTTKernel.R09360
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09360

namespace NOTTKernel.R09360
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09360

namespace NOTTKernel.R09360
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09360

namespace NOTTKernel.R09360
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09360

namespace NOTTKernel.R09360
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB010)
end NOTTKernel.R09360

namespace NOTTKernel.R09360
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,15,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09360
