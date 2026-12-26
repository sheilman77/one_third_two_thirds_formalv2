import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,7,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033503177615,[],[[7481475665300000,4,1,2],[134850596997500000,4,3,4],[27218512699000000,7,4,5],[303910096209200000,4,5,6],[16144692480520000000,1,7],[1205445690529000000000,5,6,7],[41878972020000000,1,0],[41878972020000000,1,1],[41878972020000000,1,2],[41878972020000000,1,3],[41878972020000000,1,4],[41878972020000000,1,5],[41878972020000000,1,6]]⟩
def wire : List Int := (([8,7,-12626341529509,29,0,0,0,1649231042745,0,0,1,1,0,1650489659828,0,1,0,-1258617083,2,1,0,1564781874606,0,1,0,84449168139,3,2,1,1664211726304,0,2,2,-198859703396,1,-27444132952,5,2,1,2711603922784,0,1,1,-2122228525912,7,3,1,4152018229830] ++ ([0,2,5,-4321242921138,3,-7463419510578,11,3,1,213346624513,0,1,3,4352595305373,15,4,1,2701153128039,0,2,11,-9951226014104,7,5803460407164,21,3,1,559383357910,0,1,5,6456661694622,23,4,1,1999797664956,0,2,21,-5761657228184,7,8608882259496,31,5,1,548932563165,0,2] ++ [23,7254325508955,15,10761102824370,37,3,1,2168919783350,0,1,5,1628052418302,39,4,1,3609334090396,0,2,37,-5761657228184,7,2170736557736,47,5,1,2158468988605,0,2,39,7254325508955,15,2713420697170,53,4,1,16699218476,0,2,37,8608882259496,21,2170736557736,55,5,1,1457113525522,0,3])) ++ (([53,-7202071535230,39,10761102824370,23,2713420697170,63,6,1,6248423731,0,3,55,8705190610746,47,12913323389244,31,3256104836604,71,4,1,4554793363622,0,1,7,-1611100535168,79,5,1,3103928261831,0,2,71,7254325508955,15,-2013875668960,87,5,1,2402572798748,0,2,71,10761102824370,23,-2013875668960,95,6] ++ [1,951707696957,0,3,87,8705190610746,79,12913323389244,31,-2416650802752,103,5,1,4012109224188,0,2,71,2713420697170,39,-2013875668960,111,6,1,2561244122397,0,3,103,8705190610746,79,3256104836604,47,-2416650802752,119,6,1,1859888659314,0,3,103,12913323389244,87,3256104836604,55,-2416650802752,127,7,1,409023557523]) ++ ([0,4,119,10156055712537,111,15065543954118,95,3798788976038,63,-2819425936544,215,6,1,1993549241225,0,1,87,2454141345138,223,7,1,542684139434,0,2,215,10156055712537,95,2863164902661,247,7,1,1450865101791,0,2,215,3798788976038,119,2863164902661,255,8,1,0,0,3,247,11606920814328,223,4341473115472] ++ [127,3272188460184])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,215,223,247,255],29,255,-12626341529509,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1649231042745,0,8459792708519,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,1650489659828,0,8461051325602,[(0, -1258617083)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] [⟨2,1564781874606,0,8672479772487,[(0, 84449168139)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend [⟨3,1664211726304,0,8871339475883,[(2, -198859703396),(1, -27444132952)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2711603922784,0,10583279851514,[(1, -2122228525912)],[5,7,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4152018229830,0,19572075128695,[(5, -4321242921138),(3, -7463419510578)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,213346624513,0,4518744170510,[(3, 4352595305373)],[11,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,2701153128039,0,14469970184614,[(11, -9951226014104),(7, 5803460407164)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,559383357910,0,4126618156892,[(5, 6456661694622)],[21,23,31,53,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1999797664956,0,10963192869199,[(21, -5761657228184),(7, 8608882259496)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,548932563165,0,3708867360244,[(23, 7254325508955),(15, 10761102824370)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,2168919783350,0,10564763858652,[(5, 1628052418302)],[37,39,47,53,55,63,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,3609334090396,0,19919055958756,[(37, -5761657228184),(7, 2170736557736)],[39,47,55,63,103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2158468988605,0,13366085912884,[(39, 7254325508955),(15, 2713420697170)],[47,63,111,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,16699218476,0,1955881599156,[(37, 8608882259496),(21, 2170736557736)],[53,55,63,119,127,247,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1457113525522,0,9157953134386,[(53, -7202071535230),(39, 10761102824370),(23, 2713420697170)],[55,63,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,6248423731,0,452762523640,[(55, 8705190610746),(47, 12913323389244),(31, 3256104836604)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4554793363622,0,26537270871338,[(7, -1611100535168)],[71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3103928261831,0,19984300825466,[(71, 7254325508955),(15, -2013875668960)],[79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2402572798748,0,15776168046968,[(71, 10761102824370),(23, -2013875668960)],[87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,951707696957,0,7070977436222,[(87, 8705190610746),(79, 12913323389244),(31, -2416650802752)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4012109224188,0,26341567561965,[(71, 2713420697170),(39, -2013875668960)],[103,111,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,2561244122397,0,18337732414302,[(103, 8705190610746),(79, 3256104836604),(47, -2416650802752)],[111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1859888659314,0,13428244172721,[(103, 12913323389244),(87, 3256104836604),(55, -2416650802752)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,409023557523,0,3272188460184,[(119, 10156055712537),(111, 15065543954118),(95, 3798788976038),(63, -2819425936544)],[127,255]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1993549241225,0,14497528828009,[(87, 2454141345138)],[215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,542684139434,0,4341473115472,[(215, 10156055712537),(95, 2863164902661)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨27,1450865101791,0,11606920814328,[(215, 3798788976038),(119, 2863164902661)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(247, 11606920814328),(223, 4341473115472),(127, 3272188460184)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(28, 162, 525473266681058),(27, 31, -200171583313896),(26, 31, -50247018686400),(25, 7, -70442097738062),(24, 100, -45727189160846),(23, 24, -225036966071964),(22, 24, -309538566801881),(21, 7, -135907179917228),(20, 24, -119613268599961),(19, 7, -87621087154028),(18, 8, -131109793881935),(17, 3, -64227008564612),(16, 28, -9083788888440),(15, 10, -90528188554124),(14, 2, -10635324414852),(13, 9, -107756908746004),(12, 4, -71764930768286),(11, 1, -13121776254202),(10, 9, -43375451728404),(9, 4, -47621884386686),(8, 1, -8293166977882),(7, 5, -78576383499388),(6, 2, -16690605733564),(5, 3, -59393706959108),(4, 1, -14749828672504),(3, 2, -25395796344310),(2, 1, -12541892361370),(1, 1, -12627600146592),(0, 1, -12626341529509)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,4,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨11,3,[]⟩,⟨15,0,[]⟩,⟨21,6,[]⟩,⟨23,2,[]⟩,⟨31,2,[]⟩,⟨37,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08074

namespace NOTTKernel.R08074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08074

namespace NOTTKernel.R08074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08074

namespace NOTTKernel.R08074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08074

namespace NOTTKernel.R08074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08074

namespace NOTTKernel.R08074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08074

namespace NOTTKernel.R08074
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,7,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08074
