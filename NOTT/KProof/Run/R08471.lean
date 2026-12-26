import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,11,75],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004210231967,[],[[213126210248000000,0,3,4],[356495932991400000,0,4,5],[401691776583100000,0,5,6],[1885702399100000,4,5,6],[2685300567790000000,1,7],[5262789960000000,1,0],[5262789960000000,1,1],[5262789960000000,1,2],[5262789960000000,1,3],[5262789960000000,1,4],[5262789960000000,1,5],[5262789960000000,1,6]]⟩
def wire : List Int := (([8,7,-5767128383204,25,0,0,0,272214009749,0,0,1,1,0,271687730753,0,1,0,526278996,2,1,0,271687730753,0,1,0,526278996,3,2,1,271161451757,0,2,2,1052557992,1,1052557992,5,2,1,271161451757,0,1,1,1052557992,7,3,1,272007964108] ++ [0,2,5,-2539537053,3,-2539537053,11,3,1,272007964108,0,1,3,-2539537053,15,4,1,272854476459,0,2,11,-3386049404,7,-3386049404,21,3,1,270635172761,0,1,5,2132840939468,23,4,1,271481685112,0,2,21,-3386049404,7,2133367218464,31,5,1,272328197463,0,2]) ++ ([23,-4232561755,15,2631394980,39,4,1,251251869775,0,1,7,3647983707246,47,5,1,252098382126,0,2,39,-4232561755,15,3668739801579,55,5,1,250725590779,0,2,39,2133893497460,23,103780471665,63,6,1,251572103130,0,3,55,-5079074106,47,3157673976,31,124536565998,75,4,1,288965917757] ++ ([0,1,11,3949085951235,79,5,1,289812430108,0,2,75,-4232561755,15,3932127997586,95,6,1,289286151112,0,2,79,3157673976,31,3915170043937,111,6,1,269056335775,0,2,79,3689495895912,47,-101747721894,127,7,1,268530056779,0,3,111,3683952972,95,145292660331,63,-118705675543,203,5] ++ [1,20435860978,0,1,75,1342650283895,207,6,1,21282373329,0,2,203,-5079074106,79,1611180340674,223,7,1,20756094333,0,2,207,3683952972,95,1879710397453,239,7,1,526278996,0,2,207,3710251990245,111,1879710397453,255,8,1,0,0,3,239,4210231968,223,166048754664,127,2148240454232])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255],25,255,-5767128383204,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,272214009749,0,2152355990198,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] [⟨1,271687730753,0,2151829711202,[(0, 526278996)],[1,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,271687730753,0,2151829711202,[(0, 526278996)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend [⟨3,271161451757,0,2150777153210,[(2, 1052557992),(1, 1052557992)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,271161451757,0,2150777153210,[(1, 1052557992)],[5,7,15,21,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,272007964108,0,2153316690263,[(5, -2539537053),(3, -2539537053)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,272007964108,0,2153316690263,[(3, -2539537053)],[11,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,272854476459,0,2156702739667,[(11, -3386049404),(7, -3386049404)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,270635172761,0,2124850126844,[(5, 2132840939468)],[21,23,31,55,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,271481685112,0,2128236176248,[(21, -3386049404),(7, 2133367218464)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,272328197463,0,2154071344687,[(23, -4232561755),(15, 2631394980)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,251251869775,0,1777940345772,[(7, 3647983707246)],[39,47,55,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,252098382126,0,1782172907527,[(39, -4232561755),(15, 3668739801579)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,250725590779,0,2024455704583,[(39, 2133893497460),(23, 103780471665)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,251572103130,0,2029534778689,[(55, -5079074106),(47, 3157673976),(31, 124536565998)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨15,288965917757,0,1507303917425,[(11, 3949085951235)],[75,79,95,111,127,203,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,289812430108,0,1780913048310,[(75, -4232561755),(15, 3932127997586)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,289286151112,0,2045759152117,[(79, 3157673976),(31, 3915170043937)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,269056335775,0,1883920629421,[(79, 3689495895912),(47, -101747721894)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,268530056779,0,2148240454232,[(111, 3683952972),(95, 145292660331),(63, -118705675543)],[127,255]⟩] (List.replicate 75 (default : Site)))) (HAppend.hAppend [⟨20,20435860978,0,164653633530,[(75, 1342650283895)],[203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,21282373329,0,169732707636,[(203, -5079074106),(79, 1611180340674)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,20756094333,0,166048754664,[(207, 3683952972),(95, 1879710397453)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,526278996,0,4210231968,[(207, 3710251990245),(111, 1879710397453)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 4210231968),(223, 166048754664),(127, 2148240454232)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239]⟩
def initial : Sparse.Cells := [(24, 104, 83909206797688),(23, 24, 54342707315630),(22, 25, 6594731277411),(21, 9, -2527808522785),(20, 2, -952705696278),(19, 55, -99433721211945),(18, 15, -4717408035585),(17, 16, -20985982135800),(16, 7, -12843207063013),(15, 2, -3638006264068),(14, 24, -73261336687404),(13, 7, -14083773999596),(12, 8, -16886690468804),(11, 3, -6360316128069),(10, 9, -43401409186052),(9, 4, -14540260250567),(8, 1, -3632708606748),(7, 5, -28857375663365),(6, 2, -11536178166538),(5, 3, -17304267249807),(4, 1, -5765549546216),(3, 2, -11531099092432),(2, 1, -5766602104208),(1, 1, -5766602104208),(0, 1, -5767128383204)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,79,[]⟩]
def batchB001 : List Choice := [⟨5,59,[]⟩,⟨7,30,[]⟩]
def batchB003 : List Choice := [⟨11,27,[]⟩,⟨15,12,[]⟩,⟨21,21,[]⟩,⟨23,15,[]⟩,⟨31,6,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩]
def batchB010 : List Choice := [⟨55,2,[]⟩,⟨63,1,[]⟩,⟨75,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨203,19,[1,2,3,4,16,18]⟩,⟨207,1,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB010))⟩
end NOTTKernel.R08471

namespace NOTTKernel.R08471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08471

namespace NOTTKernel.R08471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08471

namespace NOTTKernel.R08471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08471

namespace NOTTKernel.R08471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08471

namespace NOTTKernel.R08471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08471

namespace NOTTKernel.R08471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08471

namespace NOTTKernel.R08471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08471

namespace NOTTKernel.R08471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB010))
end NOTTKernel.R08471

namespace NOTTKernel.R08471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,11,75],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08471
