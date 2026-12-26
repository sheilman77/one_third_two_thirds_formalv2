import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,127,21],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004332882869,[],[[309955471651300000,0,5,6],[120368124045100000,2,5,6],[20857203216820000,7,7,8],[24073624809020000000,32,8,100,997,9970,5],[4814314300000000,1,0],[4814314300000000,1,1],[4814314300000000,1,2],[4814314300000000,1,3],[4814314300000000,1,4],[4814314300000000,1,5],[4814314300000000,1,6],[4814314300000000,1,7],[4814314300000000,1,8]]⟩
def wire : List Int := (([9,7,-22333915747445,23,0,0,0,2411695363771,0,0,1,1,0,2411213932341,0,1,0,481431430,2,1,0,2411213932341,0,1,0,481431430,3,2,1,2410732500911,0,2,2,962862860,1,962862860,5,2,1,2410732500911,0,1,1,962862860,7,3,1,2410251069481] ++ [0,2,5,1444294290,3,1444294290,11,3,1,2410251069481,0,1,3,1444294290,15,4,1,2409769638051,0,2,11,1925725720,7,1925725720,21,3,1,2928656855436,0,1,5,-1553773063575,23,4,1,2928175424006,0,2,21,1925725720,7,-2071697418100,31,5,1,2927693992576,0,2]) ++ ([23,2407157150,15,-2589621772625,47,5,1,1925725719,0,1,15,12039219561660,63,6,1,519850080244,0,2,47,-3107546127150,31,14447063473992,95,6,1,5334575042048,0,1,31,-11341731580319,127,7,1,2926731129716,0,2,95,16854907386324,63,-16848167346304,255,8,1,322123590650,0,1,127,20836860312528] ++ ([277,4,1,2606533264786,0,1,21,1288494362600,279,5,1,2606051833356,0,2,277,2407157150,23,1610617953250,287,6,1,2605570401926,0,2,279,2888588580,31,1932741543900,319,7,1,197726489594,0,2,287,16854907386324,63,2254865134550,351,7,1,5012451451398,0,2,287,-13748612629791,95,2254865134550] ++ [383,8,1,2604607539066,0,3,351,19262751298656,319,-19255048395776,127,2576988725200,511,9,1,0,0,2,383,23441467851594,255,2899112315850])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255,277,279,287,319,351,383,511],23,511,-22333915747445,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2411695363771,0,15377772339178,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255,277,279,287,319,351,383,511]⟩] [⟨1,2411213932341,0,15377290907748,[(0, 481431430)],[1,3,5,7,11,15,21,23,31,47,63,95,127,255,277,279,287,319,351,383,511]⟩]) (HAppend.hAppend [⟨2,2411213932341,0,15377290907748,[(0, 481431430)],[2,3,7,11,15,23,31,47,63,95,127,255,279,287,319,351,383,511]⟩] (HAppend.hAppend [⟨3,2410732500911,0,15376328044888,[(2, 962862860),(1, 962862860)],[3,7,11,15,23,31,47,63,95,127,255,279,287,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2410732500911,0,15376328044888,[(1, 962862860)],[5,7,15,21,23,31,47,63,95,127,255,277,279,287,319,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2410251069481,0,15374883750598,[(5, 1444294290),(3, 1444294290)],[7,15,23,31,47,63,95,127,255,279,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2410251069481,0,15374883750598,[(3, 1444294290)],[11,15,31,47,63,95,127,255,287,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2409769638051,0,15372958024878,[(11, 1925725720),(7, 1925725720)],[15,31,47,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2928656855436,0,20892680947230,[(5, -1553773063575)],[21,23,31,63,95,127,255,277,279,287,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2928175424006,0,20890755221510,[(21, 1925725720),(7, -2071697418100)],[23,31,63,95,127,255,279,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2927693992576,0,20888348064360,[(23, 2407157150),(15, -2589621772625)],[31,63,95,127,255,287,319,351,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,1925725719,0,3333738463218,[(15, 12039219561660)],[47,63,127,255,319,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,519850080244,0,6441284590368,[(47, -3107546127150),(31, 14447063473992)],[63,127,255,319,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,5334575042048,0,40590880014702,[(31, -11341731580319)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,2926731129716,0,23735972628378,[(95, 16854907386324),(63, -16848167346304)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,322123590650,0,2899112315850,[(127, 20836860312528)],[255,511]⟩]) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨16,2606533264786,0,21046622587872,[(21, 1288494362600)],[277,279,287,319,351,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2606051833356,0,21044215430722,[(277, 2407157150),(23, 1610617953250)],[279,287,319,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,2605570401926,0,21041326842142,[(279, 2888588580),(31, 1932741543900)],[287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,197726489594,0,4186419455818,[(287, 16854907386324),(63, 2254865134550)],[319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,5012451451398,0,42704219150250,[(287, -13748612629791),(95, 2254865134550)],[351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,2604607539066,0,23441467851594,[(351, 19262751298656),(319, -19255048395776),(127, 2576988725200)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(383, 23441467851594),(255, 2899112315850)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,255,277,279,287,319,351,383]⟩
def initial : Sparse.Cells := [(22, 97, 88556536917678),(21, 74, -1625467165387204),(20, 23, -813451581541190),(19, 28, -208615960147206),(18, 14, -317512726790040),(17, 5, -113245363705885),(16, 1, -22597750154130),(15, 23, -87324501977624),(14, 23, -566572289165768),(13, 9, -323752064145026),(12, 14, -158640048649402),(11, 5, -51449409357425),(10, 9, -221676479922155),(9, 4, -97092492521905),(8, 1, -23886244516730),(7, 5, -111645507165725),(6, 2, -44662054317730),(5, 3, -66993081476595),(4, 1, -22332471453155),(3, 2, -44664942906310),(2, 1, -22333434316015),(1, 1, -22333434316015),(0, 1, -22333915747445)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,44,[]⟩,⟨5,33,[]⟩]
def batchB002 : List Choice := [⟨7,26,[]⟩,⟨11,26,[]⟩,⟨15,20,[]⟩,⟨21,10,[]⟩,⟨23,8,[]⟩]
def batchB007 : List Choice := [⟨31,6,[]⟩,⟨47,19,[16,17]⟩,⟨63,7,[5]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,2,[1]⟩,⟨277,4,[]⟩,⟨279,3,[]⟩,⟨287,2,[]⟩,⟨319,1,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R09581

namespace NOTTKernel.R09581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09581

namespace NOTTKernel.R09581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09581

namespace NOTTKernel.R09581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09581

namespace NOTTKernel.R09581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09581

namespace NOTTKernel.R09581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09581

namespace NOTTKernel.R09581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09581

namespace NOTTKernel.R09581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R09581

namespace NOTTKernel.R09581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,127,21],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09581
