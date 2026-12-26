import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004086519122,[],[[331535811490200000,0,2,3],[309777780032900000,0,3,4],[336856310264900000,0,4,5],[1634282604900000,4,4,5],[2025419445170000000,1,6],[5837884460000000,1,0],[5837884460000000,1,1],[5837884460000000,1,2],[5837884460000000,1,3],[5837884460000000,1,4],[5837884460000000,1,5]]⟩
def wire : List Int := (([7,2,-4968071174468,23,0,0,0,206044675191,0,0,1,1,0,205460886745,0,1,0,583788446,2,1,1,206650644482,0,1,0,-605969291,3,2,1,206066856036,0,2,2,1167576892,1,-1211938582,5,2,1,204877098299,0,1,1,1167576892,7,3,1,206672825327] ++ [0,2,5,-5387181084,3,-1817907873,9,2,1,204877098299,0,1,1,3316525691794,11,3,1,205483067590,0,2,9,-1817907873,3,3317109480240,13,3,1,204293309853,0,2,9,1751365338,5,1751365338,15,4,1,206089036881,0,3,13,-7182908112,11,-2423877164,7,2335153784,18,2]) ++ ([1,188534272251,0,1,2,3134010544791,19,3,1,187950483805,0,2,18,1751365338,3,3152126917022,23,4,1,188556453096,0,2,19,-2423877164,7,3170243289253,27,4,1,187366695359,0,2,19,3317693268686,11,72465488924,31,5,1,187972664650,0,3,27,-3029846455,23,2918942230,15,90581861155] ++ ([39,4,1,221242105194,0,1,7,3310285983181,47,5,1,220658316748,0,2,39,2918942230,15,3295716703314,55,5,1,203125732963,0,2,39,3188359661484,23,-72846399335,63,6,1,202541944517,0,3,55,3502730676,47,108698233386,31,-87415679202,103,5,1,18700160677,0,1,39,1012709722585] ++ [111,6,1,18116372231,0,2,103,3502730676,47,1215251667102,119,6,1,583788446,0,2,103,3206476033715,55,1215251667102,127,7,1,0,0,3,119,4086519122,111,126814605617,63,1417793611619])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,103,111,119,127],23,127,-4968071174468,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,206044675191,0,1417279616136,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,103,111,119,127]⟩] [⟨1,205460886745,0,1416695827690,[(0, 583788446)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,206650644482,0,1422644616375,[(0, -605969291)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend [⟨3,206066856036,0,1421477039483,[(2, 1167576892),(1, -1211938582)],[3,7,11,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,204877098299,0,1415528250798,[(1, 1167576892)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,206672825327,0,1423294947356,[(5, -5387181084),(3, -1817907873)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,204877098299,0,1397995667013,[(1, 3316525691794)],[9,11,13,15,27,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,205483067590,0,1399813574886,[(9, -1817907873),(3, 3317109480240)],[11,15,27,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,204293309853,0,1413776885460,[(9, 1751365338),(5, 1751365338)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,206089036881,0,1420959793572,[(13, -7182908112),(11, -2423877164),(7, 2335153784)],[15,31,47,63,111,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨10,188534272251,0,1145819275063,[(2, 3134010544791)],[18,19,23,27,31,55,63,119,127]⟩] (HAppend.hAppend [⟨11,187950483805,0,1144067909725,[(18, 1751365338),(3, 3152126917022)],[19,23,27,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,188556453096,0,1146491786889,[(19, -2423877164),(7, 3170243289253)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,187366695359,0,1327348085962,[(19, 3317693268686),(11, 72465488924)],[27,31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,187972664650,0,1330377932417,[(27, -3029846455),(23, 2918942230),(15, 90581861155)],[31,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,221242105194,0,1143027058878,[(7, 3310285983181)],[39,47,55,63,103,111,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,220658316748,0,1342066272719,[(39, 2918942230),(15, 3295716703314)],[47,63,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,203125732963,0,1219338186224,[(39, 3188359661484),(23, -72846399335)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,202541944517,0,1417793611619,[(55, 3502730676),(47, 108698233386),(31, -87415679202)],[63,127]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨19,18700160677,0,130317336293,[(39, 1012709722585)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,18116372231,0,126814605617,[(103, 3502730676),(47, 1215251667102)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,583788446,0,4086519122,[(103, 3206476033715),(55, 1215251667102)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,0,0,0,[(119, 4086519122),(111, 126814605617),(63, 1417793611619)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,103,111,119]⟩
def initial : Sparse.Cells := [(22, 66, 27518864986036),(21, 12, 11888471613263),(20, 14, 6334776665762),(19, 3, -1942564580133),(18, 40, -49240570465851),(17, 9, -6725656911667),(16, 11, -5100935284255),(15, 3, -4980693747888),(14, 20, -36892869829219),(13, 6, -249163551319),(12, 6, -10872963752221),(11, 3, -5464870291057),(10, 1, -1834666598968),(9, 8, -26494731989569),(8, 2, -6613778772682),(7, 3, -4954769533092),(6, 1, -1650961694228),(5, 3, -14911551697431),(4, 1, -4966319809130),(3, 2, -9936208891471),(2, 1, -4968677143759),(1, 1, -4967487386022),(0, 1, -4968071174468)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,74,[66,67,68,69,70,71]⟩]
def batchB001 : List Choice := [⟨3,40,[32,33,34,35,36,37]⟩]
def batchB002 : List Choice := [⟨5,57,[50,51,52,53,54,55,56]⟩,⟨7,25,[18,19,20,21,22,23,24]⟩,⟨9,11,[]⟩]
def batchB005 : List Choice := [⟨11,6,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨18,10,[]⟩,⟨19,2,[]⟩,⟨23,2,[]⟩,⟨27,0,[]⟩,⟨31,1,[]⟩,⟨39,12,[4,5,6,7,8,9,10,11]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,13,[1,2,3,4,5,6,7,8,9,10]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R02145

namespace NOTTKernel.R02145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02145

namespace NOTTKernel.R02145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02145

namespace NOTTKernel.R02145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02145

namespace NOTTKernel.R02145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02145

namespace NOTTKernel.R02145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02145

namespace NOTTKernel.R02145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02145

namespace NOTTKernel.R02145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02145

namespace NOTTKernel.R02145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R02145

namespace NOTTKernel.R02145
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02145
