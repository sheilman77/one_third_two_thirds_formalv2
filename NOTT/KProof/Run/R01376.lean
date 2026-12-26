import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,103],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038473995784,[],[[18720509270880000,7,4,5],[33800044694900000,7,5,6],[16948114842180000000,1,7],[1690002234745000000000,5,6,7],[1367940133932000,13,3,5,6],[48092494730000000,1,0],[48092494730000000,1,1],[48092494730000000,1,2],[48092494730000000,1,3],[48092494730000000,1,4],[48092494730000000,1,5],[48092494730000000,1,6]]⟩
def wire : List Int := (([8,5,-12427465180413,28,0,0,0,1728476230527,0,0,1,1,0,1723666981054,0,1,0,4809249473,2,1,0,1723666981054,0,1,0,4809249473,3,2,0,1718857731581,0,2,2,9618498946,1,9618498946,5,2,1,1718857731581,0,1,1,9618498946,7,3,1,4709449085673] ++ ([0,2,5,-8971774062276,3,-8971774062276,9,2,1,350917597649,0,1,1,2745498766810,11,3,1,346108348176,0,2,9,14427748419,3,4118248150215,13,3,1,346108348176,0,2,9,14427748419,5,4118248150215,15,4,1,3336699702268,0,3,13,-11962365416368,11,-11962365416368,7,5490997533620,23,4] ++ [1,2367290651185,0,1,7,9368633737952,31,5,1,994541267780,0,2,23,6863746917025,15,11710792172440,39,4,1,3724526316839,0,1,7,3939691075336,47,5,1,2351776933434,0,2,39,6863746917025,15,4924613844170,55,5,1,1382367882351,0,2,39,11710792172440,23,4924613844170,63,6,1,9618498946])) ++ ([0,3,55,8236496300430,47,14052950606928,31,5909536613004,71,4,1,4704639836200,0,1,7,19236997892,79,5,1,3331890452795,0,2,71,6863746917025,15,24046247365,87,5,1,2362481401712,0,2,71,11710792172440,23,24046247365,95,6,1,989732018307,0,3,87,8236496300430,79,14052950606928,31,28855496838] ++ ([103,5,1,3719717067366,0,2,71,4924613844170,39,24046247365,111,6,1,2346967683961,0,3,103,8236496300430,79,5909536613004,47,28855496838,119,6,1,1377558632878,0,3,103,14052950606928,87,5909536613004,55,28855496838,127,7,1,4809249473,0,4,119,9609245683835,111,16395109041416,95,6894459381838,63,33664746311] ++ [231,6,1,3714907817893,0,1,103,28855496838,239,7,1,2342158434488,0,2,231,9609245683835,111,33664746311,247,7,1,1372749383405,0,2,231,16395109041416,119,33664746311,255,8,1,0,0,3,247,10981995067240,239,18737267475904,127,38473995784])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255],28,255,-12427465180413,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1728476230527,0,8494837875873,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend [⟨1,1723666981054,0,8490028626400,[(0, 4809249473)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] [⟨2,1723666981054,0,9857968760332,[(0, 4809249473)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend [⟨3,1718857731581,0,9848350261386,[(2, 9618498946),(1, 9618498946)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1718857731581,0,9848350261386,[(1, 9618498946)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4709449085673,0,22214056010076,[(5, -8971774062276),(3, -8971774062276)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,350917597649,0,5744529859590,[(1, 2745498766810)],[9,11,13,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,346108348176,0,5730102111171,[(9, 14427748419),(3, 4118248150215)],[11,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,346108348176,0,5730102111171,[(9, 14427748419),(5, 4118248150215)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3336699702268,0,17692467527539,[(13, -11962365416368),(11, -11962365416368),(7, 5490997533620)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2367290651185,0,12845422272124,[(7, 9368633737952)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,994541267780,0,5981675355099,[(23, 6863746917025),(15, 11710792172440)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,3724526316839,0,20019427214965,[(7, 3939691075336)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2351776933434,0,14125089349023,[(39, 6863746917025),(15, 4924613844170)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1382367882351,0,8308635042525,[(39, 11710792172440),(23, 4924613844170)],[55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,9618498946,0,72138742095,[(55, 8236496300430),(47, 14052950606928),(31, 5909536613004)],[63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,4704639836200,0,26880221850492,[(7, 19236997892)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3331890452795,0,20985883984550,[(71, 6863746917025),(15, 24046247365)],[79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,2362481401712,0,15169429678052,[(71, 11710792172440),(23, 24046247365)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,989732018307,0,6932933377622,[(87, 8236496300430),(79, 14052950606928),(31, 28855496838)],[95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,3719717067366,0,23700670286547,[(71, 4924613844170),(39, 24046247365)],[103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,2346967683961,0,16433583037200,[(103, 8236496300430),(79, 5909536613004),(47, 28855496838)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1377558632878,0,9647719679619,[(103, 14052950606928),(87, 5909536613004),(55, 28855496838)],[119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4809249473,0,38473995784,[(119, 9609245683835),(111, 16395109041416),(95, 6894459381838),(63, 33664746311)],[127,255]⟩] (List.replicate 103 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,3714907817893,0,27377104108656,[(103, 28855496838)],[231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2342158434488,0,18737267475904,[(231, 9609245683835),(111, 33664746311)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1372749383405,0,10981995067240,[(231, 16395109041416),(119, 33664746311)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(247, 10981995067240),(239, 18737267475904),(127, 38473995784)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247]⟩
def initial : Sparse.Cells := [(27, 160, 747281600166533),(26, 24, -87492817953519),(25, 34, -368726211743678),(24, 6, -101412971490303),(23, 102, 298941306499266),(22, 18, -85056466145310),(21, 28, -325911327253093),(20, 6, -101586104471331),(19, 28, -129112155733263),(18, 6, -64940741498673),(17, 11, -195016208399688),(16, 3, -64096723489134),(15, 28, 13004304574082),(14, 6, -38477676475926),(13, 11, -144050305392916),(12, 3, -52335361256802),(11, 11, -73474050778908),(10, 3, -36048533268954),(9, 8, -151703095640549),(8, 2, -17957518697490),(7, 3, -26252307979269),(6, 1, -9677157164130),(5, 3, -64154434482810),(4, 1, -12413037431994),(3, 2, -24826074863988),(2, 1, -12422655930940),(1, 1, -12422655930940),(0, 1, -12427465180413)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,8,[]⟩,⟨11,1,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01376

namespace NOTTKernel.R01376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01376

namespace NOTTKernel.R01376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01376

namespace NOTTKernel.R01376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01376

namespace NOTTKernel.R01376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01376

namespace NOTTKernel.R01376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01376

namespace NOTTKernel.R01376
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,103],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01376
