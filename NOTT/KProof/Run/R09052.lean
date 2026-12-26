import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09052
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,31,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052942717116,[],[[80414357821900000,4,4,5],[43707759608240000,7,5,6],[4601870242570000000,1,7],[31523151830180000000,1,8],[1224343301930000000000,5,6,8],[58825241240000000,1,0],[58825241240000000,1,1],[58825241240000000,1,2],[58825241240000000,1,3],[58825241240000000,1,4],[58825241240000000,1,5],[58825241240000000,1,6]]⟩
def wire : List Int := (([9,7,-35417192709380,31,0,0,0,3653679876141,0,0,1,1,0,3647797352017,0,1,0,5882524124,2,1,0,3647797352017,0,1,0,5882524124,3,2,1,3641914827893,0,2,2,11765048248,1,11765048248,5,2,1,6011156147381,0,1,1,-4726717590728,7,3,1,6005273623257] ++ ([0,2,5,17647572372,3,-7090076386092,11,3,1,3636032303769,0,1,3,17647572372,15,4,1,6057932751628,0,2,11,-9687601791436,7,-210636513484,21,3,1,5142588392544,0,1,5,2605703264511,23,4,1,5136705868420,0,2,21,23530096496,7,3474271019348,31,5,1,5189364996791,0,2] ++ [23,-263295641855,15,4342838774185,47,5,1,1340519827342,0,1,15,23587064621430,63,6,1,471952072505,0,2,47,5211406529022,31,28304477545716,69,3,1,7927362980221,0,1,5,-5748620498520,71,4,1,7921480456097,0,2,69,23530096496,7,-7664827331360,79,5,1,7974139584468,0,2,71,-263295641855])) ++ (([15,-9581034164200,85,4,1,7058795225384,0,2,69,3474271019348,21,-7664827331360,87,5,1,7052912701260,0,3,85,29412620620,71,4342838774185,23,-9581034164200,95,6,1,7105571829631,0,3,87,-315954770226,79,5211406529022,31,-11497240997040,111,6,1,3256726660182,0,2,79,28304477545716,47,-11497240997040,127,7] ++ [1,2388158905345,0,3,111,6079974283859,95,33021890470002,63,-13413447829880,159,6,1,4729177972534,0,1,31,2761122145542,191,7,1,11765048248,0,2,159,33021890470002,63,3221309169799,223,7,1,6645384805374,0,2,159,-13413447829880,95,3221309169799,255,8,1,1927971881088,0,3,223,37739303394288,191,-15329654662720]) ++ ([127,3681496194056,335,6,1,6046167703380,0,1,79,11567831286528,351,7,1,5177599948543,0,2,335,6079974283859,95,13495803167616,367,7,1,1328754779094,0,2,335,33021890470002,111,13495803167616,383,8,1,460187024257,0,3,367,6948542038696,351,37739303394288,127,15423775048704,479,8,1,4717412924286,0,2] ++ [351,3681496194056,223,15423775048704,511,9,1,0,0,3,479,42456716318574,383,4141683218313,255,17351746929792])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,335,351,367,383,479,511],31,511,-35417192709380,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3653679876141,0,24389565940631,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (HAppend.hAppend [⟨1,3647797352017,0,24383683416507,[(0, 5882524124)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] [⟨2,3647797352017,0,24383683416507,[(0, 5882524124)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3641914827893,0,24371918368259,[(2, 11765048248),(1, 11765048248)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6011156147381,0,33848883646211,[(1, -4726717590728)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6005273623257,0,33831236073839,[(5, 17647572372),(3, -7090076386092)],[7,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3636032303769,0,24354270795887,[(3, 17647572372)],[11,15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6057932751628,0,34041872587323,[(11, -9687601791436),(7, -210636513484)],[15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5142588392544,0,33308113437228,[(5, 2605703264511)],[21,23,31,63,85,87,95,127,159,191,223,255,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5136705868420,0,33284583340732,[(21, 23530096496),(7, 3474271019348)],[23,31,63,87,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5189364996791,0,33547878982587,[(23, -263295641855),(15, 4342838774185)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,1340519827342,0,10454807965893,[(15, 23587064621430)],[47,63,111,127,191,255,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,471952072505,0,5243401436871,[(47, 5211406529022),(31, 28304477545716)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,7927362980221,0,52650740424982,[(5, -5748620498520)],[69,71,79,85,87,95,111,127,223,255,335,351,367,383,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,7921480456097,0,52627210328486,[(69, 23530096496),(7, -7664827331360)],[71,79,87,95,111,127,223,255,335,351,367,383,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,7974139584468,0,52890505970341,[(71, -263295641855),(15, -9581034164200)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,7058795225384,0,52300806587413,[(69, 3474271019348),(21, -7664827331360)],[85,87,95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,7052912701260,0,52271393966793,[(85, 29412620620),(71, 4342838774185),(23, -9581034164200)],[87,95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,7105571829631,0,52587348737019,[(87, -315954770226),(79, 5211406529022),(31, -11497240997040)],[95,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,3256726660182,0,24586028424625,[(79, 28304477545716),(47, -11497240997040)],[111,127,255,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,2388158905345,0,19565458267017,[(111, 6079974283859),(95, 33021890470002),(63, -13413447829880)],[127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,4729177972534,0,35043982737074,[(31, 2761122145542)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨22,11765048248,0,2022092267072,[(159, 33021890470002),(63, 3221309169799)],[191,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,6645384805374,0,55091050324080,[(159, -13413447829880),(95, 3221309169799)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,1927971881088,0,17351746929792,[(223, 37739303394288),(191, -15329654662720),(127, 3681496194056)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨25,6046167703380,0,44112115727011,[(79, 11567831286528)],[335,351,367,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,5177599948543,0,41880986612601,[(335, 6079974283859),(95, 13495803167616)],[351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1328754779094,0,11090225257009,[(335, 33021890470002),(111, 13495803167616)],[367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,460187024257,0,4141683218313,[(367, 6948542038696),(351, 37739303394288),(127, 15423775048704)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨29,4717412924286,0,42456716318574,[(351, 3681496194056),(223, 15423775048704)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,0,0,0,[(479, 42456716318574),(383, 4141683218313),(255, 17351746929792)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,335,351,367,383,479]⟩
def initial : Sparse.Cells := [(30, 306, 1761225703601296),(29, 74, -2209366941670699),(28, 116, -73350998085821),(27, 23, -228004591939076),(26, 37, -1242632973964249),(25, 9, -354675626733976),(24, 116, -1591091261396840),(23, 37, -1673629003688570),(22, 23, -144782685532918),(21, 9, -322545025495770),(20, 56, -1022615527388584),(19, 14, -359467223781742),(18, 28, -1320559604478252),(17, 10, -454646313445454),(16, 2, -87609529097989),(15, 9, -458786108312728),(14, 4, -193957223421900),(13, 1, -45886648274504),(12, 14, -164533002644352),(11, 5, -97935208395258),(10, 9, -347395124805648),(9, 4, -152185604606745),(8, 1, -37532324511473),(7, 5, -215870531502408),(6, 2, -70763795129272),(5, 3, -125099623249812),(4, 1, -40138027775984),(3, 2, -70799090274016),(2, 1, -35411310185256),(1, 1, -35411310185256),(0, 1, -35417192709380)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,20,[]⟩,⟨5,17,[]⟩,⟨7,15,[]⟩,⟨11,17,[]⟩,⟨15,16,[]⟩]
def batchB005 : List Choice := [⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09052

namespace NOTTKernel.R09052
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09052

namespace NOTTKernel.R09052
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09052

namespace NOTTKernel.R09052
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09052

namespace NOTTKernel.R09052
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09052

namespace NOTTKernel.R09052
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09052

namespace NOTTKernel.R09052
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09052

namespace NOTTKernel.R09052
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,31,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09052
