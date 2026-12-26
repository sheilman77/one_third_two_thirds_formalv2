import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,15,9],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017258319322,[],[[494565117339400000,0,2,3],[173996548083300000,0,4,5],[11311223196310000,7,2,3],[10521387065100000,7,5,6],[56556115981550000000,25,6,20,157],[24654741890000000,1,0],[24654741890000000,1,1],[24654741890000000,1,2],[24654741890000000,1,3],[24654741890000000,1,4],[24654741890000000,1,5],[24654741890000000,1,6]]⟩
def wire : List Int := (([7,4,-10475451677349,24,0,0,0,1148380638952,0,0,1,1,1,1427055617308,0,1,0,-278674978356,2,1,1,1145915164763,0,1,0,2465474189,3,2,1,1424590143119,0,2,2,-557349956712,1,4930948378,5,2,1,12327370944,0,1,1,2829456492728,7,3,1,9861896755] ++ [0,2,5,7396422567,3,4244184739092,9,2,1,2817221538254,0,1,1,2165319331502,11,3,1,2814756064065,0,2,9,7396422567,3,775153410556,13,3,1,1402493291890,0,2,9,4244184739092,5,-4170497762838,15,4,1,1400027817701,0,3,13,9861896756,11,5658912985456,7,-5560663683784,19,3]) ++ ([1,1422124668930,0,1,3,7396422567,23,4,1,7396422566,0,2,19,5658912985456,7,9861896756,27,4,1,2812290589876,0,2,19,-615012510390,11,9861896756,31,5,1,1397562343512,0,3,27,7073641231820,23,-6950829604730,15,12327370945,47,5,1,83914561499,0,1,15,8320531761843,63,6] ++ ([1,81449087310,0,2,47,14792845134,31,7896679537212,73,3,1,2735772450944,0,1,9,244347261930,75,4,1,2733306976755,0,2,73,9861896756,11,325796349240,77,4,1,1321044204580,0,2,73,5658912985456,13,325796349240,79,5,1,1318578730391,0,3,77,12327370945,75,7073641231820,15,407245436550] ++ [91,5,1,2730841502566,0,2,75,12327370945,27,407245436550,95,6,1,1316113256202,0,3,91,8488369478184,79,14792845134,31,488694523860,111,6,1,2465474189,0,2,79,9636645018045,47,488694523860,127,7,1,0,0,3,111,17258319323,95,9212792793414,63,570143611170])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,73,75,77,79,91,95,111,127],24,127,-10475451677349,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1148380638952,0,4084033377347,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,73,75,77,79,91,95,111,127]⟩] [⟨1,1427055617308,0,4362708355703,[(0, -278674978356)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,73,75,77,79,91,95,111,127]⟩]) (HAppend.hAppend [⟨2,1145915164763,0,5212690222788,[(0, 2465474189)],[2,3,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩] (HAppend.hAppend [⟨3,1424590143119,0,5770040179500,[(2, -557349956712),(1, 4930948378)],[3,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,12327370944,0,1533251862975,[(1, 2829456492728)],[5,7,13,15,23,31,47,63,77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,9861896755,0,1525855440408,[(5, 7396422567),(3, 4244184739092)],[7,15,23,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2817221538254,0,12733197155175,[(1, 2165319331502)],[9,11,13,15,27,31,47,63,73,75,77,79,91,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2814756064065,0,14138063504783,[(9, 7396422567),(3, 775153410556)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1402493291890,0,8489012416083,[(9, 4244184739092),(5, -4170497762838)],[13,15,31,47,63,77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1400027817701,0,8479150519327,[(13, 9861896756),(11, 5658912985456),(7, -5560663683784)],[15,31,47,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,1422124668930,0,7174906529108,[(3, 7396422567)],[19,23,27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,7396422566,0,1515993543652,[(19, 5658912985456),(7, 9861896756)],[23,31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2812290589876,0,15540464380202,[(19, -615012510390),(11, 9861896756)],[27,31,63,91,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1397562343512,0,8466823148382,[(27, 7073641231820),(23, -6950829604730),(15, 12327370945)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,83914561499,0,505952843183,[(15, 8320531761843)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,81449087310,0,570143611170,[(47, 14792845134),(31, 7896679537212)],[63,127]⟩] (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨16,2735772450944,0,14898825994949,[(9, 244347261930)],[73,75,77,79,91,95,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,2733306976755,0,16301226870368,[(73, 9861896756),(11, 325796349240)],[75,79,91,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1321044204580,0,9239913009493,[(73, 5658912985456),(13, 325796349240)],[77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,1318578730391,0,9227585638548,[(77, 12327370945),(75, 7073641231820),(15, 407245436550)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨20,2730841502566,0,17701162271598,[(75, 12327370945),(27, 407245436550)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨21,1316113256202,0,9212792793414,[(91, 8488369478184),(79, 14792845134),(31, 488694523860)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,2465474189,0,17258319323,[(79, 9636645018045),(47, 488694523860)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(111, 17258319323),(95, 9212792793414),(63, 570143611170)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,73,75,77,79,91,95,111]⟩
def initial : Sparse.Cells := [(23, 91, 217211577794012),(22, 23, 59682624354939),(21, 42, -238474165178104),(20, 9, -85858122699290),(19, 15, -89196470311814),(18, 3, -18473744889263),(17, 4, -36167845065520),(16, 1, -8344460062273),(15, 26, -6154853941060),(14, 8, 419863205198),(13, 18, -148833291577146),(12, 5, -51775814300300),(11, 5, -31625763490310),(10, 2, -21764739022065),(9, 8, -66144390889546),(8, 2, -16439790510926),(7, 3, -28810635947723),(6, 1, -8588807324203),(5, 3, -21208436129425),(4, 1, -7924670162977),(3, 2, -21779531867199),(2, 1, -10472986203160),(1, 1, -10754126655705),(0, 1, -10475451677349)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,50,[]⟩,⟨2,22,[]⟩,⟨3,14,[]⟩]
def batchB003 : List Choice := [⟨5,38,[1,19,21]⟩,⟨7,8,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,4,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R00715

namespace NOTTKernel.R00715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00715

namespace NOTTKernel.R00715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00715

namespace NOTTKernel.R00715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00715

namespace NOTTKernel.R00715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00715

namespace NOTTKernel.R00715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00715

namespace NOTTKernel.R00715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R00715

namespace NOTTKernel.R00715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,15,9],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00715
