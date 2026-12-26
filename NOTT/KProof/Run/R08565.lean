import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,5,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046038712409,[],[[167118810199500000,4,4,5],[432328673657200000,4,5,6],[26578534736280000000,1,7],[1353426526857000000000,5,6,7],[57548390510000000,1,0],[57548390510000000,1,1],[57548390510000000,1,2],[57548390510000000,1,3],[57548390510000000,1,4],[57548390510000000,1,5],[57548390510000000,1,6]]⟩
def wire : List Int := (([8,7,-22762178819679,26,0,0,0,2698137346982,0,0,1,1,0,2692382507931,0,1,0,5754839051,2,1,0,2692382507931,0,1,0,5754839051,3,2,1,2686627668880,0,2,2,11509678102,1,11509678102,5,2,1,4476451963986,0,1,1,-3568138912110,7,3,1,4470697124935] ++ ([0,2,5,17264517153,3,-5352208368165,11,3,1,3117270598077,0,1,3,-1291928787591,15,4,1,4901340054132,0,2,11,-7136277824220,7,-1722571716788,21,3,1,2677846529115,0,1,5,5395816304613,23,4,1,2672091690064,0,2,21,23019356204,7,7194421739484,31,5,1,3102734619261,0,2] ++ [23,-2153214645985,15,8993027174355,43,4,1,23019356202,0,1,11,12377004967500,47,5,1,1807088812257,0,2,43,-8920347280275,15,15471256209375,63,6,1,8483377386,0,2,47,10791632609226,31,18565507451250,69,3,1,5772395533371,0,1,5,-3887830708155,71,4,1,5766640694320,0,2,69,23019356204])) ++ ([7,-5183774277540,79,5,1,6197283623517,0,2,71,-2153214645985,15,-6479717846925,85,4,1,3973790098500,0,2,69,7194421739484,21,-5183774277540,87,5,1,3968035259449,0,3,85,28774195255,71,8993027174355,23,-6479717846925,95,6,1,4398678188646,0,3,87,-2583857575182,79,10791632609226,31,-7775661416310,111,6] ++ ([1,3103032381642,0,2,79,18565507451250,47,-7775661416310,127,7,1,1304426946771,0,3,111,12590238044097,95,21659758693125,63,-9071604985695,207,6,1,4892856676746,0,1,79,7826561680626,223,7,1,3094251241875,0,2,207,12590238044097,95,9130988627397,239,7,1,1798605434871,0,2,207,21659758693125,111,9130988627397] ++ [255,8,1,0,0,3,239,14388843478968,223,24754009935000,127,10435415574168])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,207,223,239,255],26,255,-22762178819679,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2698137346982,0,14337436614486,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2692382507931,0,14331681775435,[(0, 5754839051)],[1,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,207,223,239,255]⟩] [⟨2,2692382507931,0,14331681775435,[(0, 5754839051)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,2686627668880,0,14320172097333,[(2, 11509678102),(1, 11509678102)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4476451963986,0,23194939054555,[(1, -3568138912110)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4470697124935,0,24970525133222,[(5, 17264517153),(3, -5352208368165)],[7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3117270598077,0,15612100884924,[(3, -1291928787591)],[11,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4901340054132,0,27626699407074,[(11, -7136277824220),(7, -1722571716788)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2677846529115,0,17799122749942,[(5, 5395816304613)],[21,23,31,63,85,87,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2672091690064,0,17776103393738,[(21, 23019356204),(7, 7194421739484)],[23,31,63,87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3102734619261,0,19929318039723,[(23, -2153214645985),(15, 8993027174355)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,23019356202,0,3235095917424,[(11, 12377004967500)],[43,47,63,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,1807088812257,0,12155443197699,[(43, -8920347280275),(15, 15471256209375)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,8483377386,0,1363810588473,[(47, 10791632609226),(31, 18565507451250)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,5772395533371,0,36734512626850,[(5, -3887830708155)],[69,71,79,85,87,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,5766640694320,0,38504343866466,[(69, 23019356204),(7, -5183774277540)],[71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,6197283623517,0,41591161069515,[(71, -2153214645985),(15, -6479717846925)],[79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,3973790098500,0,29540090887366,[(69, 7194421739484),(21, -5183774277540)],[85,87,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,3968035259449,0,29511316692111,[(85, 28774195255),(71, 8993027174355),(23, -6479717846925)],[87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,4398678188646,0,32095174267293,[(87, -2583857575182),(79, 10791632609226),(31, -7775661416310)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,3103032381642,0,23025653618265,[(79, 18565507451250),(47, -7775661416310)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,1304426946771,0,10435415574168,[(111, 12590238044097),(95, 21659758693125),(63, -9071604985695)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨22,4892856676746,0,36048602172093,[(79, 7826561680626)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,3094251241875,0,24754009935000,[(207, 12590238044097),(95, 9130988627397)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,1798605434871,0,14388843478968,[(207, 21659758693125),(111, 9130988627397)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 14388843478968),(223, 24754009935000),(127, 10435415574168)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(25, 122, 544261039705038),(24, 25, -228225330523415),(23, 37, -642387517233807),(22, 9, -248830134183212),(21, 60, -486870501557020),(20, 16, -320428842616680),(19, 28, -762537207014584),(18, 10, -249085953551556),(17, 2, -49130492727074),(16, 9, -319269189308846),(15, 4, -128242240794276),(14, 1, -30212393600893),(13, 16, -66675824267688),(12, 7, -113819590454914),(11, 2, -23319676245234),(10, 9, -195487229138606),(9, 4, -81824005730436),(8, 1, -20928746588125),(7, 5, -150015500696005),(6, 2, -48073686180234),(5, 3, -82501543716967),(4, 1, -26324562892738),(3, 2, -45489828605052),(2, 1, -22756423980628),(1, 1, -22756423980628),(0, 1, -22762178819679)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,17,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,11,[]⟩,⟨15,4,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,8,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08565

namespace NOTTKernel.R08565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08565

namespace NOTTKernel.R08565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08565

namespace NOTTKernel.R08565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08565

namespace NOTTKernel.R08565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08565

namespace NOTTKernel.R08565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08565

namespace NOTTKernel.R08565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,5,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08565
