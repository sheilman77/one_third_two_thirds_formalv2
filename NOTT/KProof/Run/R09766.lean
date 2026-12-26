import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,15,31,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨98280000000000,983014076237618880,[1,1,1,2,1,3,2,5,3,8,5,13,8,21,5,18,39],[[31190398658818308000000,15],[277299105734523600000000,1,6],[194116487214031200000000,1,7],[267595297023600000000,1,0],[267595297023600000000,1,1],[267595297023600000000,1,2],[267595297023600000000,1,3],[267595297023600000000,1,4],[267595297023600000000,1,5],[1,33,5,0,935711959764549240000000000],[1,34,5,1,935711959764549240000000000],[1,33,7,0,935711959764549240000000000],[1,34,7,1,311903986588183080000000000],[1,33,15,0,935711959764549240000000000],[1,34,15,1,187142391952909848000000000],[1,33,23,0,935711959764549240000000000],[1,34,23,1,311903986588183080000000000],[1,33,31,0,1871423919529098480000000000],[1,34,31,1,233927989941137310000000000],[1,33,47,0,935711959764549240000000000],[1,34,47,1,187142391952909848000000000],[1,33,63,0,2807135879293647720000000000],[1,34,63,1,215933529176434440000000000],[1,33,95,0,1871423919529098480000000000],[1,34,95,1,233927989941137310000000000],[1,33,127,0,4678559798822746200000000000],[1,34,127,1,222788561848702200000000000],[1,33,175,0,935711959764549240000000000],[1,34,175,1,187142391952909848000000000],[1,33,191,0,3742847839058196960000000000],[1,34,191,1,207935991058788720000000000],[1,33,255,0,8421407637880943160000000000],[1,34,255,1,215933529176434440000000000]]⟩
def wire : List Int := (([8,7,-1048815582803,17,0,0,0,481299516413,0,0,1,1,0,481027237926,0,1,0,272278487,2,1,0,481027237926,0,1,0,272278487,3,2,1,480754959439,0,2,2,544556974,1,544556974,5,2,1,480754959439,-9520878711483,1,1,544556974,7,3,1,480482680952] ++ [-3173626237161,2,5,816835461,3,816835461,11,3,1,480482680952,0,1,3,816835461,15,4,1,480210402465,-1904175742297,2,11,1089113948,7,1089113948,23,4,1,480210402465,-3173626237161,1,7,1089113948,31,5,1,479938123978,-2380219677871,2,23,1361392435,15,1361392435,47,5,1,479938123978,-1904175742297,1]) ++ ([15,1361392435,63,6,1,479665845491,-2197125856497,2,47,1633670922,31,1633670922,95,6,1,197786001741,-2380219677871,1,31,1692912733422,127,7,1,197513723254,-2266875883687,2,95,1905949409,63,1975064855659,175,6,1,282424400724,-1904175742297,1,47,1185082339524,191,7,1,282152122237,-2115750824774,2,175,1905949409,63,1382596062778] ++ [255,8,1,0,-2197125856497,2,191,2257216977896,127,1580109786032]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,47,63,95,127,175,191,255],17,255,-1048815582803,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,481299516413,0,3279012646168,[],[0,1,2,3,5,7,11,15,23,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend [⟨1,481027237926,0,3278740367681,[(0, 272278487)],[1,3,5,7,11,15,23,31,47,63,95,127,175,191,255]⟩] [⟨2,481027237926,0,3278740367681,[(0, 272278487)],[2,3,7,11,15,23,31,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,480754959439,0,3278195810707,[(2, 544556974),(1, 544556974)],[3,7,11,15,23,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,480754959439,-9520878711483,3278195810707,[(1, 544556974)],[5,7,15,23,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,480482680952,-3173626237161,3277378975246,[(5, 816835461),(3, 816835461)],[7,15,23,31,47,63,95,127,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,480482680952,0,3277378975246,[(3, 816835461)],[11,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,480210402465,-1904175742297,3276289861298,[(11, 1089113948),(7, 1089113948)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,480210402465,-3173626237161,3276289861298,[(7, 1089113948)],[23,31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,479938123978,-2380219677871,3274928468863,[(23, 1361392435),(15, 1361392435)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,479938123978,-1904175742297,3444205266829,[(15, 1361392435)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,479665845491,-2197125856497,3555174641691,[(47, 1633670922),(31, 1633670922)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,197786001741,-2380219677871,1582015735441,[(31, 1692912733422)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,197513723254,-2266875883687,1580109786032,[(95, 1905949409),(63, 1975064855659)],[127,255]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨14,282424400724,-1904175742297,2259122927305,[(47, 1185082339524)],[175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,282152122237,-2115750824774,2257216977896,[(175, 1905949409),(63, 1382596062778)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,-2197125856497,0,[(191, 2257216977896),(127, 1580109786032)],[255]⟩])))))).toArray,[3,5,7,11,15,23,31,47,63,95,127,175,191]⟩
def initial : Sparse.Cells := [(16, 39, 10565336181961),(15, 18, -32958752162131),(14, 5, -8819124041355),(13, 21, -30288122764684),(12, 8, -13856306799576),(11, 13, -42122906683949),(10, 5, -14744535738975),(9, 8, -27399608666952),(8, 3, -12659157105282),(7, 5, -14751342701150),(6, 2, -2094363823762),(5, 3, -12662424447126),(4, 1, -10568877458825),(3, 2, -2095997494684),(2, 1, -1048543304316),(1, 1, -1048543304316),(0, 1, -1048815582803)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,37,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09766

namespace NOTTKernel.R09766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09766

namespace NOTTKernel.R09766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09766

namespace NOTTKernel.R09766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09766

namespace NOTTKernel.R09766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09766

namespace NOTTKernel.R09766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09766

namespace NOTTKernel.R09766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,15,31,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09766
