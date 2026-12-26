import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,47,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030860089155,[],[[298890455432600000,4,6,7],[35026186958800000,7,7,8],[35084767497940000000,25,8,100,943],[34288987950000000,1,0],[34288987950000000,1,1],[34288987950000000,1,2],[34288987950000000,1,3],[34288987950000000,1,4],[34288987950000000,1,5],[34288987950000000,1,6],[34288987950000000,1,7],[34288987950000000,1,8]]⟩
def wire : List Int := (([9,1,-30222328053553,31,0,0,0,3539336838947,0,0,1,1,1,3535907940152,0,1,0,3428898795,2,1,1,3535907940152,0,1,0,3428898795,3,2,1,3532479041357,0,2,2,6857797590,1,6857797590,5,2,1,4403054918218,0,1,1,-1734293956132,7,3,1,4399626019423] ++ ([0,2,5,10286696385,3,-2601440934198,11,3,1,3529050142562,0,1,3,10286696385,15,4,1,4396197120628,0,2,11,-3468587912264,7,13715595180,21,3,1,4399626019423,0,1,5,10286696385,23,4,1,4396197120628,0,2,21,13715595180,7,13715595180,31,5,1,4610360473388,0,2] ++ [23,-1070816763800,15,-1070816763800,47,5,1,4610360473388,0,1,15,-1070816763800,63,6,1,4824523826148,0,2,47,-1284980116560,31,-1284980116560,95,6,1,1400434768713,0,1,31,19259554228050,127,7,1,1614598121473,0,2,95,-1499143469320,63,22469479932725,175,6,1,3005049304624,0,1,47,9631867012584])) ++ (([191,7,1,3219212657384,0,2,175,-1499143469320,63,11237178181348,255,8,1,9286952709,0,2,191,25679405637400,127,12842489350112,261,3,1,4393767965509,0,1,5,27860858127,263,4,1,4390339066714,0,2,261,13715595180,7,37147810836,271,5,1,4386910167919,0,2,263,17144493975,15,46434763545] ++ [277,4,1,4390339066714,0,2,261,13715595180,21,37147810836,279,5,1,4386910167919,0,3,277,17144493975,263,17144493975,23,46434763545,287,6,1,4601073520679,0,3,279,-1284980116560,271,-1284980116560,31,55721716254,303,6,1,4601073520679,0,2,271,-1284980116560,47,55721716254,319,7,1,4815236873439]) ++ ([0,3,303,-1499143469320,287,-1499143469320,63,65008668963,351,7,1,1391147816004,0,2,287,22469479932725,95,65008668963,383,8,1,1605311168764,0,3,351,-1713306822080,319,25679405637400,127,74295621672,431,7,1,2995762351915,0,2,303,11237178181348,175,65008668963,447,8,1,3209925704675,0,3,431,-1713306822080] ++ [319,12842489350112,191,74295621672,511,9,1,0,0,3,447,28889331342075,383,14447800518876,255,83582574381])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,261,263,271,277,279,287,303,319,351,383,431,447,511],31,511,-30222328053553,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3539336838947,0,26167651399929,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,261,263,271,277,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,3535907940152,0,26164222501134,[(0, 3428898795)],[1,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,261,263,271,277,279,287,303,319,351,383,431,447,511]⟩] [⟨2,3535907940152,0,26164222501134,[(0, 3428898795)],[2,3,7,11,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3532479041357,0,26157364703544,[(2, 6857797590),(1, 6857797590)],[3,7,11,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4403054918218,0,29639668210988,[(1, -1734293956132)],[5,7,15,21,23,31,47,63,95,127,175,191,255,261,263,271,277,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4399626019423,0,29629381514603,[(5, 10286696385),(3, -2601440934198)],[7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3529050142562,0,26147078007159,[(3, 10286696385)],[11,15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4396197120628,0,29615665919423,[(11, -3468587912264),(7, 13715595180)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,4399626019423,0,29629381514603,[(5, 10286696385)],[21,23,31,63,95,127,191,255,277,279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4396197120628,0,29615665919423,[(21, 13715595180),(7, 13715595180)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,4610360473388,0,30686482683223,[(23, -1070816763800),(15, -1070816763800)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,4610360473388,0,33895711755045,[(15, -1070816763800)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,4824523826148,0,35395551857218,[(47, -1284980116560),(31, -1284980116560)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,1400434768713,0,11426928455173,[(31, 19259554228050)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,1614598121473,0,12926071924493,[(95, -1499143469320),(63, 22469479932725)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨15,3005049304624,0,24263844742461,[(47, 9631867012584)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,3219212657384,0,25762988211781,[(175, -1499143469320),(63, 11237178181348)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,9286952709,0,83582574381,[(191, 25679405637400),(127, 12842489350112)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,4393767965509,0,33949853602116,[(5, 27860858127)],[261,263,271,277,279,287,303,319,351,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,4390339066714,0,33936138006936,[(261, 13715595180),(7, 37147810836)],[263,271,279,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,4386910167919,0,33918993512961,[(263, 17144493975),(15, 46434763545)],[271,287,303,319,351,383,431,447,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,4390339066714,0,33936138006936,[(261, 13715595180),(21, 37147810836)],[277,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨22,4386910167919,0,33918993512961,[(277, 17144493975),(263, 17144493975),(23, 46434763545)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,4601073520679,0,35203973629521,[(279, -1284980116560),(271, -1284980116560),(31, 55721716254)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,4601073520679,0,38413202701343,[(271, -1284980116560),(47, 55721716254)],[303,319,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,4815236873439,0,40127206156276,[(303, -1499143469320),(287, -1499143469320),(63, 65008668963)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1391147816004,0,12734493696796,[(287, 22469479932725),(95, 65008668963)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,1605311168764,0,14447800518876,[(351, -1713306822080),(319, 25679405637400),(127, 74295621672)],[383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨28,2995762351915,0,27176024519995,[(303, 11237178181348),(175, 65008668963)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,3209925704675,0,28889331342075,[(431, -1713306822080),(319, 12842489350112),(191, 74295621672)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,0,0,0,[(447, 28889331342075),(383, 14447800518876),(255, 83582574381)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,261,263,271,277,279,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(30, 252, 837807649748596),(29, 94, -2190099542018988),(28, 19, -439867027661223),(27, 116, -1364287824423080),(26, 37, -445071403387997),(25, 56, -1973853434163042),(24, 14, -475448407431039),(23, 28, -944173232314401),(22, 10, -322356728496556),(21, 2, -63817375261252),(20, 9, -293938701786478),(19, 4, -129370044222312),(18, 1, -31925332252763),(17, 42, -2857458278004),(16, 19, -464417270993243),(15, 5, -122064158113871),(14, 23, -321726149447937),(13, 9, -130628687210563),(12, 14, -492177890071644),(11, 5, -170223493176791),(10, 9, -303964675263013),(9, 4, -129457915031022),(8, 1, -31942906414505),(7, 5, -164869409357791),(6, 2, -60403509321566),(5, 3, -97569870997237),(4, 1, -31953193110890),(3, 2, -60424082714336),(2, 1, -30218899154758),(1, 1, -30218899154758),(0, 1, -30222328053553)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,3,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,5,[3,4]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨277,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07250

namespace NOTTKernel.R07250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07250

namespace NOTTKernel.R07250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07250

namespace NOTTKernel.R07250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07250

namespace NOTTKernel.R07250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07250

namespace NOTTKernel.R07250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07250

namespace NOTTKernel.R07250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,47,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07250
