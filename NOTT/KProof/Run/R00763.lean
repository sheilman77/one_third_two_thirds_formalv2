import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,3,35],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036501982635,[],[[173336559076600000,4,1,2],[288442411506100000,4,4,5],[1648762789230000000000,5,5,6],[1354895675784000,12,3,5],[118927591457900000000,25,6,20,157],[52145689480000000,1,0],[52145689480000000,1,1],[52145689480000000,1,2],[52145689480000000,1,3],[52145689480000000,1,4],[52145689480000000,1,5],[52145689480000000,1,6]]⟩
def wire : List Int := (([7,4,-15222533440085,26,0,0,0,2541242826798,0,0,1,1,1,2662217272858,0,1,0,-120974446060,2,1,1,676473652077,0,1,0,1864769174721,3,2,1,2656196962944,0,2,2,-3959446621734,1,12040619828,5,2,1,4474165355246,0,1,1,-3623896164776,7,3,1,4468145045332] ++ ([0,2,5,18060929742,3,-5435844247164,9,2,1,1302107028126,0,1,1,2720220489464,11,3,1,1296086718212,0,2,9,18060929742,3,4080330734196,13,3,1,3114055110514,0,2,9,-5435844247164,5,4080330734196,15,4,1,3108034800600,0,3,13,24081239656,11,-7247792329552,7,5440440978928,21,3] ++ [1,1374540595661,0,1,5,9298874278755,23,4,1,1368520285747,0,2,21,24081239656,7,12398499038340,29,4,1,14430350929,0,2,21,5440440978928,13,12398499038340,31,5,1,8410041015,0,3,29,30101549570,23,6800551223660,15,15498123797925,35,3,1,3382790530805,0,1,3,-2179780703583,39,4])) ++ ([1,5194738613193,0,2,35,-7247792329552,7,-2906374271444,43,4,1,2022680286073,0,2,35,5440440978928,11,-2906374271444,47,5,1,3834628368461,0,3,43,-9059740411940,39,6800551223660,15,-3632967839305,55,5,1,2095113853608,0,2,39,15498123797925,23,-3632967839305,63,6,1,735003608876,0,3,55,8160661468392] ++ ([47,18597748557510,31,-4359561407166,99,4,1,2647786921929,0,1,35,2940014435504,103,5,1,4459735004317,0,2,99,-9059740411940,39,3675018044380,107,5,1,1287676677197,0,2,99,6800551223660,43,3675018044380,111,6,1,3099624759585,0,3,107,-10871688494328,103,8160661468392,47,4410021653256,119,6,1,1360110244732] ++ [0,2,103,18597748557510,55,4410021653256,127,7,1,0,0,3,119,9520771713124,111,21697373317095,63,5145025262132])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,99,103,107,111,119,127],26,127,-15222533440085,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2541242826798,0,10377466239116,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩] (HAppend.hAppend [⟨1,2662217272858,0,10498440685176,[(0, -120974446060)],[1,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩] [⟨2,676473652077,0,9156679435801,[(0, 1864769174721)],[2,3,7,11,15,23,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩])) (HAppend.hAppend [⟨3,2656196962944,0,13116126057535,[(2, -3959446621734),(1, 12040619828)],[3,7,11,15,23,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4474165355246,0,15554880662219,[(1, -3623896164776)],[5,7,13,15,21,23,29,31,39,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4468145045332,0,19984514116966,[(5, 18060929742),(3, -5435844247164)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1302107028126,0,7778220195712,[(1, 2720220489464)],[9,11,13,15,29,31,43,47,63,107,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1296086718212,0,9035795323339,[(9, 18060929742),(3, 4080330734196)],[11,15,31,43,47,63,107,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3114055110514,0,13214064442876,[(9, -5435844247164),(5, 4080330734196)],[13,15,29,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3108034800600,0,16283587652891,[(13, 24081239656),(11, -7247792329552),(7, 5440440978928)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,1374540595661,0,6256006383464,[(5, 9298874278755)],[21,23,29,31,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,1368520285747,0,7586015078626,[(21, 24081239656),(7, 12398499038340)],[23,31,55,63,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,14430350929,0,815565404536,[(21, 5440440978928),(13, 12398499038340)],[29,31,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,8410041015,0,785463854966,[(29, 30101549570),(23, 6800551223660),(15, 15498123797925)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,3382790530805,0,19941143846075,[(3, -2179780703583)],[35,39,43,47,55,63,99,103,107,111,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,5194738613193,0,28803810528449,[(35, -7247792329552),(7, -2906374271444)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,2022680286073,0,14500702867147,[(35, 5440440978928),(11, -2906374271444)],[43,47,63,107,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,3834628368461,0,23742773819642,[(43, -9059740411940),(39, 6800551223660),(15, -3632967839305)],[47,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,2095113853608,0,13305686730524,[(39, 15498123797925),(23, -3632967839305)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,735003608876,0,5145025262132,[(55, 8160661468392),(47, 18597748557510),(31, -4359561407166)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 35 (default : Site)) (HAppend.hAppend [⟨20,2647786921929,0,17626236046427,[(35, 2940014435504)],[99,103,107,111,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,4459735004317,0,28118520270634,[(99, -9059740411940),(39, 3675018044380)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,1287676677197,0,10825684822767,[(99, 6800551223660),(43, 3675018044380)],[107,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,3099624759585,0,21697373317095,[(107, -10871688494328),(103, 8160661468392),(47, 4410021653256)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,1360110244732,0,9520771713124,[(103, 18597748557510),(55, 4410021653256)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 9520771713124),(111, 21697373317095),(63, 5145025262132)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,99,103,107,111,119]⟩
def initial : Sparse.Cells := [(25, 90, 288649854222040),(24, 16, -78343393669564),(23, 32, -537128917588620),(22, 7, -71091741589372),(21, 7, -153565258094492),(20, 2, -31128210689573),(19, 42, -158617189086344),(18, 9, -94652570356946),(17, 18, -372875118481812),(16, 5, -71939723569019),(15, 5, -122692656802939),(14, 2, -37008239560581),(13, 15, -33901506390804),(12, 3, -12377295677128),(11, 4, -34918661186412),(10, 1, -9668529772166),(9, 8, -137883049454014),(8, 2, -32946204960570),(7, 3, -37093243151962),(6, 1, -12623287396681),(5, 3, -62469709768922),(4, 1, -18967404050921),(3, 2, -32648678153415),(2, 1, -13357764265364),(1, 1, -15343507886145),(0, 1, -15222533440085)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨9,8,[]⟩,⟨11,3,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨21,12,[]⟩,⟨23,2,[]⟩,⟨29,4,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00763

namespace NOTTKernel.R00763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00763

namespace NOTTKernel.R00763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00763

namespace NOTTKernel.R00763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00763

namespace NOTTKernel.R00763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00763

namespace NOTTKernel.R00763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00763

namespace NOTTKernel.R00763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,3,35],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00763
