import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,11,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10059143850936,[],[[50000000000000000,7,4,5],[49704649040510000000,1,7],[36928077316000000000,5,5,7],[73929813670000000,1,0],[73929813670000000,1,1],[73929813670000000,1,2],[73929813670000000,1,3],[73929813670000000,1,4],[73929813670000000,1,5],[73929813670000000,1,6]]⟩
def wire : List Int := (([8,2,-45135186172867,26,0,0,0,5022215773620,0,0,1,1,0,5014822792253,0,1,0,7392981367,2,1,1,5014822792253,0,1,0,7392981367,3,2,1,6287107888202,0,2,2,-2544570191898,1,-2544570191898,5,2,1,5007429810886,0,1,1,14785962734,7,3,1,6279714906835] ++ ([0,2,5,-3816855287847,3,22178944101,9,2,1,5007429810886,0,1,1,14785962734,11,3,1,6279714906835,0,2,9,-3816855287847,3,22178944101,13,3,1,5000036829519,0,2,9,22178944101,5,22178944101,15,4,1,6272321925468,0,3,13,-5089140383796,11,29571925468,7,29571925468,23,4] ++ [1,29571925468,0,1,7,25000571925468,31,5,1,22178944101,0,2,23,36964906835,15,31250714906835,35,3,1,11205858752203,0,1,3,-14756252592003,39,4,1,11198465770836,0,2,35,29571925468,7,-19675003456004,43,4,1,11198465770836,0,2,35,29571925468,11,-19675003456004,47,5,1,11191072789469])) ++ ([0,3,43,36964906835,39,36964906835,15,-24593754320005,55,5,1,4948322789469,0,2,39,31250714906835,23,-24593754320005,63,6,1,4940929808102,0,3,55,44357888202,47,37500857888202,31,-29512505184006,75,4,1,6272321925468,0,1,11,29571925468,79,5,1,6264928944101,0,2,75,36964906835,15,36964906835] ++ ([95,6,1,14785962734,0,2,79,37500857888202,31,44357888202,107,5,1,11191072789469,0,2,75,-24593754320005,43,36964906835,111,6,1,11183679808102,0,3,107,44357888202,79,-29512505184006,47,44357888202,127,7,1,4933536826735,0,3,111,43751000869569,95,-34431256048007,63,51750869569,239,7,1,6250142981367] ++ [0,1,111,34534757787145,255,8,1,0,0,2,239,50001143850936,127,39468294613880])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,239,255],26,255,-45135186172867,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5022215773620,0,26324256942632,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,239,255]⟩] (HAppend.hAppend [⟨1,5014822792253,0,26316863961265,[(0, 7392981367)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,239,255]⟩] [⟨2,5014822792253,0,27596542038581,[(0, 7392981367)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,239,255]⟩])) (HAppend.hAppend [⟨3,6287107888202,0,30141112230479,[(2, -2544570191898),(1, -2544570191898)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5007429810886,0,26302077998531,[(1, 14785962734)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6279714906835,0,30118933286378,[(5, -3816855287847),(3, 22178944101)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,5007429810886,0,31265149921215,[(1, 14785962734)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6279714906835,0,36361683286378,[(9, -3816855287847),(3, 22178944101)],[11,15,31,43,47,63,75,79,95,107,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5000036829519,0,31242970977114,[(9, 22178944101),(5, 22178944101)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6272321925468,0,36332111360910,[(13, -5089140383796),(11, 29571925468),(7, 29571925468)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,29571925468,0,5118361360910,[(7, 25000571925468)],[23,31,55,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,22178944101,0,5081396454075,[(23, 36964906835),(15, 31250714906835)],[31,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,11205858752203,0,70844690203954,[(3, -14756252592003)],[35,39,43,47,55,63,107,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,11198465770836,0,70815118278486,[(35, 29571925468),(7, -19675003456004)],[39,47,55,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,11198465770836,0,77057868278486,[(35, 29571925468),(11, -19675003456004)],[43,47,63,107,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,11191072789469,0,77020903371651,[(43, 36964906835),(39, 36964906835),(15, -24593754320005)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4948322789469,0,39564403371651,[(39, 31250714906835),(23, -24593754320005)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4940929808102,0,39520045483449,[(55, 44357888202),(47, 37500857888202),(31, -29512505184006)],[63,127,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨18,6272321925468,0,42574861360910,[(11, 29571925468)],[75,79,95,107,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,6264928944101,0,42537896454075,[(75, 36964906835),(15, 36964906835)],[79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,14785962734,0,5037038565873,[(79, 37500857888202),(31, 44357888202)],[95,127,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨21,11191072789469,0,83263653371651,[(75, -24593754320005),(43, 36964906835)],[107,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,11183679808102,0,83219295483449,[(107, 44357888202),(79, -29512505184006),(47, 44357888202)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,4933536826735,0,39468294613880,[(111, 43751000869569),(95, -34431256048007),(63, 51750869569)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨24,6250142981367,0,50001143850936,[(111, 34534757787145)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 50001143850936),(127, 39468294613880)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,239]⟩
def initial : Sparse.Cells := [(25, 133, 754334948390353),(24, 37, -1364997381724711),(23, 96, -3519666275302048),(22, 37, -2642783419849076),(21, 8, -545791283907728),(20, 22, -327135366895848),(19, 11, -532377870218146),(18, 3, -144141515618803),(17, 37, -1412961669849076),(16, 8, -314809533907728),(15, 18, -1241130013792388),(14, 5, -328053329863085),(13, 5, -328053329863085),(12, 2, -124857231950802),(11, 11, -207754870218146),(10, 3, -69228515618803),(9, 8, -388642968574528),(8, 2, -90181656569330),(7, 3, -144230231395207),(6, 1, -45113007228766),(5, 3, -144230231395207),(4, 1, -45113007228766),(3, 2, -95344726766796),(2, 1, -45127793191500),(1, 1, -45127793191500),(0, 1, -45135186172867)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,69,[]⟩]
def batchB001 : List Choice := [⟨3,51,[]⟩]
def batchB002 : List Choice := [⟨5,65,[]⟩]
def batchB003 : List Choice := [⟨7,36,[]⟩,⟨9,31,[]⟩,⟨11,8,[]⟩]
def batchB006 : List Choice := [⟨13,20,[]⟩,⟨15,10,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB006)))⟩
end NOTTKernel.R04301

namespace NOTTKernel.R04301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04301

namespace NOTTKernel.R04301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04301

namespace NOTTKernel.R04301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04301

namespace NOTTKernel.R04301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04301

namespace NOTTKernel.R04301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04301

namespace NOTTKernel.R04301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04301

namespace NOTTKernel.R04301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04301

namespace NOTTKernel.R04301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04301

namespace NOTTKernel.R04301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB006)))
end NOTTKernel.R04301

namespace NOTTKernel.R04301
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,11,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04301
