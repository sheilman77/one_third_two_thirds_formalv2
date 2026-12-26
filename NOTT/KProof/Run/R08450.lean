import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,5,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057600256360,[],[[184311910902800000,4,4,5],[34433025604710000,7,5,6],[17288513122800000000,1,7],[1721651280235000000000,5,6,7],[1270275770031000,13,3,5,6],[72000320450000000,1,0],[72000320450000000,1,1],[72000320450000000,1,2],[72000320450000000,1,3],[72000320450000000,1,4],[72000320450000000,1,5],[72000320450000000,1,6]]⟩
def wire : List Int := (([8,7,-12854849910021,29,0,0,0,1779251536592,0,0,1,1,0,1772051504547,0,1,0,7200032045,2,1,0,1772051504547,0,1,0,7200032045,3,2,1,1764851472502,0,2,2,14400064090,1,14400064090,5,2,1,4476514675281,0,1,1,-5408926341468,7,3,1,4603493714374] ++ ([0,2,5,-380937117279,3,-8515926725616,11,3,1,487375670426,0,1,3,3832427406228,15,4,1,3326017912298,0,2,11,-11354568967488,7,5109903208304,21,3,1,2492016463071,0,1,5,5953494636630,23,4,1,2618995502164,0,2,21,-507916156372,7,7937992848840,31,5,1,1341519700088,0,2] ++ [23,6387379010380,15,9922491061050,39,4,1,3276374078375,0,1,7,5308478543996,47,5,1,1998898276299,0,2,39,6387379010380,15,6635598179995,55,5,1,1291875866165,0,2,39,9922491061050,23,6635598179995,63,6,1,14400064089,0,3,55,7664854812456,47,11906989273260,31,7962717815994,69,3,1,4469314643237])) ++ (([0,1,5,21600096132,71,4,1,4596293682330,0,2,69,-507916156372,7,28800128176,79,5,1,3318817880254,0,2,71,6387379010380,15,36000160220,85,4,1,2484816431027,0,2,69,7937992848840,21,28800128176,87,5,1,2611795470120,0,3,85,-634895195465,71,9922491061050,23,36000160220,95,6] ++ [1,1334319668044,0,3,87,7664854812456,79,11906989273260,31,43200192264,103,5,1,3269174046331,0,2,71,6635598179995,39,36000160220,111,6,1,1991698244255,0,3,103,7664854812456,79,7962717815994,47,43200192264,119,6,1,1284675834121,0,3,103,11906989273260,87,7962717815994,55,43200192264,127,7,1,7200032045]) ++ ([0,4,119,8942330614532,111,13891487485470,95,9289837451993,63,50400224308,207,6,1,3311617848209,0,1,79,43200192270,223,7,1,1327119635999,0,2,207,13891487485470,95,50400224315,239,7,1,1984498212210,0,2,207,9289837451993,111,50400224315,255,8,1,0,0,3,239,15875985697680,223,10616957087992] ++ [127,57600256360])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,207,223,239,255],29,255,-12854849910021,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1779251536592,0,10492667892587,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,1772051504547,0,10485467860542,[(0, 7200032045)],[1,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,207,223,239,255]⟩] [⟨2,1772051504547,0,10485467860542,[(0, 7200032045)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,1764851472502,0,10471067796452,[(2, 14400064090),(1, 14400064090)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4476514675281,0,19854031953377,[(1, -5408926341468)],[5,7,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4603493714374,0,22346446321959,[(5, -380937117279),(3, -8515926725616)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,487375670426,0,6638640390224,[(3, 3832427406228)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,3326017912298,0,17993209357712,[(11, -11354568967488),(7, 5109903208304)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2492016463071,0,13900537316747,[(5, 5953494636630)],[21,23,31,55,63,85,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2618995502164,0,14408453473119,[(21, -507916156372),(7, 7937992848840)],[23,31,55,63,87,95,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1341519700088,0,8070718296662,[(23, 6387379010380),(15, 9922491061050)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3276374078375,0,17695346354174,[(7, 5308478543996)],[39,47,55,63,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,1998898276299,0,12014989753928,[(39, 6387379010380),(15, 6635598179995)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1291875866165,0,7772855293124,[(39, 9922491061050),(23, 6635598179995)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,14400064089,0,108000480668,[(55, 7664854812456),(47, 11906989273260),(31, 7962717815994)],[63,127,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4469314643237,0,24265746340261,[(5, 21600096132)],[69,71,79,85,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,4596293682330,0,26885139747936,[(69, -507916156372),(7, 28800128176)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3318817880254,0,21254426981613,[(71, 6387379010380),(15, 36000160220)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,2484816431027,0,16327753491421,[(69, 7937992848840),(21, 28800128176)],[85,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,2611795470120,0,16962648686886,[(85, -634895195465),(71, 9922491061050),(23, 36000160220)],[87,95,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,1334319668044,0,9347437708353,[(87, 7664854812456),(79, 11906989273260),(31, 43200192264)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3269174046331,0,20906920144152,[(71, 6635598179995),(39, 36000160220)],[103,111,119,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,1991698244255,0,13949087741830,[(103, 7664854812456),(79, 7962717815994),(47, 43200192264)],[111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1284675834121,0,8999930870892,[(103, 11906989273260),(87, 7962717815994),(55, 43200192264)],[119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,7200032045,0,57600256360,[(119, 8942330614532),(111, 13891487485470),(95, 9289837451993),(63, 50400224308)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,3311617848209,0,24508444573462,[(79, 43200192270)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,1327119635999,0,10616957087992,[(207, 13891487485470),(95, 50400224315)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1984498212210,0,15875985697680,[(207, 9289837451993),(111, 50400224315)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 15875985697680),(223, 10616957087992),(127, 57600256360)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,207,223,239]⟩
def initial : Sparse.Cells := [(28, 170, 958418388551412),(27, 33, -249628210555276),(26, 37, -147156101280950),(25, 9, -140590979278940),(24, 100, 432707734472494),(23, 24, -89239676118612),(22, 24, -193855373727833),(21, 7, -98752395893982),(20, 28, -132999715652060),(19, 10, -114332334154236),(18, 2, -22571264729110),(17, 9, -140979781009370),(16, 4, -79992358310883),(15, 1, -18234976123312),(14, 24, 39465811531755),(13, 7, -39433450489002),(12, 8, -79787242393731),(11, 3, -45410430783739),(10, 9, -61887853802730),(9, 4, -50332885608393),(8, 1, -12303081582814),(7, 5, -86716939541107),(6, 2, -18001644815316),(5, 3, -61335866415727),(4, 1, -18256576219444),(3, 2, -25666499627772),(2, 1, -12847649877976),(1, 1, -12847649877976),(0, 1, -12854849910021)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08450

namespace NOTTKernel.R08450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08450

namespace NOTTKernel.R08450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08450

namespace NOTTKernel.R08450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08450

namespace NOTTKernel.R08450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08450

namespace NOTTKernel.R08450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08450

namespace NOTTKernel.R08450
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,5,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08450
