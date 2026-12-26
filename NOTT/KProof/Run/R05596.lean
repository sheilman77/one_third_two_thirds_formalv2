import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,2,119],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10072288461103,[],[[29115626207550000,7,4,5],[30770177543920000,7,5,6],[15475449348340000000,1,7],[1538508877196000000000,5,6,7],[934401870460000,13,3,5,6],[90360576380000000,1,0],[90360576380000000,1,1],[90360576380000000,1,2],[90360576380000000,1,3],[90360576380000000,1,4],[90360576380000000,1,5],[90360576380000000,1,6]]⟩
def wire : List Int := (([8,2,-11553873138287,29,0,0,0,1610797338298,0,0,1,1,0,1601761280660,0,1,0,9036057638,2,1,1,3905062920711,0,1,0,-2294265582413,3,2,1,3896026863073,0,2,2,18072115276,1,-4588531164826,5,2,1,1592725223022,0,1,1,18072115276,7,3,1,4610659694824] ++ ([0,2,5,-9053803415406,3,-2143898495253,9,2,1,658323352562,0,1,1,1886875856196,11,3,1,2952588934975,0,2,9,-6882796747239,3,2830313784294,13,3,1,649287294924,0,2,9,27108172914,5,2830313784294,15,4,1,3667221766726,0,3,13,-12071737887208,11,-2858531327004,7,3773751712392,23,4] ++ [1,966392127043,0,1,7,14577070271124,31,5,1,22954198945,0,2,23,4717189640490,15,18221337838905,39,4,1,4605777611155,0,1,7,19528334676,47,5,1,3662339683057,0,2,39,4717189640490,15,24410418345,55,5,1,961510043374,0,2,39,18221337838905,23,24410418345,63,6,1,18072115276])) ++ (([0,3,55,5660627568588,47,21865605406686,31,29292502014,66,2,1,3896026863073,0,1,2,18072115276,67,3,1,3886990805435,0,2,66,27108172914,3,27108172914,71,4,1,4601623637186,0,2,67,-2858531327004,7,36144230552,75,4,1,2943552877337,0,2,67,3773751712392,11,36144230552,79,5] ++ [1,3658185709088,0,3,75,-3573164158755,71,4717189640490,15,45180288190,87,5,1,957356069405,0,2,71,18221337838905,23,45180288190,95,6,1,13918141307,0,3,87,5660627568588,79,21865605406686,31,54216345828,103,5,1,4596741553517,0,2,71,24410418345,39,45180288190,111,6,1,3653303625419,0,3]) ++ ([103,5660627568588,79,29292502014,47,54216345828,119,6,1,952473985736,0,3,103,21865605406686,87,29292502014,55,54216345828,127,7,1,9036057638,0,4,119,6604065496686,111,25509872974467,95,34174585683,63,63252403466,247,7,1,943437928098,0,1,119,63252403466,255,8,1,0,0,2,247,7547503424784] ++ [127,72288461104])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,247,255],29,255,-11553873138287,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1610797338298,0,8233299431060,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend [⟨1,1601761280660,0,8224263373422,[(0, 9036057638)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,247,255]⟩] [⟨2,3905062920711,0,17329112924252,[(0, -2294265582413)],[2,3,7,11,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend [⟨3,3896026863073,0,17311040808976,[(2, 18072115276),(1, -4588531164826)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1592725223022,0,9140593128606,[(1, 18072115276)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4610659694824,0,19454939304229,[(5, -9053803415406),(3, -2143898495253)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,658323352562,0,6337387517226,[(1, 1886875856196)],[9,11,13,15,31,47,63,75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2952588934975,0,15523485904516,[(9, -6882796747239),(3, 2830313784294)],[11,15,31,47,63,75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,649287294924,0,6310279344312,[(9, 27108172914),(5, 2830313784294)],[13,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3667221766726,0,18382017231520,[(13, -12071737887208),(11, -2858531327004),(7, 3773751712392)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,966392127043,0,4877869033105,[(7, 14577070271124)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,22954198945,0,160679392615,[(23, 4717189640490),(15, 18221337838905)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4605777611155,0,24017506272063,[(7, 19528334676)],[39,47,55,63,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3662339683057,0,22001146271256,[(39, 4717189640490),(15, 24410418345)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,961510043374,0,5796168433158,[(39, 18221337838905),(23, 24410418345)],[55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,18072115276,0,135540864570,[(55, 5660627568588),(47, 21865605406686),(31, 29292502014)],[63,127,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨16,3896026863073,0,21157005300190,[(2, 18072115276)],[66,67,71,75,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend [⟨17,3886990805435,0,21129897127276,[(66, 27108172914),(3, 27108172914)],[67,71,75,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4601623637186,0,23988428454280,[(67, -2858531327004),(7, 36144230552)],[71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,2943552877337,0,18398904294718,[(67, 3773751712392),(11, 36144230552)],[75,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,3658185709088,0,21972068453473,[(75, -3573164158755),(71, 4717189640490),(15, 45180288190)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,957356069405,0,5767090615375,[(71, 18221337838905),(23, 45180288190)],[87,95,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,13918141307,0,106463046787,[(87, 5660627568588),(79, 21865605406686),(31, 54216345828)],[95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,4596741553517,0,28541959364476,[(71, 24410418345),(39, 45180288190)],[103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,3653303625419,0,25582161435571,[(103, 5660627568588),(79, 29292502014),(47, 54216345828)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,952473985736,0,6676353957790,[(103, 21865605406686),(87, 29292502014),(55, 54216345828)],[119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,9036057638,0,72288461104,[(119, 6604065496686),(111, 25509872974467),(95, 34174585683),(63, 63252403466)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 119 (default : Site)) [⟨27,943437928098,0,7547503424784,[(119, 63252403466)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(247, 7547503424784),(127, 72288461104)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,247]⟩
def initial : Sparse.Cells := [(28, 156, 1099482500328156),(27, 24, 17610366828664),(26, 132, 891189974438948),(25, 24, 16092309145480),(24, 40, -593513401550940),(23, 9, -161502350292637),(22, 40, 185315092049028),(21, 9, -8648159959933),(20, 20, -308312081943000),(19, 6, -73126054362752),(18, 6, -107011138449121),(17, 3, -43712176937581),(16, 1, -13830066605424),(15, 28, 101265433171868),(14, 6, -11136559855218),(13, 11, -175826847276983),(12, 3, -54773215218156),(11, 11, 13421197896841),(10, 3, -11100589408812),(9, 8, -135400484327057),(8, 2, -18327304232618),(7, 3, -40843565254003),(6, 1, -9657961224453),(5, 3, -54831800222184),(4, 1, -11526764965373),(3, 2, -29963434850899),(2, 1, -13848138720700),(1, 1, -11544837080649),(0, 1, -11553873138287)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05596

namespace NOTTKernel.R05596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05596

namespace NOTTKernel.R05596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05596

namespace NOTTKernel.R05596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05596

namespace NOTTKernel.R05596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05596

namespace NOTTKernel.R05596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05596

namespace NOTTKernel.R05596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,2,119],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05596
