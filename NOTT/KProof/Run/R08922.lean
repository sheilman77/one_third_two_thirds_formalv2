import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,43,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨75600000000000,756462454544084400,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,9,25,2,9,25,50,25,75],[[13076789132247120000000,0,6,7],[19436561670078000000000,15],[421352585751132000000000,32,8,100,997,9970,5],[513838382400000000000,1,0],[513838382400000000000,1,1],[513838382400000000000,1,2],[513838382400000000000,1,3],[513838382400000000000,1,4],[513838382400000000000,1,5],[513838382400000000000,1,6],[513838382400000000000,1,7],[513838382400000000000,1,8],[1,33,5,0,583096850102340000000000000],[1,34,5,1,583096850102340000000000000],[1,33,7,0,583096850102340000000000000],[1,34,7,1,194365616700780000000000000],[1,33,15,0,583096850102340000000000000],[1,34,15,1,116619370020468000000000000],[1,33,21,0,583096850102340000000000000],[1,34,21,1,583096850102340000000000000],[1,33,23,0,1166193700204680000000000000],[1,34,23,1,291548425051170000000000000],[1,33,31,0,1749290550307020000000000000],[1,34,31,1,194365616700780000000000000],[1,33,47,0,583096850102340000000000000],[1,34,47,1,83299550014620000000000000],[1,33,63,0,2332387400409360000000000000],[1,34,63,1,145774212525585000000000000],[1,33,95,0,1749290550307020000000000000],[1,34,95,1,194365616700780000000000000],[1,33,127,0,4081677950716380000000000000],[1,34,127,1,163267118028655200000000000],[1,33,175,0,583096850102340000000000000],[1,34,175,1,64788538900260000000000000],[1,33,191,0,2915484250511700000000000000],[1,34,191,1,116619370020468000000000000],[1,33,255,0,6997162201228080000000000000],[1,34,255,1,139943244024561600000000000],[1,33,447,0,2915484250511700000000000000],[1,34,447,1,116619370020468000000000000],[1,33,511,0,9912646451739780000000000000],[1,34,511,1,132168619356530400000000000]]⟩
def wire : List Int := (([9,7,-3607526093142,22,0,0,0,563461813747,0,0,1,1,0,562782133347,0,1,0,679680400,2,1,0,562782133347,0,1,0,679680400,3,2,1,562102452947,0,2,2,1359360800,1,1359360800,5,2,1,562102452947,-7712921297650,1,1,1359360800,7,3,1,561422772547] ++ [-2570973765884,2,5,2039041200,3,2039041200,11,3,1,561422772547,0,1,3,2039041200,15,4,1,560743092147,-1542584259530,2,11,2718721600,7,2718721600,21,3,1,561422772547,-7712921297650,1,5,2039041200,23,4,1,560743092147,-3856460648825,2,21,2718721600,7,2718721600,31,5,1,560063411747,-2570973765884,2]) ++ ([23,3398402000,15,3398402000,43,4,1,560743092147,0,1,11,2718721600,47,5,1,560063411747,-1101845899665,2,43,3398402000,15,3398402000,63,6,1,559383731347,-1928230324413,2,47,4078082400,31,4078082400,95,6,1,559383731347,-2570973765884,1,31,4078082400,127,7,1,558704050947,-2159617963342,2,95,4757762800] ++ ([63,4757762800,171,5,1,560063411747,0,1,43,1733132414202,175,6,1,559383731347,-856991255295,2,171,4078082400,47,1733812094602,191,7,1,558704050947,-1542584259530,2,175,4757762800,63,1734491775002,255,8,1,558024370547,-1851101111436,2,191,5437443200,127,5437443200,447,8,1,679680400,-1542584259530,1,191,4464194964376] ++ [511,9,1,0,-1748262160801,2,447,6117123600,255,5022219334923])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,171,175,191,255,447,511],22,511,-3607526093142,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,563461813747,0,5046687829323,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,171,175,191,255,447,511]⟩] [⟨1,562782133347,0,5046008148923,[(0, 679680400)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,171,175,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,562782133347,0,5046008148923,[(0, 679680400)],[2,3,7,11,15,23,31,43,47,63,95,127,171,175,191,255,447,511]⟩] (HAppend.hAppend [⟨3,562102452947,0,5044648788123,[(2, 1359360800),(1, 1359360800)],[3,7,11,15,23,31,43,47,63,95,127,171,175,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,562102452947,-7712921297650,5044648788123,[(1, 1359360800)],[5,7,15,21,23,31,47,63,95,127,175,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,561422772547,-2570973765884,5042609746923,[(5, 2039041200),(3, 2039041200)],[7,15,23,31,47,63,95,127,175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,561422772547,0,5042609746923,[(3, 2039041200)],[11,15,31,43,47,63,95,127,171,175,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,560743092147,-1542584259530,5039891025323,[(11, 2718721600),(7, 2718721600)],[15,31,47,63,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,561422772547,-7712921297650,5042609746923,[(5, 2039041200)],[21,23,31,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,560743092147,-3856460648825,5039891025323,[(21, 2718721600),(7, 2718721600)],[23,31,63,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,560063411747,-2570973765884,5036492623323,[(23, 3398402000),(15, 3398402000)],[31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,560743092147,0,5039891025323,[(11, 2718721600)],[43,47,63,127,171,175,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,560063411747,-1101845899665,5036492623323,[(43, 3398402000),(15, 3398402000)],[47,63,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,559383731347,-1928230324413,5032414540923,[(47, 4078082400),(31, 4078082400)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,559383731347,-2570973765884,5032414540923,[(31, 4078082400)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,558704050947,-2159617963342,5027656778123,[(95, 4757762800),(63, 4757762800)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨16,560063411747,0,4479147933176,[(43, 1733132414202)],[171,175,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,559383731347,-856991255295,4475069850776,[(171, 4078082400),(47, 1733812094602)],[175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,558704050947,-1542584259530,4470312087976,[(175, 4757762800),(63, 1734491775002)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,558024370547,-1851101111436,5022219334923,[(191, 5437443200),(127, 5437443200)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨20,679680400,-1542584259530,6117123600,[(191, 4464194964376)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,-1748262160801,0,[(447, 6117123600),(255, 5022219334923)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,95,127,171,175,191,255,447]⟩
def initial : Sparse.Cells := [(21, 75, 49370551509925),(20, 25, 26571241877650),(19, 50, -228464585203850),(18, 25, -85033632231750),(17, 9, -24484590430515),(16, 2, -3735193749880),(15, 25, -143702825132100),(14, 9, -55478039135634),(13, 16, -88343730066480),(12, 7, -32894237507649),(11, 2, -7201458578284),(10, 9, -55514741877234),(9, 4, -29828759751868),(8, 1, -11316369308392),(7, 5, -25716567743360),(6, 2, -7206896021484),(5, 3, -18523265329878),(4, 1, -11318408349592),(3, 2, -7210974103884),(2, 1, -3606846412742),(1, 1, -3606846412742),(0, 1, -3607526093142)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,63,[]⟩,⟨7,8,[]⟩,⟨11,4,[]⟩,⟨15,6,[]⟩]
def batchB005 : List Choice := [⟨21,17,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R08922

namespace NOTTKernel.R08922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08922

namespace NOTTKernel.R08922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08922

namespace NOTTKernel.R08922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08922

namespace NOTTKernel.R08922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08922

namespace NOTTKernel.R08922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08922

namespace NOTTKernel.R08922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R08922

namespace NOTTKernel.R08922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,43,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08922
