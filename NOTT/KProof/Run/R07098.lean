import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07098
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,85],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000000,[],[[1246816001644000000000,5,1,3],[34758750214690000,7,5,6],[2057877570741000000000,5,6,7],[900716977709000,12,4,6],[115935721421850000000,25,7,20,173],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6],[125000000000000000,1,7]]⟩
def wire : List Int := (([8,1,-18255773664896,25,0,0,0,3665530430080,0,0,1,1,1,3653030430080,0,1,0,12500000000,2,1,1,1159398426792,0,1,0,2506132003288,3,2,1,1146898426792,0,2,2,25000000000,1,5012264006576,5,2,1,6562336737408,0,1,1,-5818612614656,7,3,1,4056204734120] ++ [0,2,5,7518396009864,3,-8727918921984,11,3,1,2381214428436,0,1,3,-3702948004932,15,4,1,5290520735764,0,2,11,-11637225229312,7,-4937264006576,21,3,1,5649119759699,0,1,5,2739650933127,23,4,1,3142987756411,0,2,21,10024528013152,7,3652867910836,31,5,1,4377303758055,0,2]) ++ ([23,-6171580008220,15,4566084888545,47,5,1,938216977709,0,1,15,21761518790275,63,6,1,25000000000,0,2,47,5479301866254,31,26113822548330,69,3,1,6810673595104,0,1,5,-745010573088,71,4,1,4304541591816,0,2,69,10024528013152,7,-993347430784,79,5,1,5538857593460,0,2,71,-6171580008220] ++ ([15,-1241684288480,85,4,1,5897456617395,0,2,69,3652867910836,21,-993347430784,87,5,1,3391324614107,0,3,85,12530660016440,71,4566084888545,23,-1241684288480,95,6,1,4625640615751,0,3,87,-7405896009864,79,5479301866254,31,-1490021146176,111,6,1,1186553835405,0,2,79,26113822548330,47,-1490021146176,127,7] ++ [1,273336857696,0,3,111,6392518843963,95,30466126306385,63,-1738358003872,213,5,1,5624119759699,0,1,85,1366684288480,215,6,1,3117987756411,0,2,213,15036792019728,87,1640021146176,223,7,1,4352303758055,0,2,215,-8640212011508,95,1913358003872,255,8,1,0,0,2,223,34818430064440,127,2186694861568])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,213,215,223,255],25,255,-18255773664896,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3665530430080,0,14880116283269,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,213,215,223,255]⟩] [⟨1,3653030430080,0,17361248286557,[(0, 12500000000)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,213,215,223,255]⟩]) (HAppend.hAppend [⟨2,1159398426792,0,12373984279981,[(0, 2506132003288)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (HAppend.hAppend [⟨3,1146898426792,0,12348984279981,[(2, 25000000000),(1, 5012264006576)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6562336737408,0,30270289517513,[(1, -5818612614656)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,213,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4056204734120,0,22751893507649,[(5, 7518396009864),(3, -8727918921984)],[7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2381214428436,0,16051932284913,[(3, -3702948004932)],[11,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5290520735764,0,27689157514225,[(11, -11637225229312),(7, -4937264006576)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5649119759699,0,30415107410958,[(5, 2739650933127)],[21,23,31,63,85,87,95,127,213,215,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3142987756411,0,20390579397806,[(21, 10024528013152),(7, 3652867910836)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,4377303758055,0,26562159406026,[(23, -6171580008220),(15, 4566084888545)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,938216977709,0,5927638723950,[(15, 21761518790275)],[47,63,111,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,25000000000,0,448336857696,[(47, 5479301866254),(31, 26113822548330)],[63,127,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6810673595104,0,38545984258793,[(5, -745010573088)],[69,71,79,85,87,95,111,127,213,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,4304541591816,0,28521456245641,[(69, 10024528013152),(7, -993347430784)],[71,79,87,95,111,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5538857593460,0,34693036253861,[(71, -6171580008220),(15, -1241684288480)],[79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,5897456617395,0,37777585174529,[(69, 3652867910836),(21, -993347430784)],[85,87,95,127,213,215,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,3391324614107,0,25246925158089,[(85, 12530660016440),(71, 4566084888545),(23, -1241684288480)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,4625640615751,0,32652821167953,[(87, -7405896009864),(79, 5479301866254),(31, -1490021146176)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,1186553835405,0,8579213705531,[(79, 26113822548330),(47, -1490021146176)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,273336857696,0,2186694861568,[(111, 6392518843963),(95, 30466126306385),(63, -1738358003872)],[127,255]⟩] (HAppend.hAppend (List.replicate 85 (default : Site)) [⟨21,5624119759699,0,41215010072660,[(85, 1366684288480)],[213,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,3117987756411,0,26178218052932,[(213, 15036792019728),(87, 1640021146176)],[215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,4352303758055,0,34818430064440,[(215, -8640212011508),(95, 1913358003872)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 34818430064440),(127, 2186694861568)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,213,215,223]⟩
def initial : Sparse.Cells := [(24, 96, 943455491045763),(23, 40, -832338376208411),(22, 12, -143384610526483),(21, 2, -40736243142053),(20, 56, 260601752428766),(19, 14, -50035779368695),(18, 28, -638845245652248),(17, 10, -149122162885646),(16, 2, -43469611719013),(15, 9, -249014901282432),(14, 4, -80717390565424),(13, 1, -24806896852640),(12, 14, 31272989109655),(11, 5, -28595175290353),(10, 9, -202552747866232),(9, 4, -63294083034349),(8, 1, -21322235346425),(7, 5, -137402769241728),(6, 2, -36361547329792),(5, 3, -62954979433584),(4, 1, -24061886279552),(3, 2, -28955651319928),(2, 1, -15749641661608),(1, 1, -18243273664896),(0, 1, -18255773664896)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07098

namespace NOTTKernel.R07098
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07098

namespace NOTTKernel.R07098
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07098

namespace NOTTKernel.R07098
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07098

namespace NOTTKernel.R07098
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07098

namespace NOTTKernel.R07098
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07098

namespace NOTTKernel.R07098
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,85],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07098
