import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,31,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027189980671,[],[[36834396337280000,7,3,4],[52601946143500000,3,5,6,5],[1234803809562000000000,5,4,6],[23799146216500000,7,6,7],[217582247362400000,6,7],[33987475840000000,1,0],[33987475840000000,1,1],[33987475840000000,1,2],[33987475840000000,1,3],[33987475840000000,1,4],[33987475840000000,1,5],[33987475840000000,1,6],[33987475840000000,1,7]]⟩
def wire : List Int := (([8,7,-18496241823430,26,0,0,0,2203012454293,0,0,1,1,0,2199613706709,0,1,0,3398747584,2,1,0,2199613706709,0,1,0,3398747584,3,2,1,2990094228384,0,2,2,-1580961043350,1,-1580961043350,5,2,1,2196214959125,0,1,1,6797495168,7,3,1,5185938021240] ++ ([0,2,5,-8969169186345,3,-6587531378568,15,4,1,583580718965,0,1,7,18409429209100,23,4,1,6396371288260,0,1,7,-4841733068080,31,5,1,1794013985985,0,2,23,23011786511375,15,-6052166335100,39,4,1,4607600002308,0,1,7,2313352075728,47,5,1,5242700033,0,2,39,23011786511375] ++ [15,2891690094660,55,5,1,5818033269328,0,2,39,-6052166335100,23,2891690094660,63,6,1,1215675967053,0,3,55,27614143813650,47,-7262599602120,31,3470028113592,95,6,1,579996108537,0,1,31,7284107264688,127,7,1,1658089605,0,2,95,4048366132524,63,8498125142136,131,3,1,2988436138779,0,1])) ++ ([3,4974268815,135,4,1,5184279931635,0,2,131,-8783375171424,7,6632358420,143,5,1,581922629360,0,2,135,23011786511375,15,8290448025,151,5,1,6394713198655,0,2,135,-6052166335100,23,8290448025,159,6,1,1792355896380,0,3,151,27614143813650,143,-7262599602120,31,9948537630,167,5,1,4605941912703] ++ ([0,2,135,2891690094660,39,8290448025,175,6,1,3584610428,0,3,167,27614143813650,143,3470028113592,47,9948537630,183,6,1,5816375179723,0,3,167,-7262599602120,151,3470028113592,55,9948537630,191,7,1,1214017877448,0,4,183,32216501115925,175,-8473032869140,159,4048366132524,63,11606627235,223,7,1,578338018932] ++ [0,2,159,8498125142136,95,11606627235,255,8,1,0,0,3,223,4626704151456,191,9712143019584,127,13264716840])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,131,135,143,151,159,167,175,183,191,223,255],26,255,-18496241823430,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2203012454293,0,13590936617023,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,131,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨1,2199613706709,0,13587537869439,[(0, 3398747584)],[1,3,5,7,15,23,31,39,47,55,63,95,127,131,135,143,151,159,167,175,183,191,223,255]⟩] [⟨2,2199613706709,0,14381417138698,[(0, 3398747584)],[2,3,7,15,23,31,39,47,55,63,95,127,131,135,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend [⟨3,2990094228384,0,15962378182048,[(2, -1580961043350),(1, -1580961043350)],[3,7,15,23,31,39,47,55,63,95,127,131,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2196214959125,0,13580740374271,[(1, 6797495168)],[5,7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5185938021240,0,22549909560616,[(5, -8969169186345),(3, -6587531378568)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,583580718965,0,4140480351516,[(7, 18409429209100)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6396371288260,0,34357524625427,[(7, -4841733068080)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,1794013985985,0,11345738114052,[(23, 23011786511375),(15, -6052166335100)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨9,4607600002308,0,24260576768231,[(7, 2313352075728)],[39,47,55,63,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5242700033,0,1248790256856,[(39, 23011786511375),(15, 2891690094660)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,5818033269328,0,36125533672626,[(39, -6052166335100),(23, 2891690094660)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,1215675967053,0,8511389858976,[(55, 27614143813650),(47, -7262599602120),(31, 3470028113592)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,579996108537,0,4061630849364,[(31, 7284107264688)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,1658089605,0,13264716840,[(95, 4048366132524),(63, 8498125142136)],[127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,2988436138779,0,18937549603987,[(3, 4974268815)],[131,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,5184279931635,0,27720924775411,[(131, -8783375171424),(7, 6632358420)],[135,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,581922629360,0,4709138264036,[(135, 23011786511375),(15, 8290448025)],[143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,6394713198655,0,40738973107242,[(135, -6052166335100),(23, 8290448025)],[151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1792355896380,0,13124829293592,[(151, 27614143813650),(143, -7262599602120),(31, 9948537630)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,4605941912703,0,28853253964094,[(135, 2891690094660),(39, 8290448025)],[167,175,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,3584610428,0,1239110150444,[(167, 27614143813650),(143, 3470028113592),(47, 9948537630)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5816375179723,0,41928644135509,[(167, -7262599602120),(151, 3470028113592),(55, 9948537630)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1214017877448,0,9712143019584,[(183, 32216501115925),(175, -8473032869140),(159, 4048366132524),(63, 11606627235)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,578338018932,0,4626704151456,[(159, 8498125142136),(95, 11606627235)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 4626704151456),(191, 9712143019584),(127, 13264716840)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,39,47,55,63,95,127,131,135,143,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(25, 136, 483900949296020),(24, 28, -59272200744203),(23, 84, -426156473719788),(22, 22, -670721574383932),(21, 22, -19689030622892),(20, 8, -197816906448893),(19, 22, -220031414649516),(18, 8, -264001444029117),(17, 8, -48928192965202),(16, 5, -138462398730901),(15, 2, -40137659700762),(14, 24, 23643540670027),(13, 6, -26269178985089),(12, 18, -127343729698476),(11, 6, -178622343223478),(10, 6, -21676997852513),(9, 3, -73837829535367),(8, 6, -69973822573217),(7, 3, -95303084966791),(6, 3, -25549598135251),(5, 3, -80777885762551),(4, 1, -18486045580678),(3, 2, -40147608238392),(2, 1, -18492843075846),(1, 1, -18492843075846),(0, 1, -18496241823430)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,18,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,3,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10169

namespace NOTTKernel.R10169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10169

namespace NOTTKernel.R10169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10169

namespace NOTTKernel.R10169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10169

namespace NOTTKernel.R10169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10169

namespace NOTTKernel.R10169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10169

namespace NOTTKernel.R10169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,31,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10169
