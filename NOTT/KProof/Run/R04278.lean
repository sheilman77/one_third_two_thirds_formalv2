import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,9,107],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058217195040,[],[[50000000000000000,7,4,5],[49345303546210000000,1,7],[72746794759000000000,5,5,7],[72771493800000000,1,0],[72771493800000000,1,1],[72771493800000000,1,2],[72771493800000000,1,3],[72771493800000000,1,4],[72771493800000000,1,5],[72771493800000000,1,6]]⟩
def wire : List Int := (([8,2,-44794492774049,29,0,0,0,4985470400281,0,0,1,1,0,4978193250901,0,1,0,7277149380,2,1,1,4978193250901,0,1,0,7277149380,3,2,1,6286412896280,0,2,2,-2616439290758,1,-2616439290758,5,2,1,4970916101521,0,1,1,14554298760,7,3,1,6279135746900] ++ ([0,2,5,-3924658936137,3,21831448140,9,2,1,4970916101521,0,1,1,14554298760,11,3,1,6279135746900,0,2,9,-3924658936137,3,21831448140,13,3,1,4963638952141,0,2,9,21831448140,5,21831448140,15,4,1,6271858597520,0,3,13,-5232878581516,11,29108597520,7,29108597520,23,4] ++ [1,29108597520,0,1,7,25000108597520,31,5,1,21831448140,0,2,23,36385746900,15,31250135746900,35,3,1,11133642157382,0,1,3,-14541687783306,39,4,1,11126365008002,0,2,35,29108597520,7,-19388917044408,43,4,1,11126365008002,0,2,35,29108597520,11,-19388917044408,47,5,1,11119087858622])) ++ ([0,3,43,36385746900,39,36385746900,15,-24236146305510,55,5,1,4876337858622,0,2,39,31250135746900,23,-24236146305510,63,6,1,4869060709242,0,3,55,43662896280,47,37500162896280,31,-29083375566612,73,3,1,4963638952141,0,1,9,21831448140,75,4,1,6271858597520,0,2,73,-5232878581516,11,29108597520] ++ ([77,4,1,4956361802761,0,2,73,29108597520,13,29108597520,79,5,1,6264581448140,0,3,77,-6541098226895,75,36385746900,15,36385746900,95,6,1,14554298760,0,2,79,37500162896280,31,43662896280,107,5,1,11119087858622,0,2,75,-24236146305510,43,36385746900,111,6,1,11111810709242,0,3] ++ [107,43662896280,79,-29083375566612,47,43662896280,127,7,1,4861783559862,0,3,111,43750190045660,95,-33930604827714,63,50940045660,235,6,1,6257304298760,0,1,107,29170701359172,239,7,1,6250027149380,0,2,235,50940045660,111,34032484919034,255,8,1,0,0,2,239,50000217195040,127,38894268478896])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,235,239,255],29,255,-44794492774049,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4985470400281,0,26140993403885,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,235,239,255]⟩] (HAppend.hAppend [⟨1,4978193250901,0,26133716254505,[(0, 7277149380)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,235,239,255]⟩] [⟨2,4978193250901,0,27449213049264,[(0, 7277149380)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,235,239,255]⟩])) (HAppend.hAppend [⟨3,6286412896280,0,30065652340022,[(2, -2616439290758),(1, -2616439290758)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,235,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4970916101521,0,26119161955745,[(1, 14554298760)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6279135746900,0,30043820891882,[(5, -3924658936137),(3, 21831448140)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4970916101521,0,31046415160986,[(1, 14554298760)],[9,11,13,15,31,43,47,63,73,75,77,79,95,107,111,127,235,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6279135746900,0,36286570891882,[(9, -3924658936137),(3, 21831448140)],[11,15,31,43,47,63,75,79,95,107,111,127,235,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4963638952141,0,31024583712846,[(9, 21831448140),(5, 21831448140)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6271858597520,0,36257462294362,[(13, -5232878581516),(11, 29108597520),(7, 29108597520)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,29108597520,0,5043712294362,[(7, 25000108597520)],[23,31,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,21831448140,0,5007326547462,[(23, 36385746900),(15, 31250135746900)],[31,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,11133642157382,0,70268115765256,[(3, -14541687783306)],[35,39,43,47,55,63,107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,11126365008002,0,70239007167736,[(35, 29108597520),(7, -19388917044408)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,11126365008002,0,76481757167736,[(35, 29108597520),(11, -19388917044408)],[43,47,63,107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,11119087858622,0,76445371420836,[(43, 36385746900),(39, 36385746900),(15, -24236146305510)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4876337858622,0,38988871420836,[(39, 31250135746900),(23, -24236146305510)],[55,63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4869060709242,0,38945208524556,[(55, 43662896280),(47, 37500162896280),(31, -29083375566612)],[63,127,255]⟩] (List.replicate 9 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4963638952141,0,35951836918087,[(9, 21831448140)],[73,75,77,79,95,107,111,127,235,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,6271858597520,0,42500212294362,[(73, -5232878581516),(11, 29108597520)],[75,79,95,107,111,127,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,4956361802761,0,35922728320567,[(73, 29108597520),(13, 29108597520)],[77,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,6264581448140,0,42463826547462,[(77, -6541098226895),(75, 36385746900),(15, 36385746900)],[79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,14554298760,0,4963663651182,[(79, 37500162896280),(31, 43662896280)],[95,127,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,11119087858622,0,79221858599872,[(75, -24236146305510),(43, 36385746900)],[107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨24,11111810709242,0,82644458524556,[(107, 43662896280),(79, -29083375566612),(47, 43662896280)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,4861783559862,0,38894268478896,[(111, 43750190045660),(95, -33930604827714),(63, 50940045660)],[127,255]⟩] (HAppend.hAppend (List.replicate 107 (default : Site)) [⟨26,6257304298760,0,50051157240700,[(107, 29170701359172)],[235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,6250027149380,0,50000217195040,[(235, 50940045660),(111, 34032484919034)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 50000217195040),(127, 38894268478896)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,235,239]⟩
def initial : Sparse.Cells := [(28, 156, 870737655992744),(27, 51, -1938457246737991),(26, 9, -353043880650607),(25, 105, -3824714364500385),(24, 42, -3015236193097752),(23, 9, -615580192883155),(22, 26, -375506241760237),(21, 15, -733423879148667),(20, 3, -134165163840747),(19, 4, -193357349863345),(18, 1, -44750829877769),(17, 37, -1391168967728972),(16, 8, -310378588118360),(15, 18, -1231160385766310),(14, 5, -325460186532270),(13, 5, -325460186532270),(12, 2, -123890685397466),(11, 11, -205065097914850),(10, 3, -68460641404060),(9, 8, -386714699726690),(8, 2, -89501659755538),(7, 3, -143460967196620),(6, 1, -44772661325909),(5, 3, -143460967196620),(4, 1, -44772661325909),(3, 2, -94807309830854),(2, 1, -44787215624669),(1, 1, -44787215624669),(0, 1, -44794492774049)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,69,[]⟩]
def batchB001 : List Choice := [⟨3,51,[]⟩]
def batchB002 : List Choice := [⟨5,66,[]⟩]
def batchB003 : List Choice := [⟨7,36,[]⟩,⟨9,26,[]⟩,⟨11,8,[]⟩,⟨13,15,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,13,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨73,5,[]⟩,⟨75,3,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨235,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB008)))⟩
end NOTTKernel.R04278

namespace NOTTKernel.R04278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04278

namespace NOTTKernel.R04278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04278

namespace NOTTKernel.R04278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04278

namespace NOTTKernel.R04278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04278

namespace NOTTKernel.R04278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04278

namespace NOTTKernel.R04278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04278

namespace NOTTKernel.R04278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04278

namespace NOTTKernel.R04278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04278

namespace NOTTKernel.R04278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB008)))
end NOTTKernel.R04278

namespace NOTTKernel.R04278
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,9,107],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04278
