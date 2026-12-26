import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,5,69],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10087917195513,[],[[245489137105700000,4,5,6],[2454891371057000000000,5,6,7],[2635325886830000,12,4,6],[122744568552850000000,25,7,20,173],[109896494390000000,1,0],[109896494390000000,1,1],[109896494390000000,1,2],[109896494390000000,1,3],[109896494390000000,1,4],[109896494390000000,1,5],[109896494390000000,1,6],[109896494390000000,1,7]]⟩
def wire : List Int := (([8,1,-17199132176060,30,0,0,0,2542808566567,0,0,1,1,1,2531818917128,0,1,0,10989649439,2,1,1,2531818917128,0,1,0,10989649439,3,2,1,2520829267689,0,2,2,21979298878,1,21979298878,5,2,1,5154436730559,0,1,1,-5245235626862,7,3,1,5143447081120] ++ ([0,2,5,32968948317,3,-7867853440293,11,3,1,2688555710063,0,1,3,-503179327122,15,4,1,5311173523494,0,2,11,-10490471253724,7,-670905769496,21,3,1,2508121194290,0,1,5,7938946608807,23,4,1,2497131544851,0,2,21,43958597756,7,10585262145076,31,5,1,2664857987225,0,2] ++ [23,-838632211870,15,13231577681345,43,4,1,43958597755,0,1,11,10578388449232,47,5,1,2666576411186,0,2,43,-13113089067155,15,13222985561540,63,6,1,20260874917,0,2,47,15877893217614,31,15867582673848,69,3,1,5145165505081,0,1,5,27813676434,71,4,1,5134175855642,0,2,69,43958597756])) ++ (([7,37084901912,79,5,1,5301902298016,0,2,71,-838632211870,15,46356127390,85,4,1,2498849968812,0,2,69,10585262145076,21,37084901912,87,5,1,2487860319373,0,3,85,54948247195,71,13231577681345,23,46356127390,95,6,1,2655586761747,0,3,87,-1006358654244,79,15877893217614,31,55627352868,111,6] ++ [1,2657305185708,0,2,79,15867582673848,47,55627352868,127,7,1,10989649439,0,3,111,18524208753883,95,18512179786156,63,64898578346,197,4,1,5134175855642,0,1,69,43958597756,199,5,1,5123186206203,0,2,197,54948247195,71,54948247195,207,6,1,5290912648577,0,2,199,-1006358654244,79,65937896634]) ++ ([213,5,1,2487860319373,0,2,197,13231577681345,85,54948247195,215,6,1,2476870669934,0,3,213,65937896634,199,15877893217614,87,65937896634,223,7,1,2644597112308,0,3,215,-1174085096618,207,18524208753883,95,76927546073,239,7,1,2646315536269,0,2,207,18512179786156,111,76927546073,255,8,1,0] ++ [0,3,239,21170524290152,223,21156776898464,127,87917195512])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255],30,255,-17199132176060,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2542808566567,0,13025797994744,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255]⟩] (HAppend.hAppend [⟨1,2531818917128,0,13014808345305,[(0, 10989649439)],[1,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255]⟩] [⟨2,2531818917128,0,13014808345305,[(0, 10989649439)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2520829267689,0,12992829046427,[(2, 21979298878),(1, 21979298878)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5154436730559,0,23164671442399,[(1, -5245235626862)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5143447081120,0,25767028380912,[(5, 32968948317),(3, -7867853440293)],[7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2688555710063,0,13496008373549,[(3, -503179327122)],[11,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5311173523494,0,29251976129051,[(11, -10490471253724),(7, -670905769496)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2508121194290,0,15225724833592,[(5, 7938946608807)],[21,23,31,63,85,87,95,127,213,215,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2497131544851,0,15181766235836,[(21, 43958597756),(7, 10585262145076)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2664857987225,0,16020398447706,[(23, -838632211870),(15, 13231577681345)],[31,63,95,127,223,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,43958597755,0,2917619924317,[(11, 10578388449232)],[43,47,63,111,127,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2666576411186,0,16030708991472,[(43, -13113089067155),(15, 13222985561540)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,20260874917,0,152815773858,[(47, 15877893217614),(31, 15867582673848)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,5145165505081,0,28233948719695,[(5, 27813676434)],[69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,5134175855642,0,30825316008769,[(69, 43958597756),(7, 37084901912)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5301902298016,0,34477990199282,[(71, -838632211870),(15, 46356127390)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2498849968812,0,17648686574619,[(69, 10585262145076),(21, 37084901912)],[85,87,95,127,213,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,2487860319373,0,17593738327424,[(85, 54948247195),(71, 13231577681345),(23, 46356127390)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2655586761747,0,18600096981668,[(87, -1006358654244),(79, 15877893217614),(31, 55627352868)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,2657305185708,0,18612125949395,[(79, 15867582673848),(47, 55627352868)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,10989649439,0,87917195512,[(111, 18524208753883),(95, 18512179786156),(63, 64898578346)],[127,255]⟩]) (HAppend.hAppend (List.replicate 69 (default : Site)) [⟨22,5134175855642,0,33280207379825,[(69, 43958597756)],[197,199,207,213,215,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,5123186206203,0,35860585019460,[(197, 54948247195),(71, 54948247195)],[199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5290912648577,0,39680985652347,[(199, -1006358654244),(79, 65937896634)],[207,223,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨25,2487860319373,0,20048629698480,[(197, 13231577681345),(85, 54948247195)],[213,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,2476870669934,0,19982691801846,[(213, 65937896634),(199, 15877893217614),(87, 65937896634)],[215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,2644597112308,0,21156776898464,[(215, -1174085096618),(207, 18524208753883),(95, 76927546073)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,2646315536269,0,21170524290152,[(207, 18512179786156),(111, 76927546073)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 21170524290152),(223, 21156776898464),(127, 87917195512)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239]⟩
def initial : Sparse.Cells := [(29, 150, 1293573703660701),(28, 30, -280023622070805),(27, 60, -645724425925854),(26, 18, -194794720305228),(25, 3, -35297780678295),(24, 14, -349886339951856),(23, 5, -116805658358113),(22, 1, -22361605879293),(21, 60, 309524377314240),(20, 16, -190538639862301),(19, 28, -341402727774052),(18, 10, -122937940013132),(17, 2, -26277648974737),(16, 9, -228642329392229),(15, 4, -94718793714795),(14, 1, -22405564477049),(13, 16, 25698993622561),(12, 7, -105093946004780),(11, 2, -14181908211266),(10, 9, -123160556960589),(9, 4, -55163129052930),(8, 1, -14494431544676),(7, 5, -130800787466904),(6, 2, -35338685109730),(5, 3, -72468442541238),(4, 1, -22433378153483),(3, 2, -34332326455486),(2, 1, -17188142526621),(1, 1, -17188142526621),(0, 1, -17199132176060)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨197,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06986

namespace NOTTKernel.R06986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06986

namespace NOTTKernel.R06986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06986

namespace NOTTKernel.R06986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06986

namespace NOTTKernel.R06986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06986

namespace NOTTKernel.R06986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06986

namespace NOTTKernel.R06986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,5,69],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06986
