import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,47,239],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015295618179,[],[[476254608492800000,4,4,5],[52374539150720000000,32,8,100,997,9970,5],[16995131310000000,1,0],[16995131310000000,1,1],[16995131310000000,1,2],[16995131310000000,1,3],[16995131310000000,1,4],[16995131310000000,1,5],[16995131310000000,1,6],[16995131310000000,1,7],[16995131310000000,1,8]]⟩
def wire : List Int := (([9,7,-50462541502474,24,0,0,0,5252749533249,0,0,1,1,0,5251050020118,0,1,0,1699513131,2,1,0,5251050020118,0,1,0,1699513131,3,2,1,5249350506987,0,2,2,3399026262,1,3399026262,5,2,1,5596063861970,0,1,1,-690027683704,7,3,1,5594364348839] ++ [0,2,5,5098539393,3,-1035041525556,11,3,1,5594364348839,0,1,3,-1035041525556,15,4,1,5939378190691,0,2,11,-1380055367408,7,-1380055367408,21,3,1,485104908929,0,1,5,15332876859123,23,4,1,483405395798,0,2,21,6798052524,7,20443835812164,31,5,1,828419237650,0,2]) ++ ([23,-1725069209260,15,25554794765205,43,4,1,10008497565654,0,1,11,-17656532867260,47,5,1,10353511407506,0,2,43,-1725069209260,15,-22070666084075,63,6,1,5242552454465,0,2,47,30665753718246,31,-26484799300890,79,5,1,5937678677560,0,1,15,8497565655,95,6,1,826719724519,0,2,79,30665753718246] ++ ([31,10197078786,111,6,1,10351811894375,0,2,79,-26484799300890,47,10197078786,127,7,1,5240852941334,0,3,111,35776712671287,95,-30898932517705,63,11896591917,175,6,1,10351811894375,0,1,47,10197078786,191,7,1,5240852941334,0,2,175,35776712671287,63,11896591917,239,7,1,10350112381244,0,2] ++ [175,11896591917,111,11896591917,255,8,1,5239153428203,0,3,239,40887671624328,191,13596105048,127,13596105048,495,8,1,5110958953041,0,1,239,41913227425624,511,9,1,0,0,2,495,45998630577369,255,47152380853827])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,495,511],24,511,-50462541502474,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5252749533249,0,29203519051770,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,495,511]⟩] [⟨1,5251050020118,0,29201819538639,[(0, 1699513131)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,495,511]⟩]) (HAppend.hAppend [⟨2,5251050020118,0,33964365623566,[(0, 1699513131)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,175,191,239,255,495,511]⟩] (HAppend.hAppend [⟨3,5249350506987,0,33960966597304,[(2, 3399026262),(1, 3399026262)],[3,7,11,15,23,31,43,47,63,79,95,111,127,175,191,239,255,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5596063861970,0,29891847222343,[(1, -690027683704)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5594364348839,0,34996008122860,[(5, 5098539393),(3, -1035041525556)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,5594364348839,0,40451980917753,[(3, -1035041525556)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255,495,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5939378190691,0,41832036285161,[(11, -1380055367408),(7, -1380055367408)],[15,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,485104908929,0,14558970363220,[(5, 15332876859123)],[21,23,31,63,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,483405395798,0,14552172310696,[(21, 6798052524),(7, 20443835812164)],[23,31,63,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,828419237650,0,16277241519956,[(23, -1725069209260),(15, 25554794765205)],[31,63,95,127,191,255,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨11,10008497565654,0,76118558059778,[(11, -17656532867260)],[43,47,63,111,127,175,191,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,10353511407506,0,77843627269038,[(43, -1725069209260),(15, -22070666084075)],[47,63,111,127,175,191,239,255,495,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,5242552454465,0,47177873550792,[(47, 30665753718246),(31, -26484799300890)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,5937678677560,0,46932798159416,[(15, 8497565655)],[79,95,111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,826719724519,0,16267044441170,[(79, 30665753718246),(31, 10197078786)],[95,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,10351811894375,0,82942689630162,[(79, -26484799300890),(47, 10197078786)],[111,127,239,255,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,5240852941334,0,47165976958875,[(111, 35776712671287),(95, -30898932517705),(63, 11896591917)],[127,255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,10351811894375,0,82942689630162,[(47, 10197078786)],[175,191,239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,5240852941334,0,47165976958875,[(175, 35776712671287),(63, 11896591917)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨20,10350112381244,0,87911858002993,[(175, 11896591917),(111, 11896591917)],[239,255,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,5239153428203,0,47152380853827,[(239, 40887671624328),(191, 13596105048),(127, 13596105048)],[255,511]⟩] (List.replicate 239 (default : Site)))) (HAppend.hAppend [⟨22,5110958953041,0,45998630577369,[(239, 41913227425624)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(495, 45998630577369),(255, 47152380853827)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,495]⟩
def initial : Sparse.Cells := [(23, 103, 365958985833255),(22, 19, -631912358116996),(21, 84, -3836902628741228),(20, 19, -1428263679203852),(19, 23, -1076991899283060),(18, 7, -516046109924429),(17, 42, -2109396557944668),(16, 12, -912443604525846),(15, 14, -382305672168756),(14, 5, -263973498096967),(13, 16, -811573123528312),(12, 7, -516117489475931),(11, 2, -138298034711794),(10, 9, -271752716372093),(9, 4, -128610427435836),(8, 1, -35817992813924),(7, 5, -264015985925242),(6, 2, -102984968977274),(5, 3, -154130740110928),(4, 1, -51150869673047),(3, 2, -100914885926162),(2, 1, -50460841989343),(1, 1, -50460841989343),(0, 1, -50462541502474)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,47,[]⟩]
def batchB001 : List Choice := [⟨5,86,[]⟩]
def batchB002 : List Choice := [⟨7,31,[]⟩,⟨11,7,[]⟩,⟨15,10,[]⟩]
def batchB005 : List Choice := [⟨21,49,[]⟩,⟨23,19,[]⟩,⟨31,6,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R08747

namespace NOTTKernel.R08747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08747

namespace NOTTKernel.R08747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08747

namespace NOTTKernel.R08747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08747

namespace NOTTKernel.R08747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08747

namespace NOTTKernel.R08747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08747

namespace NOTTKernel.R08747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08747

namespace NOTTKernel.R08747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08747

namespace NOTTKernel.R08747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R08747

namespace NOTTKernel.R08747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,47,239],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08747
