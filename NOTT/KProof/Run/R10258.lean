import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,15,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024052501368,[],[[26678525732490000,7,5,6],[1923409685543000000000,5,6,8],[2277093634312000,13,4,6,7],[5505379243850000,32,7,20000,171607,9245,3],[15107682610095000000,32,8,200,1849,9245,3],[26725001520000000,1,0],[26725001520000000,1,1],[26725001520000000,1,2],[26725001520000000,1,3],[26725001520000000,1,4],[26725001520000000,1,5],[26725001520000000,1,6],[26725001520000000,1,7],[26725001520000000,1,8]]⟩
def wire : List Int := (([9,7,-25035723622530,25,0,0,0,3155696608263,0,0,1,1,0,3153024108111,0,1,0,2672500152,2,1,0,3153024108111,0,1,0,2672500152,3,2,1,3150351607959,0,2,2,5345000304,1,5345000304,5,2,1,3150351607959,0,1,1,5345000304,7,3,1,3147679107807] ++ ([0,2,5,8017500456,3,8017500456,15,4,1,5731511050280,0,1,7,-10335327769892,23,4,1,867912973343,0,1,7,9119064537856,31,5,1,3451744915816,0,2,23,-12919159712365,15,11398830672320,47,5,1,2397891219798,0,1,15,16668099152410,63,6,1,118125085334,0,2,47,13678596806784] ++ [31,20001718982892,79,5,1,6826965386603,0,1,15,-5477271681615,95,6,1,4547199252139,0,2,79,13678596806784,31,-6572726017938,111,6,1,3493345556121,0,2,79,20001718982892,47,-6572726017938,127,7,1,1213579421657,0,3,111,15958362941248,95,23335338813374,63,-7668180354261,143,5,1,5618730965251,0,1])) ++ ([15,563900425145,159,6,1,3338964830787,0,2,143,13678596806784,31,676680510174,175,6,1,2285111134769,0,2,143,20001718982892,47,676680510174,191,7,1,5345000305,0,3,175,15958362941248,159,23335338813374,63,789460595203,207,6,1,6714185301574,0,2,143,-6572726017938,79,676680510174,223,7,1,4434419167110] ++ ([0,3,207,15958362941248,159,-7668180354261,95,789460595203,239,7,1,3380565471092,0,3,207,23335338813374,175,-7668180354261,111,789460595203,255,8,1,1100799336628,0,4,239,18238129075712,223,26668958643856,191,-8763634690584,127,902240680232,383,8,1,112780085029,0,1,127,8806394693024,511,9,1,0,0,2] ++ [383,1015020765261,255,9907194029652])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,383,511],25,511,-25035723622530,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3155696608263,0,18150678743566,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,383,511]⟩] [⟨1,3153024108111,0,18148006243414,[(0, 2672500152)],[1,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,383,511]⟩]) (HAppend.hAppend [⟨2,3153024108111,0,18148006243414,[(0, 2672500152)],[2,3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,383,511]⟩] (HAppend.hAppend [⟨3,3150351607959,0,18142661243110,[(2, 5345000304),(1, 5345000304)],[3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3150351607959,0,18142661243110,[(1, 5345000304)],[5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3147679107807,0,18134643742654,[(5, 8017500456),(3, 8017500456)],[7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,383,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,5731511050280,0,32279715893465,[(7, -10335327769892)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,867912973343,0,9015579204798,[(7, 9119064537856)],[23,31,63,95,127,159,191,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,3451744915816,0,21934738917163,[(23, -12919159712365),(15, 11398830672320)],[31,63,95,127,159,191,223,255,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,2397891219798,0,15611616741055,[(15, 16668099152410)],[47,63,111,127,175,191,239,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,118125085334,0,1933019934271,[(47, 13678596806784),(31, 20001718982892)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6826965386603,0,45781497382425,[(15, -5477271681615)],[79,95,111,127,207,223,239,255,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,4547199252139,0,33156754271659,[(79, 13678596806784),(31, -6572726017938)],[95,127,223,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3493345556121,0,25779778399533,[(79, 20001718982892),(47, -6572726017938)],[111,127,239,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,1213579421657,0,9821415458285,[(111, 15958362941248),(95, 23335338813374),(63, -7668180354261)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5618730965251,0,37103641263208,[(15, 563900425145)],[143,159,175,191,207,223,239,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,3338964830787,0,24478898152442,[(143, 13678596806784),(31, 676680510174)],[159,191,223,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,2285111134769,0,17101922280316,[(143, 20001718982892),(47, 676680510174)],[175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,5345000305,0,1143559339068,[(175, 15958362941248),(159, 23335338813374),(63, 789460595203)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,6714185301574,0,51480661918738,[(143, -6572726017938),(79, 676680510174)],[207,223,239,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,4434419167110,0,36576152673508,[(207, 15958362941248),(159, -7668180354261),(95, 789460595203)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,3380565471092,0,28145323105364,[(207, 23335338813374),(175, -7668180354261),(111, 789460595203)],[239,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,1100799336628,0,9907194029652,[(239, 18238129075712),(223, 26668958643856),(191, -8763634690584),(127, 902240680232)],[255,511]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend [⟨23,112780085029,0,1015020765261,[(127, 8806394693024)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨24,0,0,0,[(383, 1015020765261),(255, 9907194029652)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,383]⟩
def initial : Sparse.Cells := [(24, 114, 292352442454881),(23, 24, -22730455027881),(22, 90, -600925063552182),(21, 18, -382488172494876),(20, 24, -707547370242048),(19, 6, -244558348641762),(18, 24, -56473467721713),(17, 6, -98398901137197),(16, 9, -217605382963650),(15, 3, -104373347899095),(14, 24, -234083927660457),(13, 6, -138270637041813),(12, 9, -279225338452602),(11, 3, -122496864219375),(10, 9, -53342555945547),(9, 3, -56060751717300),(8, 6, -158327908545951),(7, 3, -47701872251286),(6, 3, -106065049174530),(5, 3, -75059065864854),(4, 1, -25027706122074),(3, 2, -50055412244148),(2, 1, -25033051122378),(1, 1, -25033051122378),(0, 1, -25035723622530)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,8,[]⟩,⟨15,6,[]⟩,⟨23,12,[]⟩,⟨31,6,[]⟩,⟨47,6,[]⟩,⟨63,5,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10258

namespace NOTTKernel.R10258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10258

namespace NOTTKernel.R10258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10258

namespace NOTTKernel.R10258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10258

namespace NOTTKernel.R10258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10258

namespace NOTTKernel.R10258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10258

namespace NOTTKernel.R10258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,15,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10258
