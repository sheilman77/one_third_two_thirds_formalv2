import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,5,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034717962041,[],[[234526904858100000,4,4,5],[38273654757100000,7,5,6],[23496087938360000000,1,7],[1482096427129000000000,5,6,7],[43397452550000000,1,0],[43397452550000000,1,1],[43397452550000000,1,2],[43397452550000000,1,3],[43397452550000000,1,4],[43397452550000000,1,5],[43397452550000000,1,6]]⟩
def wire : List Int := (([8,2,-19968003621082,30,0,0,0,2379987010619,0,0,1,1,0,2375647265364,0,1,0,4339745255,2,1,1,2375647265364,0,1,0,4339745255,3,2,1,2542043106846,0,2,2,-332791682964,1,-332791682964,5,2,1,4804695636226,0,1,1,-4858096741724,7,3,1,5141827064445] ++ ([0,2,5,-1011394284657,3,-7799351872797,9,2,1,2371307520109,0,1,1,8679490510,11,3,1,2537703361591,0,2,9,-499187524446,3,13019235765,13,3,1,4800355890971,0,2,9,-7287145112586,5,13019235765,15,4,1,5137487319190,0,3,13,-1348525712876,11,-10399135830396,7,17358981020,19,3] ++ [1,21698726274,0,1,3,7561033141716,23,4,1,2621482683873,0,2,19,-10399135830396,7,10081377522288,27,4,1,17358981019,0,2,19,17358981020,11,10081377522288,31,5,1,2617142938618,0,3,27,-12998919787995,23,21698726275,15,12601721902860,39,4,1,2533363616337,0,1,7,10433853792432,47,5])) ++ (([1,2529023871082,0,2,39,21698726275,15,13042317240540,55,5,1,13019235765,0,2,39,12601721902860,23,13042317240540,63,6,1,8679490510,0,3,55,26038471530,47,15122066283432,31,15650780688648,69,3,1,5663528512423,0,1,5,-2576498628591,71,4,1,6000659940642,0,2,69,-1348525712876,7,-3435331504788] ++ [77,4,1,5659188767168,0,2,69,17358981020,13,-3435331504788,79,5,1,5996320195387,0,3,77,-1685657141095,71,21698726275,15,-4294164380985,87,5,1,3480315560070,0,2,71,12601721902860,23,-4294164380985,95,6,1,3475975814815,0,3,87,26038471530,79,15122066283432,31,-5152997257182,103,5,1,3392196492534]) ++ ([0,2,71,13042317240540,39,-4294164380985,111,6,1,3387856747279,0,3,103,26038471530,79,15650780688648,47,-5152997257182,119,6,1,871852111962,0,3,103,15122066283432,87,15650780688648,55,-5152997257182,127,7,1,867512366707,0,4,119,30378216785,111,17642410664004,95,18259244136756,63,-6011830133379,239,7,1,2520344380572] ++ [0,1,111,6072586566949,255,8,1,0,0,2,239,20162755044576,127,6940098933656])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,239,255],30,255,-19968003621082,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2379987010619,0,10830069885957,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend [⟨1,2375647265364,0,10825730140702,[(0, 4339745255)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,239,255]⟩] [⟨2,2375647265364,0,10825730140702,[(0, 4339745255)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2542043106846,0,11158521823666,[(2, -332791682964),(1, -332791682964)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4804695636226,0,22978488682442,[(1, -4858096741724)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5141827064445,0,23989882967099,[(5, -1011394284657),(3, -7799351872797)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2371307520109,0,13162319698772,[(1, 8679490510)],[9,11,13,15,27,31,47,63,77,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2537703361591,0,13661507223218,[(9, -499187524446),(3, 13019235765)],[11,15,27,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4800355890971,0,27744126611373,[(9, -7287145112586),(5, 13019235765)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5137487319190,0,29092652324249,[(13, -1348525712876),(11, -10399135830396),(7, 17358981020)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,21698726274,0,3597488681950,[(3, 7561033141716)],[19,23,27,31,55,63,87,95,119,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,2621482683873,0,13996624512347,[(19, -10399135830396),(7, 10081377522288)],[23,31,55,63,87,95,119,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,17358981019,0,3580129700930,[(19, 17358981020),(11, 10081377522288)],[27,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2617142938618,0,16579049488925,[(27, -12998919787995),(23, 21698726275),(15, 12601721902860)],[31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2533363616337,0,13556029174667,[(7, 10433853792432)],[39,47,55,63,103,111,119,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2529023871082,0,16050335083709,[(39, 21698726275),(15, 13042317240540)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,13019235765,0,954307271807,[(39, 12601721902860),(23, 13042317240540)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,8679490510,0,928268800277,[(55, 26038471530),(47, 15122066283432),(31, 15650780688648)],[63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,5663528512423,0,33786334961537,[(5, -2576498628591)],[69,71,77,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6000659940642,0,35134860674413,[(69, -1348525712876),(7, -3435331504788)],[71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,5659188767168,0,38547633145213,[(69, 17358981020),(13, -3435331504788)],[77,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,5996320195387,0,40233290286308,[(77, -1685657141095),(71, 21698726275),(15, -4294164380985)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,3480315560070,0,22621257839089,[(71, 12601721902860),(23, -4294164380985)],[87,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,3475975814815,0,25199343070412,[(87, 26038471530),(79, 15122066283432),(31, -5152997257182)],[95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,3392196492534,0,22092543433873,[(71, 13042317240540),(39, -4294164380985)],[103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,3387856747279,0,24582509597660,[(103, 26038471530),(79, 15650780688648),(47, -5152997257182)],[111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,871852111962,0,6970477150441,[(103, 15122066283432),(87, 15650780688648),(55, -5152997257182)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,867512366707,0,6940098933656,[(119, 30378216785),(111, 17642410664004),(95, 18259244136756),(63, -6011830133379)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨28,2520344380572,0,20162755044576,[(111, 6072586566949)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 20162755044576),(127, 6940098933656)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,239]⟩
def initial : Sparse.Cells := [(29, 169, 564896136334102),(28, 33, -404758798890601),(27, 136, -639569436223521),(26, 24, -162973917079232),(25, 33, -605154155599918),(24, 7, -132513981807649),(23, 42, -878796579308736),(22, 9, -190191237225713),(21, 15, -475642542133986),(20, 3, -86302434154387),(19, 4, -121077549238766),(18, 1, -27398259246142),(17, 37, -120023952159336),(16, 8, -45756210170270),(15, 11, -175258641459711),(14, 3, -50723208388088),(13, 18, -347274189815011),(12, 5, -56213038861061),(11, 5, -98049753693462),(10, 2, -25470844834150),(9, 8, -228939067174768),(8, 2, -52050870879689),(7, 3, -61021044555815),(6, 1, -19954984385317),(5, 3, -82024769765384),(4, 1, -24821760617551),(3, 2, -40592911117582),(2, 1, -19963663875827),(1, 1, -19963663875827),(0, 1, -19968003621082)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,42,[]⟩,⟨3,34,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩]
def batchB004 : List Choice := [⟨9,8,[]⟩,⟨11,8,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,26,[]⟩,⟨23,10,[]⟩,⟨27,6,[]⟩,⟨31,2,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,6,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def batchB025 : List Choice := [⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB025))⟩
end NOTTKernel.R02530

namespace NOTTKernel.R02530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02530

namespace NOTTKernel.R02530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02530

namespace NOTTKernel.R02530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02530

namespace NOTTKernel.R02530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02530

namespace NOTTKernel.R02530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02530

namespace NOTTKernel.R02530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB025 : batchB025.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02530

namespace NOTTKernel.R02530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB025))
end NOTTKernel.R02530

namespace NOTTKernel.R02530
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,5,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02530
