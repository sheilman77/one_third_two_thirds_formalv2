import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,15,191],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10073836690138,[],[[50000000000000000,7,6,7],[26807350632960000000,1,8],[2327469013386000000000,5,7,8],[82040766820000000,1,0],[82040766820000000,1,1],[82040766820000000,1,2],[82040766820000000,1,3],[82040766820000000,1,4],[82040766820000000,1,5],[82040766820000000,1,6],[82040766820000000,1,7]]⟩
def wire : List Int := (([9,2,-26491272380673,29,0,0,0,2746367676752,0,0,1,1,0,2738163600070,0,1,0,8204076682,2,1,1,2738163600070,0,1,0,8204076682,3,2,1,2729959523388,0,2,2,16408153364,1,16408153364,5,2,1,2729959523388,0,1,1,16408153364,7,3,1,2721755446706] ++ ([0,2,5,24612230046,3,24612230046,9,2,1,2729959523388,0,1,1,16408153364,11,3,1,2721755446706,0,2,9,24612230046,3,24612230046,13,3,1,2721755446706,0,2,9,24612230046,5,24612230046,15,4,1,6283770383410,0,3,13,-14248059746816,11,-14248059746816,7,-14248059746816,23,4] ++ [1,2713551370024,0,1,7,32816306728,31,5,1,6275566306728,0,2,23,-17810074683520,15,41020383410,34,2,1,2729959523388,0,1,2,16408153364,35,3,1,2721755446706,0,2,34,24612230046,3,24612230046,39,4,1,2713551370024,0,2,35,32816306728,7,32816306728,43,4,1,2713551370024])) ++ ([0,2,35,32816306728,11,32816306728,47,5,1,6275566306728,0,3,43,-17810074683520,39,-17810074683520,15,41020383410,55,5,1,2705347293342,0,2,39,41020383410,23,41020383410,63,6,1,6267362230046,0,3,55,-21372089620224,47,49224460092,31,49224460092,95,6,1,24612230046,0,1,31,37505724460092] ++ ([127,7,1,16408153364,0,2,95,57428536774,63,43756678536774,143,5,1,6620628279956,0,1,15,-1684289482730,159,6,1,6612424203274,0,2,143,49224460092,31,-2021147379276,175,6,1,6612424203274,0,2,143,49224460092,47,-2021147379276,191,7,1,6604220126592,0,3,175,57428536774,159,57428536774] ++ [63,-2358005275822,223,7,1,361470126592,0,2,159,43756678536774,95,-2358005275822,255,8,1,353266049910,0,3,223,65632613456,191,50007632613456,127,-2694863172368,447,8,1,6250954076682,0,1,191,2826128399280,511,9,1,0,0,2,447,56258586690138,255,3179394449190])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,447,511],29,511,-26491272380673,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2746367676752,0,20319650356988,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,2738163600070,0,20311446280306,[(0, 8204076682)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] [⟨2,2738163600070,0,20311446280306,[(0, 8204076682)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,2729959523388,0,20295038126942,[(2, 16408153364),(1, 16408153364)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2729959523388,0,20295038126942,[(1, 16408153364)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2721755446706,0,20270425896896,[(5, 24612230046),(3, 24612230046)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2729959523388,0,23865257140328,[(1, 16408153364)],[9,11,13,15,31,43,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2721755446706,0,23840644910282,[(9, 24612230046),(3, 24612230046)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2721755446706,0,23840644910282,[(9, 24612230046),(5, 24612230046)],[13,15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6283770383410,0,38088704657098,[(13, -14248059746816),(11, -14248059746816),(7, -14248059746816)],[15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2713551370024,0,20237609590168,[(7, 32816306728)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,6275566306728,0,38047684273688,[(23, -17810074683520),(15, 41020383410)],[31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,2729959523388,0,22967569113556,[(2, 16408153364)],[34,35,39,43,47,55,63,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,2721755446706,0,22942956883510,[(34, 24612230046),(3, 24612230046)],[35,39,43,47,55,63,127,175,191,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2713551370024,0,22910140576782,[(35, 32816306728),(7, 32816306728)],[39,47,55,63,127,175,191,255,447,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2713551370024,0,26480359590168,[(35, 32816306728),(11, 32816306728)],[43,47,63,127,175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6275566306728,0,44290434273688,[(43, -17810074683520),(39, -17810074683520),(15, 41020383410)],[47,63,127,175,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2705347293342,0,22869120193372,[(39, 41020383410),(23, 41020383410)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,6267362230046,0,44241209813596,[(55, -21372089620224),(47, 49224460092),(31, 49224460092)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,24612230046,0,541959813596,[(31, 37505724460092)],[95,127,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,16408153364,0,484531276822,[(95, 57428536774),(63, 43756678536774)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6620628279956,0,47050930059512,[(15, -1684289482730)],[143,159,175,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6612424203274,0,47001705599420,[(143, 49224460092),(31, -2021147379276)],[159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,6612424203274,0,53244455599420,[(143, 49224460092),(47, -2021147379276)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,6604220126592,0,53187027062646,[(175, 57428536774),(159, 57428536774),(63, -2358005275822)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,361470126592,0,3245027062646,[(159, 43756678536774),(95, -2358005275822)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,353266049910,0,3179394449190,[(223, 65632613456),(191, 50007632613456),(127, -2694863172368)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨27,6250954076682,0,56258586690138,[(191, 2826128399280)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 56258586690138),(255, 3179394449190)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,447]⟩
def initial : Sparse.Cells := [(28, 255, 2021037241298047),(27, 87, -3641092962267183),(26, 168, 233494894059304),(25, 30, -58533433794670),(24, 87, -3886966133004543),(23, 28, -1234848702946172),(22, 19, -818684619856331),(21, 8, -338995177201016),(20, 51, -36200533125067),(19, 11, -45287648103003),(18, 40, -1741811740397538),(17, 9, -237313901073987),(16, 20, -855824373840372),(15, 6, -158455389683118),(14, 6, -158455389683118),(13, 3, -79326143761743),(12, 1, -26466660150627),(11, 11, -457850617164015),(10, 3, -79227694841559),(9, 8, -325520861339176),(8, 2, -52884095841162),(7, 3, -79326143761743),(6, 1, -26466660150627),(5, 3, -79326143761743),(4, 1, -26466660150627),(3, 2, -52933320301254),(2, 1, -26483068303991),(1, 1, -26483068303991),(0, 1, -26491272380673)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,14,[]⟩,⟨3,12,[]⟩,⟨5,9,[]⟩,⟨7,7,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨34,4,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,12,[1,2]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩]
def batchB021 : List Choice := [⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB021)⟩
end NOTTKernel.R04018

namespace NOTTKernel.R04018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04018

namespace NOTTKernel.R04018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04018

namespace NOTTKernel.R04018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04018

namespace NOTTKernel.R04018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04018

namespace NOTTKernel.R04018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04018

namespace NOTTKernel.R04018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB021)
end NOTTKernel.R04018

namespace NOTTKernel.R04018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,15,191],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04018
