import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,1,37],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10111111111110,[],[[432687674399800000,0,4,5],[40153739395300000,4,3,4],[26357929310240000,7,4,5],[13337694813850000000,1,6],[1317896465512000000000,5,5,6],[158730158730000000,1,0],[158730158730000000,1,1],[158730158730000000,1,2],[158730158730000000,1,3],[158730158730000000,1,4],[158730158730000000,1,5]]⟩
def wire : List Int := (([7,3,-11473740811808,28,0,0,0,1429007576620,0,0,1,1,1,3415389281546,0,1,0,-1986381704926,2,1,1,1413134560747,0,1,0,15873015873,3,2,1,3399516265673,0,2,2,-3972763409852,1,31746031746,5,2,1,3399516265673,0,1,1,31746031746,7,3,1,3412875172080] ++ ([0,2,5,-40076719221,3,-40076719221,9,2,1,2968746949441,0,1,1,893284664210,11,3,1,2952873933568,0,2,9,47619047619,3,1339926996315,13,3,1,2952873933568,0,2,9,47619047619,5,1339926996315,15,4,1,2966232839975,0,3,13,-53435625628,11,-53435625628,7,1786569328420,23,4] ++ [1,478388363851,0,1,7,11737947232916,31,5,1,31746031746,0,2,23,2233211660525,15,14672434041145,33,2,1,3399516265673,0,1,1,4358622775744,35,3,1,3383643249800,0,2,33,47619047619,3,4374495791617,37,3,1,3383643249800,0,2,33,47619047619,5,4374495791617,39,4,1,3397002156207])) ++ ([0,3,37,-53435625628,35,-53435625628,7,4390368807490,41,3,1,2952873933568,0,2,33,1339926996315,9,4374495791617,43,4,1,2937000917695,0,3,41,63492063492,35,1786569328420,11,4390368807490,45,4,1,2937000917695,0,3,41,63492063492,37,1786569328420,13,4390368807490,47,5,1,2950359824102,0,4] ++ ([45,-66794532035,43,-66794532035,39,2233211660525,15,4406241823363,55,5,1,462515347978,0,2,39,14672434041145,23,79365079365,63,6,1,15873015873,0,3,55,2679853992630,47,17606920849374,31,95238095238,101,4,1,3367770233927,0,1,37,63492063492,103,5,1,3381129140334,0,2,101,-66794532035,39,79365079365] ++ [109,5,1,2921127901822,0,2,101,2233211660525,45,79365079365,111,6,1,2934486808229,0,3,109,-80153438442,103,2679853992630,47,95238095238,119,6,1,446642332105,0,2,103,17606920849374,55,95238095238,127,7,1,0,0,3,119,3126496324735,111,20541407657603,63,111111111111])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,101,103,109,111,119,127],28,127,-11473740811808,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1429007576620,0,10180540986590,[],[0,1,2,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,101,103,109,111,119,127]⟩] (HAppend.hAppend [⟨1,3415389281546,0,14169177412315,[(0, -1986381704926)],[1,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,101,103,109,111,119,127]⟩] [⟨2,1413134560747,0,10164667970717,[(0, 15873015873)],[2,3,7,11,15,23,31,35,39,43,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,3399516265673,0,14137431380569,[(2, -3972763409852),(1, 31746031746)],[3,7,11,15,23,31,35,39,43,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3399516265673,0,14137431380569,[(1, 31746031746)],[5,7,13,15,23,31,37,39,45,47,55,63,101,103,109,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3412875172080,0,14177508099790,[(5, -40076719221),(3, -40076719221)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2968746949441,0,14872966669485,[(1, 893284664210)],[9,11,13,15,31,41,43,45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2952873933568,0,14825347621866,[(9, 47619047619),(3, 1339926996315)],[11,15,31,43,47,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2952873933568,0,14825347621866,[(9, 47619047619),(5, 1339926996315)],[13,15,31,45,47,63,109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2966232839975,0,14878783247494,[(13, -53435625628),(11, -53435625628),(7, 1786569328420)],[15,31,47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,478388363851,0,2439560866874,[(7, 11737947232916)],[23,31,55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,31746031746,0,206349206349,[(23, 2233211660525),(15, 14672434041145)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,3399516265673,0,17457582566877,[(1, 4358622775744)],[33,35,37,39,41,43,45,47,55,63,101,103,109,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,3383643249800,0,17409963519258,[(33, 47619047619),(3, 4374495791617)],[35,39,43,47,55,63,103,111,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,3383643249800,0,17409963519258,[(33, 47619047619),(5, 4374495791617)],[37,39,45,47,55,63,101,103,109,111,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,3397002156207,0,17463399144886,[(37, -53435625628),(35, -53435625628),(7, 4390368807490)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨16,2952873933568,0,17714729491942,[(33, 1339926996315),(9, 4374495791617)],[41,43,45,47,63,109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,2937000917695,0,17651237428450,[(41, 63492063492),(35, 1786569328420),(11, 4390368807490)],[43,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,2937000917695,0,17651237428450,[(41, 63492063492),(37, 1786569328420),(13, 4390368807490)],[45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,2950359824102,0,17718031960485,[(45, -66794532035),(43, -66794532035),(39, 2233211660525),(15, 4406241823363)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,462515347978,0,2790965103741,[(39, 14672434041145),(23, 79365079365)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,15873015873,0,111111111111,[(55, 2679853992630),(47, 17606920849374),(31, 95238095238)],[63,127]⟩] (HAppend.hAppend (List.replicate 37 (default : Site)) [⟨22,3367770233927,0,20666622642074,[(37, 63492063492)],[101,103,109,111,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,3381129140334,0,20733417174109,[(101, -66794532035),(39, 79365079365)],[103,111,119,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2921127901822,0,20461254219161,[(101, 2233211660525),(45, 79365079365)],[109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,2934486808229,0,20541407657603,[(109, -80153438442),(103, 2679853992630),(47, 95238095238)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,446642332105,0,3126496324735,[(103, 17606920849374),(55, 95238095238)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(119, 3126496324735),(111, 20541407657603),(63, 111111111111)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,33,35,37,39,41,43,45,47,55,63,101,103,109,111,119]⟩
def initial : Sparse.Cells := [(27, 121, 1184985903383030),(26, 21, 116510488331527),(25, 48, -361029816928368),(24, 8, -59226647549616),(23, 10, -94254789915658),(22, 2, -17980777259758),(21, 52, 372083463817720),(20, 11, 33648450705827),(19, 30, -236562834738998),(18, 6, -46188484087098),(17, 8, -65158385574830),(16, 2, -15953914805582),(15, 8, -76775344226750),(14, 2, -18107761386742),(13, 3, -29163896800912),(12, 1, -9101499740990),(11, 11, 16264209403123),(10, 3, -7193772634678),(9, 8, -100621125272934),(8, 2, -24607668293578),(7, 3, -38698372503050),(6, 1, -12566837852524),(5, 3, -42407614333426),(4, 1, -13428376484988),(3, 2, -28859007690775),(2, 1, -11457867795935),(1, 1, -13460122516734),(0, 1, -11473740811808)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00855

namespace NOTTKernel.R00855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00855

namespace NOTTKernel.R00855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00855

namespace NOTTKernel.R00855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00855

namespace NOTTKernel.R00855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00855

namespace NOTTKernel.R00855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00855

namespace NOTTKernel.R00855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,1,37],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00855
