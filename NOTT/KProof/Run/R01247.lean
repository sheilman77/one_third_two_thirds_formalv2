import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,13,9],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012395736324,[],[[733988255219900000,0,2,3],[71598172629200000,4,1,2],[7159817262920000,7,2,3],[5121722689240000,7,5,6],[35799086314600000000,25,6,20,157],[17708194750000000,1,0],[17708194750000000,1,1],[17708194750000000,1,2],[17708194750000000,1,3],[17708194750000000,1,4],[17708194750000000,1,5],[17708194750000000,1,6]]⟩
def wire : List Int := (([7,4,-7448611718915,23,0,0,0,780500932288,0,0,1,1,1,1008810840558,0,1,0,-228309908270,2,1,1,10624916847,0,1,0,769876015441,3,2,1,238934825117,0,2,2,-456619816540,1,1539752030882,5,2,1,776959293340,0,1,1,463703094436,7,3,1,7083277899] ++ [0,2,5,2309628046323,3,695554641654,9,2,1,1850322164817,0,1,1,5656859903681,11,3,1,1080446149376,0,2,9,2309628046323,3,4815348579422,13,3,1,1618470617599,0,2,9,695554641654,5,-2524533972777,15,4,1,848594602158,0,3,13,3079504061764,11,927406188872,7,-3366045297036,23,4]) ++ ([1,5312458424,0,1,7,7083277900,31,5,1,846823782683,0,2,23,-4207556621295,15,8854097375,45,4,1,977227111759,0,1,13,2564974023360,47,5,1,207351096318,0,2,45,3849380077205,15,3206217529200,63,6,1,205580276843,0,2,47,10624916850,31,3847461035040,73,3,1,1644741887974] ++ ([0,1,9,616740830529,75,4,1,874865872533,0,2,73,3079504061764,11,822321107372,77,4,1,1412890340756,0,2,73,927406188872,13,822321107372,79,5,1,643014325315,0,3,77,3849380077205,75,1159257736090,15,1027901384215,95,6,1,641243505840,0,2,79,10624916850,31,1233481661058,109,5] ++ [1,771646834916,0,2,77,3206217529200,45,1027901384215,111,6,1,1770819475,0,3,109,4619256092646,79,3847461035040,47,1233481661058,127,7,1,0,0,3,111,12395736325,95,4488704540880,63,1439061937901])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,73,75,77,79,95,109,111,127],23,127,-7448611718915,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,780500932288,0,2094860470101,[],[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,73,75,77,79,95,109,111,127]⟩] [⟨1,1008810840558,0,3321356302082,[(0, -228309908270)],[1,3,5,7,9,11,13,15,23,31,45,47,63,73,75,77,79,95,109,111,127]⟩]) (HAppend.hAppend [⟨2,10624916847,0,1324984454660,[(0, 769876015441)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127]⟩] (HAppend.hAppend [⟨3,238934825117,0,1781604271200,[(2, -456619816540),(1, 1539752030882)],[3,7,11,15,23,31,47,63,75,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,776959293340,0,3395677675869,[(1, 463703094436)],[5,7,13,15,23,31,45,47,63,77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,7083277899,0,1086049629546,[(5, 2309628046323),(3, 695554641654)],[7,15,23,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1850322164817,0,7689129161778,[(1, 5656859903681)],[9,11,13,15,31,45,47,63,73,75,77,79,95,109,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1080446149376,0,5379501115455,[(9, 2309628046323),(3, 4815348579422)],[11,15,31,47,63,75,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1618470617599,0,7531598988347,[(9, 695554641654),(5, -2524533972777)],[13,15,31,45,47,63,77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,848594602158,0,4452094926583,[(13, 3079504061764),(11, 927406188872),(7, -3366045297036)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5312458424,0,1078966351646,[(7, 7083277900)],[23,31,63,95,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,846823782683,0,5286522972941,[(23, -4207556621295),(15, 8854097375)],[31,63,95,127]⟩] (List.replicate 13 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,977227111759,0,5095257474588,[(13, 2564974023360)],[45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,207351096318,0,1245877397383,[(45, 3849380077205),(15, 3206217529200)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,205580276843,0,1439061937901,[(47, 10624916850),(31, 3847461035040)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨15,1644741887974,0,8098618569219,[(9, 616740830529)],[73,75,77,79,95,109,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,874865872533,0,5019114507455,[(73, 3079504061764),(11, 822321107372)],[75,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1412890340756,0,7709236848570,[(73, 927406188872),(13, 822321107372)],[77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,643014325315,0,3859856771365,[(77, 3849380077205),(75, 1159257736090),(15, 1027901384215)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,641243505840,0,4488704540880,[(79, 10624916850),(31, 1233481661058)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨20,771646834916,0,4631651828971,[(77, 3206217529200),(45, 1027901384215)],[109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,1770819475,0,12395736325,[(109, 4619256092646),(79, 3847461035040),(47, 1233481661058)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(111, 12395736325),(95, 4488704540880),(63, 1439061937901)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,45,47,63,73,75,77,79,95,109,111]⟩
def initial : Sparse.Cells := [(22, 77, 125120147922244),(21, 30, 67000674729756),(20, 5, -4151388261361),(19, 26, -64995060001879),(18, 15, -17050701713218),(17, 3, -9893532076735),(16, 4, 790884856251),(15, 1, -1403320892975),(14, 21, -24183957654184),(13, 10, -4940247895075),(12, 2, -5932311540656),(11, 11, -61672030313049),(10, 3, -16763756485735),(9, 8, -32356436742429),(8, 2, -11062259587376),(7, 3, -3352261634654),(6, 1, -2020061723504),(5, 3, -16785006319435),(4, 1, -7213218532749),(3, 2, -13272525116317),(2, 1, -6678735703474),(1, 1, -7676921627185),(0, 1, -7448611718915)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,49,[]⟩]
def batchB001 : List Choice := [⟨2,54,[]⟩,⟨3,20,[]⟩]
def batchB003 : List Choice := [⟨5,20,[]⟩,⟨7,16,[1]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,5,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R01247

namespace NOTTKernel.R01247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01247

namespace NOTTKernel.R01247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01247

namespace NOTTKernel.R01247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01247

namespace NOTTKernel.R01247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01247

namespace NOTTKernel.R01247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01247

namespace NOTTKernel.R01247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01247

namespace NOTTKernel.R01247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R01247

namespace NOTTKernel.R01247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,13,9],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01247
