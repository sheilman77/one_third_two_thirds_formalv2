import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,11,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041763478427,[],[[15016120856600000,3,5,6,5],[49249193957170000,7,6,7],[25677153045000000000,1,8],[2361844477708000000000,5,7,8],[46403864920000000,1,0],[46403864920000000,1,1],[46403864920000000,1,2],[46403864920000000,1,3],[46403864920000000,1,4],[46403864920000000,1,5],[46403864920000000,1,6],[46403864920000000,1,7]]⟩
def wire : List Int := (([9,7,-25112023797021,28,0,0,0,2604838396434,0,0,1,1,0,2600198009942,0,1,0,4640386492,2,1,0,2600198009942,0,1,0,4640386492,3,2,1,2595557623450,0,2,2,9280772984,1,9280772984,5,2,1,2609522615847,0,1,1,-18649211810,7,3,1,2604882229355] ++ ([0,2,5,13921159476,3,-27973817715,11,3,1,6176850430472,0,1,3,-10743878421066,15,4,1,6186175036377,0,2,11,-37298423620,7,-14325171228088,21,3,1,2604882229355,0,1,5,13921159476,23,4,1,2600241842863,0,2,21,18561545968,7,18561545968,31,5,1,6181534649885,0,2] ++ [23,-17906464035110,15,23201932460,37,3,1,2440756028393,0,1,5,506299762362,39,4,1,2436115641901,0,2,37,18561545968,7,675066349816,47,5,1,6017408448923,0,2,39,-17906464035110,15,843832937270,53,4,1,2436115641901,0,2,37,18561545968,21,675066349816,55,5,1,2431475255409,0,3])) ++ ([53,23201932460,39,23201932460,23,843832937270,63,6,1,6012768062431,0,3,55,-21487756842132,47,27842318952,31,1012599524724,95,6,1,178047360437,0,1,31,36020923736688,127,7,1,9280772983,0,2,95,1181366112178,63,42024411026136,139,4,1,6373440484281,0,1,11,-786360215236,143,5,1,6382765090186] ++ ([0,2,139,-46623029525,15,-982950269045,159,6,1,6378124703694,0,2,143,27842318952,31,-1179540322854,175,6,1,6213998502732,0,2,143,1012599524724,47,-1179540322854,191,7,1,6209358116240,0,3,175,32482705444,159,1181366112178,63,-1376130376663,223,7,1,374637414246,0,2,159,42024411026136,95,-1376130376663] ++ [255,8,1,205870826792,0,3,223,1350132699632,191,48027898315584,127,-1572720430472,479,8,1,168766587454,0,1,223,1646966614336,511,9,1,0,0,2,479,1518899287086,255,1852837441128])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,479,511],28,511,-25112023797021,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2604838396434,0,19580451712141,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,2600198009942,0,19575811325649,[(0, 4640386492)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,479,511]⟩] [⟨2,2600198009942,0,19575811325649,[(0, 4640386492)],[2,3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,2595557623450,0,19566530552665,[(2, 9280772984),(1, 9280772984)],[3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2609522615847,0,19608425529856,[(1, -18649211810)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2604882229355,0,19594504370380,[(5, 13921159476),(3, -27973817715)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6176850430472,0,37468310368362,[(3, -10743878421066)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6186175036377,0,37505608791982,[(11, -37298423620),(7, -14325171228088)],[15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2604882229355,0,19594504370380,[(5, 13921159476)],[21,23,31,53,55,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2600241842863,0,19575942824412,[(21, 18561545968),(7, 18561545968)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6181534649885,0,37482406859522,[(23, -17906464035110),(15, 23201932460)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,2440756028393,0,20858534673088,[(5, 506299762362)],[37,39,47,53,55,63,127,175,191,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,2436115641901,0,20839973127120,[(37, 18561545968),(7, 675066349816)],[39,47,55,63,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6017408448923,0,42332370355744,[(39, -17906464035110),(15, 843832937270)],[47,63,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,2436115641901,0,20839973127120,[(37, 18561545968),(21, 675066349816)],[53,55,63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,2431475255409,0,20816771194660,[(53, 23201932460),(39, 23201932460),(23, 843832937270)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,6012768062431,0,42304528036792,[(55, -21487756842132),(47, 27842318952),(31, 1012599524724)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,178047360437,0,1461483122834,[(31, 36020923736688)],[95,127,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,9280772983,0,280117010656,[(95, 1181366112178),(63, 42024411026136)],[127,255,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6373440484281,0,45171496216985,[(11, -786360215236)],[139,143,159,175,191,223,255,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨20,6382765090186,0,45218119246510,[(139, -46623029525),(15, -982950269045)],[143,159,175,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6378124703694,0,45190276927558,[(143, 27842318952),(31, -1179540322854)],[159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6213998502732,0,49913218462156,[(143, 1012599524724),(47, -1179540322854)],[175,191,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,6209358116240,0,49880735756712,[(175, 32482705444),(159, 1181366112178),(63, -1376130376663)],[191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,374637414246,0,3165865901422,[(159, 42024411026136),(95, -1376130376663)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,205870826792,0,1852837441128,[(223, 1350132699632),(191, 48027898315584),(127, -1572720430472)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨26,168766587454,0,1518899287086,[(223, 1646966614336)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 1518899287086),(255, 1852837441128)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,139,143,159,175,191,223,255,479]⟩
def initial : Sparse.Cells := [(27, 147, 653790659960385),(26, 25, 22563272064455),(25, 122, 367208737901164),(24, 25, -18610893293945),(23, 60, -2454075524053710),(22, 16, -627335948320839),(21, 16, -640794296799723),(20, 7, -268363016974078),(19, 2, -73256682547694),(18, 37, -17341405249557),(17, 9, -37821999522431),(16, 28, -1166835209468536),(15, 10, -243866039373534),(14, 2, -49038216427056),(13, 9, -355445265114143),(12, 4, -97940236637944),(11, 1, -24619732859977),(10, 9, -362010313152623),(9, 4, -100402129652374),(8, 1, -25112111462863),(7, 5, -190098337022109),(6, 2, -71683962117222),(5, 3, -75364264373383),(4, 1, -25126032622339),(3, 2, -50196205275090),(2, 1, -25107383410529),(1, 1, -25107383410529),(0, 1, -25112023797021)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,8,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨37,4,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,2,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,7,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08375

namespace NOTTKernel.R08375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08375

namespace NOTTKernel.R08375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08375

namespace NOTTKernel.R08375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08375

namespace NOTTKernel.R08375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08375

namespace NOTTKernel.R08375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08375

namespace NOTTKernel.R08375
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,11,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08375
