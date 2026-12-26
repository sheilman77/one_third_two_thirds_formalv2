import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03605
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,15,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005919047184,[],[[326894149447000000,0,1,2],[310928480474400000,0,4,5],[112285745068400000,4,1,2],[12494581250510000,7,2,3],[126600674368000000000,5,3,5],[1122857450684000000,27,7958],[8455781690000000,1,0],[8455781690000000,1,1],[8455781690000000,1,2],[8455781690000000,1,3],[8455781690000000,1,4],[8455781690000000,1,5],[8455781690000000,1,6]]⟩
def wire : List Int := (([7,6,-10242903574567,18,0,0,0,1210520520275,-6737144704104,0,1,1,0,1728572455866,-6737144704104,1,0,-518051935591,2,1,1,5073469013,0,1,0,1205447051262,3,2,1,523125404604,0,2,2,-1036103871182,1,2410894102524,5,2,1,1208829363939,-6737144704104,1,1,4308427678324,7,3,1,3382312677] ++ [0,2,5,3616341153786,3,1559229275781,9,2,1,2723983654012,-6737144704104,1,1,-1990822396292,11,3,1,1518536602750,0,2,9,3616341153786,3,-2986233594438,13,3,1,2204240562085,-6737144704104,2,9,4828170770251,5,-2986233594438,15,4,1,998793510823,0,3,13,4821788205048,11,2078972367708,7,-3981644792584,21,3]) ++ ([1,1207983785770,-6737144704104,1,5,2536734507,23,4,1,2536734508,0,2,21,4821788205048,7,3382312676,29,4,1,2203394983916,-6737144704104,2,21,-3981644792584,13,3382312676,31,5,1,997947932654,0,3,29,6027235256310,23,-4977055990730,15,4227890845,47,5,1,1124548607022,0,1,15,2480509323749,63,6] ++ [1,1123703028853,0,2,47,5073469014,31,-754530577194,111,6,1,845578169,0,1,47,6742218173118,127,7,1,0,0,2,111,5919047183,63,7865921201971]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,111,127],18,127,-10242903574567,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1210520520275,-6737144704104,3866289402584,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,111,127]⟩] [⟨1,1728572455866,-6737144704104,6107840325028,[(0, -518051935591)],[1,3,5,7,9,11,13,15,21,23,29,31,47,63,111,127]⟩]) (HAppend.hAppend [⟨2,5073469013,0,2660842351322,[(0, 1205447051262)],[2,3,7,11,15,23,31,47,63,111,127]⟩] [⟨3,523125404604,0,3696946222504,[(2, -1036103871182),(1, 2410894102524)],[3,7,11,15,23,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1208829363939,-6737144704104,5754058100509,[(1, 4308427678324)],[5,7,13,15,21,23,29,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3382312677,0,2137716946723,[(5, 3616341153786),(3, 1559229275781)],[7,15,23,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2723983654012,-6737144704104,12810932037116,[(1, -1990822396292)],[9,11,13,15,29,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1518536602750,0,9194590883330,[(9, 3616341153786),(3, -2986233594438)],[11,15,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2204240562085,-6737144704104,11937406720670,[(9, 4828170770251),(5, -2986233594438)],[13,15,29,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,998793510823,0,7115618515622,[(13, 4821788205048),(11, 2078972367708),(7, -3981644792584)],[15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,1207983785770,-6737144704104,6956122839095,[(5, 2536734507)],[21,23,29,31,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,2536734508,0,2134334634047,[(21, 4821788205048),(7, 3382312676)],[23,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,2203394983916,-6737144704104,13138625881087,[(21, -3981644792584),(13, 3382312676)],[29,31,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,997947932654,0,7111390624777,[(29, 6027235256310),(23, -4977055990730),(15, 4227890845)],[31,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1124548607022,0,6748137220301,[(15, 2480509323749)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1123703028853,0,7865921201971,[(47, 5073469014),(31, -754530577194)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨16,845578169,0,5919047183,[(47, 6742218173118)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,0,0,0,[(111, 5919047183),(63, 7865921201971)],[127]⟩])))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,47,63,111]⟩
def initial : Sparse.Cells := [(17, 31, 18673667606996),(16, 8, 8682134875665),(15, 23, -170972007291466),(14, 8, -45255610509279),(13, 15, -114439025876389),(12, 3, -47998673939342),(11, 4, -19759405882858),(10, 1, -13187135801431),(9, 8, -65099685099271),(8, 2, -30836657970679),(7, 3, -33531525743661),(6, 1, -19488922610554),(5, 3, -18141349928607),(4, 1, -13189672535938),(3, 2, -18423621802121),(2, 1, -9037456523305),(1, 1, -17498100214262),(0, 1, -16980048278671)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,65,[]⟩,⟨3,21,[]⟩]
def batchB002 : List Choice := [⟨5,30,[]⟩,⟨7,8,[]⟩,⟨9,6,[]⟩,⟨11,2,[]⟩,⟨13,3,[]⟩,⟨15,1,[]⟩,⟨21,6,[]⟩,⟨23,2,[]⟩,⟨29,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R03605

namespace NOTTKernel.R03605
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03605

namespace NOTTKernel.R03605
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03605

namespace NOTTKernel.R03605
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03605

namespace NOTTKernel.R03605
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03605

namespace NOTTKernel.R03605
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03605

namespace NOTTKernel.R03605
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R03605

namespace NOTTKernel.R03605
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,15,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03605
