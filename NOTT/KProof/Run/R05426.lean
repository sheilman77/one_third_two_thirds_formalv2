import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,127,95,607],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023035714450,[],[[119260912212700000,4,7,8],[44036954389370000,7,8,9],[33591086811990000000,1,10],[1046680913597000000000,5,9,10],[20941558590000000,1,0],[20941558590000000,1,1],[20941558590000000,1,2],[20941558590000000,1,3],[20941558590000000,1,4],[20941558590000000,1,5],[20941558590000000,1,6],[20941558590000000,1,7],[20941558590000000,1,8],[20941558590000000,1,9]]⟩
def wire : List Int := ((([11,2,-39731345578494,38,0,0,0,3380050239787,0,0,1,1,0,3377956083928,0,1,0,2094155859,2,1,1,3377956083928,0,1,0,2094155859,3,2,1,3375861928069,0,2,2,4188311718,1,4188311718,5,2,1,3375861928069,0,1,1,4188311718,7,3,1,3373767772210] ++ [0,2,5,6282467577,3,6282467577,9,2,1,3375861928069,0,1,1,4188311718,11,3,1,3373767772210,0,2,9,6282467577,3,6282467577,13,3,1,3373767772210,0,2,9,6282467577,5,6282467577,15,4,1,3371673616351,0,3,13,8376623436,11,8376623436,7,8376623436,23,4]) ++ ([1,3371673616351,0,1,7,8376623436,31,5,1,3456401404583,0,2,23,-423638941160,15,-423638941160,35,3,1,3373767772210,0,1,3,6282467577,39,4,1,3371673616351,0,2,35,8376623436,7,8376623436,43,4,1,3371673616351,0,2,35,8376623436,11,8376623436,47,5,1,3369579460492] ++ [0,3,43,10470779295,39,10470779295,15,10470779295,55,5,1,3369579460492,0,2,39,10470779295,23,10470779295,63,6,1,3454307248724,0,3,55,-508366729392,47,-508366729392,31,12564935154,95,6,1,5595526663669,0,1,31,-12834751554516,127,7,1,5680254451901,0,2,95,-593094517624,63,-15581630422239])) ++ (([159,6,1,2174876182507,0,1,31,7689151332456,191,7,1,2172782026648,0,2,159,14659091013,63,8970676554532,223,7,1,4314001441593,0,2,159,-14973876813602,95,8970676554532,255,8,1,4398729229825,0,3,223,-677822305856,191,-17807577625416,127,10252201776608,383,8,1,1285713533794,0,1,127,35156327344856] ++ [511,9,1,4188311718,0,2,383,11533726998684,255,39550868262963,607,7,1,7903766119553,0,1,95,-16157676191188,639,8,1,7988493907785,0,2,607,-677822305856,127,-18465915647072,735,8,1,6622240897477,0,2,607,10252201776608,223,-18465915647072,767,9,1,6706968685709,0,3,735,-762550094088,639,11533726998684]) ++ ([255,-20774155102956,895,9,1,3593952989678,0,2,639,39550868262963,383,-20774155102956,1023,10,1,2312427767602,0,3,895,12815252220760,767,43945409181070,511,-23082394558840,1631,8,1,5591338351951,0,1,607,18499422140816,1663,9,1,5676066140183,0,2,1631,-762550094088,639,20811849908418,1759,9,1,4309813129875,0,2] ++ [1631,11533726998684,735,20811849908418,1791,10,1,4394540918107,0,3,1759,-847277882320,1663,12815252220760,767,23124277676020,1919,10,1,1281525222076,0,2,1663,43945409181070,895,23124277676020,2047,11,1,0,0,3,1919,14096777442836,1791,48339950099177,1023,25436705443622])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047],38,2047,-39731345578494,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3380050239787,0,31398714563228,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩] [⟨1,3377956083928,0,31396620407369,[(0, 2094155859)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩]) (HAppend.hAppend [⟨2,3377956083928,0,31396620407369,[(0, 2094155859)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩] [⟨3,3375861928069,0,31392432095651,[(2, 4188311718),(1, 4188311718)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3375861928069,0,31392432095651,[(1, 4188311718)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3373767772210,0,31386149628074,[(5, 6282467577),(3, 6282467577)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3375861928069,0,31392432095651,[(1, 4188311718)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3373767772210,0,31386149628074,[(9, 6282467577),(3, 6282467577)],[11,15,31,43,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,3373767772210,0,31386149628074,[(9, 6282467577),(5, 6282467577)],[13,15,31,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,3371673616351,0,31377773004638,[(13, 8376623436),(11, 8376623436),(7, 8376623436)],[15,31,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3371673616351,0,31377773004638,[(7, 8376623436)],[23,31,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3456401404583,0,31801411945798,[(23, -423638941160),(15, -423638941160)],[31,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3373767772210,0,32578758750200,[(3, 6282467577)],[35,39,43,47,55,63,127,191,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,3371673616351,0,32570382126764,[(35, 8376623436),(7, 8376623436)],[39,47,55,63,127,191,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,3371673616351,0,32570382126764,[(35, 8376623436),(11, 8376623436)],[43,47,63,127,191,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3369579460492,0,32559911347469,[(43, 10470779295),(39, 10470779295),(15, 10470779295)],[47,63,127,191,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,3369579460492,0,32559911347469,[(39, 10470779295),(23, 10470779295)],[55,63,127,191,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3454307248724,0,33068278076861,[(55, -508366729392),(47, -508366729392),(31, 12564935154)],[63,127,191,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,5595526663669,0,48451270710698,[(31, -12834751554516)],[95,127,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,5680254451901,0,49044365228322,[(95, -593094517624),(63, -15581630422239)],[127,255,383,511,639,767,895,1023,1663,1791,1919,2047]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,2174876182507,0,24112260613342,[(31, 7689151332456)],[159,191,223,255,511,735,767,1023,1759,1791,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,2172782026648,0,24097601522329,[(159, 14659091013),(63, 8970676554532)],[191,255,511,767,1023,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,4314001441593,0,41227356841889,[(159, -14973876813602),(95, 8970676554532)],[223,255,511,735,767,1023,1759,1791,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,4398729229825,0,41905179147745,[(223, -677822305856),(191, -17807577625416),(127, 10252201776608)],[255,511,767,1023,1791,2047]⟩] (List.replicate 127 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,1285713533794,0,13888037883466,[(127, 35156327344856)],[383,511,895,1023,1919,2047]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨25,4188311718,0,2354310884782,[(383, 11533726998684),(255, 39550868262963)],[511,1023,2047]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,7903766119553,0,75779058670634,[(95, -16157676191188)],[607,639,735,767,895,1023,1631,1663,1759,1791,1919,2047]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨27,7988493907785,0,76771923381819,[(607, -677822305856),(127, -18465915647072)],[639,767,895,1023,1663,1791,1919,2047]⟩] (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨28,6622240897477,0,68304522125275,[(607, 10252201776608),(223, -18465915647072)],[735,767,1023,1759,1791,2047]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,6706968685709,0,69382114624692,[(735, -762550094088),(639, 11533726998684),(255, -20774155102956)],[767,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨30,3593952989678,0,37221055118856,[(639, 39550868262963),(383, -20774155102956)],[895,1023,1919,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨31,2312427767602,0,25436705443622,[(895, 12815252220760),(767, 43945409181070),(511, -23082394558840)],[1023,2047]⟩]) (HAppend.hAppend (List.replicate 607 (default : Site)) (HAppend.hAppend [⟨32,5591338351951,0,57279636529818,[(607, 18499422140816)],[1631,1663,1759,1791,1919,2047]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,5676066140183,0,58042186623906,[(1631, -762550094088),(639, 20811849908418)],[1663,1791,1919,2047]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨34,4309813129875,0,47492672216857,[(1631, 11533726998684),(735, 20811849908418)],[1759,1791,2047]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨35,4394540918107,0,48339950099177,[(1759, -847277882320),(1663, 12815252220760),(767, 23124277676020)],[1791,2047]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨36,1281525222076,0,14096777442836,[(1663, 43945409181070),(895, 23124277676020)],[1919,2047]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨37,0,0,0,[(1919, 14096777442836),(1791, 48339950099177),(1023, 25436705443622)],[2047]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1631,1663,1759,1791,1919]⟩
def initial : Sparse.Cells := [(37, 984, 2806173291544857),(36, 177, -2028846427404730),(35, 324, -13440173759152692),(34, 44, -1802688343165336),(33, 70, -3644050777355221),(32, 11, -556897534225472),(31, 483, -12168008690682467),(30, 107, -3935272004058549),(29, 210, -13709320379227455),(28, 33, -2059452852903182),(27, 59, -4306664336691443),(26, 11, -760391177774448),(25, 166, -1291506726275043),(24, 48, -964949449940035),(23, 118, -5547178627301474),(22, 22, -1005585750435838),(21, 48, -1511569582900897),(20, 11, -356893807914688),(19, 48, -2652453162493123),(18, 11, -582656739671380),(17, 37, -1486752057505036),(16, 8, -317599465924872),(15, 18, -714598798330962),(14, 5, -198552020099520),(13, 5, -198552020099520),(12, 2, -79437561286680),(11, 11, -441474472571704),(10, 3, -119131212059712),(9, 8, -317683232159232),(8, 2, -79437561286680),(7, 3, -119156341930020),(6, 1, -39725063110917),(5, 3, -119156341930020),(4, 1, -39725063110917),(3, 2, -79450126221834),(2, 1, -39729251422635),(1, 1, -39729251422635),(0, 1, -39731345578494)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,43,[]⟩,⟨3,34,[]⟩]
def batchB002 : List Choice := [⟨5,32,[]⟩,⟨7,18,[]⟩,⟨9,18,[]⟩,⟨11,16,[]⟩]
def batchB006 : List Choice := [⟨13,15,[]⟩,⟨15,14,[]⟩,⟨23,14,[]⟩,⟨31,12,[]⟩,⟨35,13,[]⟩,⟨39,11,[]⟩,⟨43,10,[]⟩]
def batchB013 : List Choice := [⟨47,9,[]⟩,⟨55,9,[]⟩,⟨63,8,[]⟩,⟨95,8,[]⟩,⟨127,6,[]⟩,⟨159,5,[]⟩,⟨191,3,[]⟩,⟨223,3,[]⟩,⟨255,2,[]⟩,⟨383,4,[]⟩,⟨511,1,[]⟩,⟨607,0,[]⟩,⟨639,0,[]⟩,⟨735,0,[]⟩,⟨767,0,[]⟩,⟨895,0,[]⟩,⟨1023,0,[]⟩,⟨1631,0,[]⟩,⟨1663,0,[]⟩,⟨1759,0,[]⟩,⟨1791,0,[]⟩,⟨1919,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB006 batchB013))⟩
end NOTTKernel.R05426

namespace NOTTKernel.R05426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05426

namespace NOTTKernel.R05426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05426

namespace NOTTKernel.R05426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05426

namespace NOTTKernel.R05426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05426

namespace NOTTKernel.R05426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05426

namespace NOTTKernel.R05426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05426

namespace NOTTKernel.R05426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05426

namespace NOTTKernel.R05426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB006 passB013))
end NOTTKernel.R05426

namespace NOTTKernel.R05426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,127,95,607],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05426
