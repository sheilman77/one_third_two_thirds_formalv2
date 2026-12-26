import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056383983663,[],[[384596449121500000,3,4,5,4],[30770177543920000,7,6,7],[153850887719600000000,25,7,20,173],[70479979580000000,1,0],[70479979580000000,1,1],[70479979580000000,1,2],[70479979580000000,1,3],[70479979580000000,1,4],[70479979580000000,1,5],[70479979580000000,1,6],[70479979580000000,1,7]]⟩
def wire : List Int := (([8,1,-22941241749143,22,0,0,0,3133401738054,0,0,1,1,1,3126353740096,0,1,0,7047997958,2,1,1,3126353740096,0,1,0,7047997958,3,2,1,3884098504993,0,2,2,-1515489529794,1,-1515489529794,5,2,1,3119305742138,0,1,1,14095995916,7,3,1,4234725204718] ++ [0,2,5,-3346258387740,3,-1051880099175,15,4,1,4227677206760,0,1,7,28191991832,23,4,1,24038017863,0,1,7,16842748747420,31,5,1,16990019905,0,2,23,35239989790,15,21053435934275,47,5,1,8066593700017,0,1,15,-19194582466285,63,6,1,3855906513162,0,2,47,25264123121130]) ++ ([31,-23033498959542,111,6,1,4217735184813,0,1,47,23093151091224,127,7,1,7047997958,0,2,111,29474810307985,63,26942009606428,131,3,1,3877050507035,0,1,3,21143993874,135,4,1,4227677206760,0,2,131,-1402506798900,7,28191991832,143,5,1,4220629208802,0,2,135,35239989790,15,35239989790] ++ ([151,5,1,16990019905,0,2,135,21053435934275,23,35239989790,159,6,1,9942021947,0,3,151,42287987748,143,25264123121130,31,42287987748,175,6,1,8059545702059,0,2,143,-23033498959542,47,42287987748,191,7,1,3848858515204,0,3,175,29474810307985,159,-26872415452799,63,49335985706,239,7,1,4210687186855] ++ [0,2,175,26942009606428,111,49335985706,255,8,1,0,0,3,239,33685497494840,191,30790868121632,127,56383983664])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,131,135,143,151,159,175,191,239,255],22,255,-22941241749143,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3133401738054,0,17513614999925,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,131,135,143,151,159,175,191,239,255]⟩] [⟨1,3126353740096,0,17506567001967,[(0, 7047997958)],[1,3,5,7,15,23,31,47,63,111,127,131,135,143,151,159,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,3126353740096,0,18271359764822,[(0, 7047997958)],[2,3,7,15,23,31,47,63,111,127,131,135,143,151,159,175,191,239,255]⟩] (HAppend.hAppend [⟨3,3884098504993,0,19786849294616,[(2, -1515489529794),(1, -1515489529794)],[3,7,15,23,31,47,63,111,127,131,135,143,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3119305742138,0,17492471006051,[(1, 14095995916)],[5,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4234725204718,0,20838729393791,[(5, -3346258387740),(3, -1051880099175)],[7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4227677206760,0,25014176590856,[(7, 28191991832)],[15,31,47,63,111,127,143,159,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,24038017863,0,3995980646371,[(7, 16842748747420)],[23,31,63,127,151,159,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,16990019905,0,3960740656581,[(23, 35239989790),(15, 21053435934275)],[31,63,127,159,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,8066593700017,0,52262516711222,[(15, -19194582466285)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,3855906513162,0,26998393590092,[(47, 25264123121130),(31, -23033498959542)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨11,4217735184813,0,29531194291649,[(47, 23093151091224)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,7047997958,0,56383983664,[(111, 29474810307985),(63, 26942009606428)],[127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,3877050507035,0,23611669791956,[(3, 21143993874)],[131,135,143,151,159,175,191,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4227677206760,0,25014176590856,[(131, -1402506798900),(7, 28191991832)],[135,143,151,159,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4220629208802,0,29182575789963,[(135, 35239989790),(15, 35239989790)],[143,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,16990019905,0,3960740656581,[(135, 21053435934275),(23, 35239989790)],[151,159,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,9942021947,0,3918452668833,[(151, 42287987748),(143, 25264123121130),(31, 42287987748)],[159,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,8059545702059,0,60265678429617,[(143, -23033498959542),(47, 42287987748)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3848858515204,0,30790868121632,[(175, 29474810307985),(159, -26872415452799),(63, 49335985706)],[191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨20,4210687186855,0,33685497494840,[(175, 26942009606428),(111, 49335985706)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 33685497494840),(191, 30790868121632),(127, 56383983664)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,111,127,131,135,143,151,159,175,191,239]⟩
def initial : Sparse.Cells := [(21, 68, 376483313420220),(20, 14, -293638855574278),(19, 42, -1122943786637356),(18, 11, -524659768149100),(17, 22, -93920421248646),(16, 8, -50215336120143),(15, 8, -205749986109332),(14, 5, -128846999099831),(13, 2, -48857078574210),(12, 12, 27575921791582),(11, 3, -65489201053004),(10, 9, -237837394537221),(9, 3, -134768654326676),(8, 6, -40660115816683),(7, 3, -26741236661057),(6, 3, -77184906927821),(5, 3, -77269482903317),(4, 1, -22920097755269),(3, 2, -48899366561958),(2, 1, -22934193751185),(1, 1, -22934193751185),(0, 1, -22941241749143)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,21,[]⟩,⟨2,20,[]⟩,⟨3,19,[]⟩,⟨5,23,[]⟩]
def batchB004 : List Choice := [⟨7,22,[]⟩,⟨15,4,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,4,[]⟩,⟨143,0,[]⟩,⟨151,4,[]⟩,⟨159,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R07820

namespace NOTTKernel.R07820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07820

namespace NOTTKernel.R07820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07820

namespace NOTTKernel.R07820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07820

namespace NOTTKernel.R07820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07820

namespace NOTTKernel.R07820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07820

namespace NOTTKernel.R07820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R07820

namespace NOTTKernel.R07820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07820
