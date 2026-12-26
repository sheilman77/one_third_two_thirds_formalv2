import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04222
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,5,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021497740815,[],[[176280073595400000,4,3,4],[40721567169510000,7,4,5],[955730477450000000,1,6],[22932984646100000000,1,7],[1781545469943000000000,5,5,7],[26872176020000000,1,0],[26872176020000000,1,1],[26872176020000000,1,2],[26872176020000000,1,3],[26872176020000000,1,4],[26872176020000000,1,5]]⟩
def wire : List Int := (([8,2,-20300431366729,30,0,0,0,2404994817964,0,0,1,1,0,2530639493940,0,1,0,-125644675976,2,1,1,2402307600362,0,1,0,2687217602,3,2,1,5321632298280,0,2,2,-5838649395836,1,-5581985608680,5,2,1,2527952276338,0,1,1,5374435204,7,3,1,5447276974256] ++ ([0,2,5,-8757974093754,3,-376934027928,9,2,1,636819646807,0,1,1,3787639694266,11,3,1,3427812451147,0,2,9,-8372978413020,3,5681459541399,13,3,1,634132429205,0,2,9,8061652806,5,5681459541399,15,4,1,3553457127123,0,3,13,-11677298791672,11,-502578703904,7,7575279388532,23,4] ++ [1,1994767330082,0,1,7,13810038576696,31,5,1,100947482949,0,2,23,9469099235665,15,17262548220870,35,3,1,5828010857743,0,1,3,-1519135678389,39,4,1,5953655533719,0,2,35,-502578703904,7,-2025514237852,43,4,1,3934191010610,0,2,35,7575279388532,11,-2025514237852,47,5,1,4059835686586])) ++ (([0,3,43,-628223379880,39,9469099235665,15,-2531892797315,55,5,1,2501145889545,0,2,39,17262548220870,23,-2531892797315,63,6,1,607326042412,0,3,55,11362919082798,47,20715057865044,31,-3038271356778,69,3,1,2432379228593,0,1,5,286719143235,71,4,1,5351703926511,0,2,69,-11677298791672,7,382292190980] ++ [77,4,1,538559381460,0,2,69,7575279388532,13,382292190980,79,5,1,3457884079378,0,3,77,-14596623489590,71,9469099235665,15,477865238725,87,5,1,1899194282337,0,2,71,17262548220870,23,477865238725,95,6,1,5374435204,0,3,87,11362919082798,79,20715057865044,31,573438286470,103,5,1,5858082485974]) ++ ([0,2,71,-2531892797315,39,477865238725,111,6,1,3964262638841,0,3,103,11362919082798,79,-3038271356778,47,573438286470,119,6,1,2405572841800,0,3,103,20715057865044,87,-3038271356778,55,573438286470,127,7,1,511752994667,0,4,119,13256738929931,111,24167567509218,95,-3544649916241,63,669011334215,191,7,1,95573047745] ++ [0,1,63,3582270962669,255,8,1,0,0,2,191,764584381960,127,4094023957336])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,191,255],30,255,-20300431366729,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2404994817964,0,10378118427859,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,191,255]⟩] (HAppend.hAppend [⟨1,2530639493940,0,10503763103835,[(0, -125644675976)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,191,255]⟩] [⟨2,2402307600362,0,17725591990094,[(0, 2687217602)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5321632298280,0,23564241385930,[(2, -5838649395836),(1, -5581985608680)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2527952276338,0,12389521298162,[(1, 5374435204)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5447276974256,0,24401950139926,[(5, -8757974093754),(3, -376934027928)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,636819646807,0,6716123409569,[(1, 3787639694266)],[9,11,13,15,31,43,47,63,77,79,95,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3427812451147,0,17882781844531,[(9, -8372978413020),(3, 5681459541399)],[11,15,31,43,47,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,634132429205,0,6708061756763,[(9, 8061652806),(5, 5681459541399)],[13,15,31,47,63,77,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3553457127123,0,18385360548435,[(13, -11677298791672),(11, -502578703904),(7, 7575279388532)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1994767330082,0,10591911563230,[(7, 13810038576696)],[23,31,55,63,87,95,119,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,100947482949,0,1122812327565,[(23, 9469099235665),(15, 17262548220870)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,5828010857743,0,32008969218325,[(3, -1519135678389)],[35,39,43,47,55,63,103,111,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,5953655533719,0,32972322648297,[(35, -502578703904),(7, -2025514237852)],[39,47,55,63,103,111,119,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3934191010610,0,24433689829793,[(35, 7575279388532),(11, -2025514237852)],[43,47,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4059835686586,0,25061913209673,[(43, -628223379880),(39, 9469099235665),(15, -2531892797315)],[47,63,111,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2501145889545,0,15709774427427,[(39, 17262548220870),(23, -2531892797315)],[55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,607326042412,0,4346855344629,[(55, 11362919082798),(47, 20715057865044),(31, -3038271356778)],[63,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,2432379228593,0,14243087805081,[(5, 286719143235)],[69,71,77,79,87,95,103,111,119,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5351703926511,0,29174841344763,[(69, -11677298791672),(7, 382292190980)],[71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,538559381460,0,6667808416549,[(69, 7575279388532),(13, 382292190980)],[77,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,3457884079378,0,21264431906139,[(77, -14596623489590),(71, 9469099235665),(15, 477865238725)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1899194282337,0,11912293123893,[(71, 17262548220870),(23, 477865238725)],[87,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,5374435204,0,549374041095,[(87, 11362919082798),(79, 20715057865044),(31, 573438286470)],[95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5858082485974,0,38065820752311,[(71, -2531892797315),(39, 477865238725)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,3964262638841,0,28261591466554,[(103, 11362919082798),(79, -3038271356778),(47, 573438286470)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,2405572841800,0,17350762887267,[(103, 20715057865044),(87, -3038271356778),(55, 573438286470)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,511752994667,0,4094023957336,[(119, 13256738929931),(111, 24167567509218),(95, -3544649916241),(63, 669011334215)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,95573047745,0,764584381960,[(63, 3582270962669)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(191, 764584381960),(127, 4094023957336)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,191]⟩
def initial : Sparse.Cells := [(29, 173, 352086695882015),(28, 37, -12558985292457),(27, 136, -220431199155744),(26, 24, -284241691079419),(25, 42, -950848648749842),(24, 9, -264821074260041),(23, 33, -81217390250775),(22, 7, -82904498260173),(21, 15, -339371752827939),(20, 3, -43163735455509),(19, 4, -112741403636457),(18, 1, -20133982464266),(17, 37, -145103010911210),(16, 8, -106271246138915),(15, 18, -413669912211834),(14, 5, -111901661364627),(13, 5, -144341425627949),(12, 2, -55182726553126),(11, 11, -55515261869079),(10, 3, -40646883223371),(9, 8, -181376062119663),(8, 2, -31369616761735),(7, 3, -65792950875009),(6, 1, -16638436348439),(5, 3, -82076998953459),(4, 1, -20420701607501),(3, 2, -52144455196348),(2, 1, -20297744149127),(1, 1, -20426076042705),(0, 1, -20300431366729)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,16,[]⟩,⟨7,6,[]⟩,⟨9,30,[]⟩,⟨11,7,[]⟩,⟨13,13,[]⟩]
def batchB007 : List Choice := [⟨15,6,[]⟩,⟨23,7,[]⟩,⟨31,8,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,2,[]⟩,⟨71,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R04222

namespace NOTTKernel.R04222
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04222

namespace NOTTKernel.R04222
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04222

namespace NOTTKernel.R04222
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04222

namespace NOTTKernel.R04222
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04222

namespace NOTTKernel.R04222
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04222

namespace NOTTKernel.R04222
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R04222

namespace NOTTKernel.R04222
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,5,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04222
