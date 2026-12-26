import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,47,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047652124077,[],[[287145672164400000,4,4,5],[35447496274710000,7,5,6],[443387038670000000,1,7],[19994035143890000000,1,8],[1550640793535000000000,5,6,8],[52946804530000000,1,0],[52946804530000000,1,1],[52946804530000000,1,2],[52946804530000000,1,3],[52946804530000000,1,4],[52946804530000000,1,5],[52946804530000000,1,6]]⟩
def wire : List Int := (([9,7,-19029844240471,31,0,0,0,2080804981425,0,0,1,1,0,2075510300972,0,1,0,5294680453,2,1,0,2075510300972,0,1,0,5294680453,3,2,1,2070215620519,0,2,2,10589360906,1,10589360906,5,2,1,4710945983298,0,1,1,-5270871364652,7,3,1,4705651302845] ++ ([0,2,5,15884041359,3,-7906307046978,11,3,1,2064920940066,0,1,3,15884041359,15,4,1,4909398671728,0,2,11,-11377910926648,7,-814989475532,21,3,1,1625152531866,0,1,5,9257380354296,23,4,1,1619857851413,0,2,21,21178721812,7,12343173805728,31,5,1,1823605220296,0,2] ++ [23,-1018736844415,15,15428967257160,47,5,1,3140721516205,0,1,15,8843385777615,63,6,1,54928064773,0,2,47,18514760708592,31,10612062933138,69,3,1,5149119343246,0,1,5,-1314520079844,71,4,1,5143824662793,0,2,69,21178721812,7,-1752693439792,79,5,1,5347572031676,0,2,71,-1018736844415])) ++ (([15,-2190866799740,85,4,1,2063325891814,0,2,69,12343173805728,21,-1752693439792,87,5,1,2058031211361,0,3,85,26473402265,71,15428967257160,23,-2190866799740,95,6,1,2261778580244,0,3,87,-1222484213298,79,18514760708592,31,-2629040159688,111,6,1,3578894876153,0,2,79,10612062933138,47,-2629040159688,127,7] ++ [1,493101424721,0,3,111,21600554160024,95,12380740088661,63,-3067213519636,175,6,1,3096382812338,0,1,47,266032223202,191,7,1,10589360906,0,2,175,21600554160024,63,310370927069,239,7,1,3534556172286,0,2,175,-3067213519636,111,310370927069,255,8,1,448762720854,0,3,239,24686347611456,191,-3505386879584]) ++ ([127,354709630936,335,6,1,4898809310822,0,1,79,2692576325124,351,7,1,1813015859390,0,2,335,21600554160024,95,3141339045978,367,7,1,3130132155299,0,2,335,12380740088661,111,3141339045978,383,8,1,44338703867,0,3,367,24686347611456,351,14149417244184,127,3590101766832,495,8,1,3085793451432,0,2] ++ [367,354709630936,239,3590101766832,511,9,1,0,0,3,495,27772141062888,383,399048334803,255,4038864487686])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,335,351,367,383,495,511],31,511,-19029844240471,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2080804981425,0,14450157015803,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (HAppend.hAppend [⟨1,2075510300972,0,14444862335350,[(0, 5294680453)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] [⟨2,2075510300972,0,14884630743550,[(0, 5294680453)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2070215620519,0,14874041382644,[(2, 10589360906),(1, 10589360906)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4710945983298,0,19715733700002,[(1, -5270871364652)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4705651302845,0,22780348429622,[(5, 15884041359),(3, -7906307046978)],[7,15,23,31,47,63,71,79,87,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2064920940066,0,15506967798821,[(3, 15884041359)],[11,15,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4909398671728,0,26884878725469,[(11, -11377910926648),(7, -814989475532)],[15,31,47,63,79,95,111,127,175,191,239,255,335,351,367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1625152531866,0,10458353345706,[(5, 9257380354296)],[21,23,31,63,85,87,95,127,191,255,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1619857851413,0,10437174623894,[(21, 21178721812),(7, 12343173805728)],[23,31,63,87,95,127,191,255,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1823605220296,0,11455911468309,[(23, -1018736844415),(15, 15428967257160)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,3140721516205,0,19358609243763,[(15, 8843385777615)],[47,63,111,127,175,191,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,54928064773,0,843848535171,[(47, 18514760708592),(31, 10612062933138)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,5149119343246,0,27517053184991,[(5, -1314520079844)],[69,71,79,85,87,95,111,127,239,255,335,351,367,383,495,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,5143824662793,0,30576373234158,[(69, 21178721812),(7, -1752693439792)],[71,79,87,95,111,127,239,255,335,351,367,383,495,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,5347572031676,0,34884650898888,[(71, -1018736844415),(15, -2190866799740)],[79,95,111,127,239,255,335,351,367,383,495,511]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,2063325891814,0,15173879379263,[(69, 12343173805728),(21, -1752693439792)],[85,87,95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,2058031211361,0,15147405976998,[(85, 26473402265),(71, 15428967257160),(23, -2190866799740)],[87,95,127,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,2261778580244,0,16369890190296,[(87, -1222484213298),(79, 18514760708592),(31, -2629040159688)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,3578894876153,0,25589704261659,[(79, 10612062933138),(47, -2629040159688)],[111,127,239,255,367,383,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,493101424721,0,3989150101635,[(111, 21600554160024),(95, 12380740088661),(63, -3067213519636)],[127,255,383,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,3096382812338,0,22134031768126,[(47, 266032223202)],[175,191,239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,10589360906,0,533477608102,[(175, 21600554160024),(63, 310370927069)],[191,255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,3534556172286,0,28725212099142,[(175, -3067213519636),(111, 310370927069)],[239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,448762720854,0,4038864487686,[(239, 24686347611456),(191, -3505386879584),(127, 354709630936)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨25,4898809310822,0,36149019739011,[(79, 2692576325124)],[335,351,367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,1813015859390,0,14548465578987,[(335, 21600554160024),(95, 3141339045978)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,3130132155299,0,25085395946259,[(335, 12380740088661),(111, 3141339045978)],[367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,44338703867,0,399048334803,[(367, 24686347611456),(351, 14149417244184),(127, 3590101766832)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨29,3085793451432,0,27772141062888,[(367, 354709630936),(239, 3590101766832)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(495, 27772141062888),(383, 399048334803),(255, 4038864487686)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,175,191,239,255,335,351,367,383,495]⟩
def initial : Sparse.Cells := [(30, 252, 1285090753511988),(29, 42, -676165016077403),(28, 116, 458528193740855),(27, 23, -365724543764891),(26, 37, -359765123417562),(25, 9, -241080022398702),(24, 94, -89645217472392),(23, 19, -386810727393848),(22, 19, -16794212198948),(21, 5, -95769923966804),(20, 56, -108342271117580),(19, 14, -280049928807830),(18, 28, -401047581746460),(17, 10, -142126478359180),(16, 2, -30057501208952),(15, 9, -265313209324818),(14, 4, -108966913977569),(13, 1, -25609941004514),(12, 14, -33372252011230),(11, 5, -97100085082814),(10, 9, -124354536869618),(9, 4, -56107411806869),(8, 1, -15038040570374),(7, 5, -141317013970889),(6, 2, -37996152315506),(5, 3, -78120071375491),(4, 1, -24295420924670),(3, 2, -38027920398224),(2, 1, -19024549560018),(1, 1, -19024549560018),(0, 1, -19029844240471)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,19,[]⟩,⟨23,13,[]⟩,⟨31,8,[]⟩,⟨47,4,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09074

namespace NOTTKernel.R09074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09074

namespace NOTTKernel.R09074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09074

namespace NOTTKernel.R09074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09074

namespace NOTTKernel.R09074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09074

namespace NOTTKernel.R09074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09074

namespace NOTTKernel.R09074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,47,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09074
