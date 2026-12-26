import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,3,71],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10091173740719,[],[[37065726387500000,7,4,5],[31467136806250000,7,5,6],[15847535579020000000,1,7],[1573356840312000000000,5,6,7],[113967175900000000,1,0],[113967175900000000,1,1],[113967175900000000,1,2],[113967175900000000,1,3],[113967175900000000,1,4],[113967175900000000,1,5],[113967175900000000,1,6]]⟩
def wire : List Int := ((([8,2,-12977725818731,34,0,0,0,1664530581030,0,0,1,1,0,1653133863440,0,1,0,11396717590,2,1,1,1653133863440,0,1,0,11396717590,3,2,1,3997209671482,0,2,2,-4688151616084,1,-4688151616084,5,2,1,1641737145850,0,1,1,22793435180,7,3,1,4907081583254] ++ [0,2,5,-9796033312212,3,-2729615735316,9,2,1,1641737145850,0,1,1,22793435180,11,3,1,3985812953892,0,2,9,-7032227424126,3,34190152770,13,3,1,1630340428260,0,2,9,34190152770,5,34190152770,15,4,1,4895684865664,0,3,13,-13061377749616,11,-3639487647088,7,45586870360,23,4]) ++ ([1,267843597553,0,1,7,18556951942804,31,5,1,256446879963,0,2,23,56983587950,15,23196189928505,39,4,1,4673428138470,0,1,7,934613779136,47,5,1,4662031420880,0,2,39,56983587950,15,1168267223920,55,5,1,34190152769,0,2,39,23196189928505,23,1168267223920,63,6,1,22793435179] ++ [0,3,55,68380305540,47,27835427914206,31,1401920668704,67,3,1,3985812953893,0,1,3,34190152767,71,4,1,4895684865665,0,2,67,-3639487647088,7,45586870356,75,4,1,3974416236303,0,2,67,45586870360,11,45586870356,79,5,1,4884288148075,0,3,75,-4549359558860,71,56983587950,15,56983587945])) ++ (([87,5,1,256446879964,0,2,71,23196189928505,23,56983587945,95,6,1,245050162374,0,3,87,68380305540,79,27835427914206,31,68380305534,103,5,1,4662031420881,0,2,71,1168267223920,39,56983587945,111,6,1,4650634703291,0,3,103,68380305540,79,1401920668704,47,68380305534,119,6,1,22793435180] ++ [0,3,103,27835427914206,87,1401920668704,55,68380305534,127,7,1,11396717590,0,4,119,79777023130,111,32474665899907,95,1635574113488,63,79777023123,199,5,1,4884288148075,0,1,71,56983587950,207,6,1,4872891430485,0,2,199,68380305540,79,68380305540,215,6,1,245050162374,0,2,199,27835427914206]) ++ ([87,68380305540,223,7,1,233653444784,0,3,215,79777023130,207,32474665899907,95,79777023130,231,6,1,4650634703291,0,2,199,1401920668704,103,68380305540,239,7,1,4639237985701,0,3,231,79777023130,207,1635574113488,111,79777023130,247,7,1,11396717590,0,3,231,32474665899907,215,1635574113488,119,79777023130] ++ [255,8,1,0,0,4,247,91173740720,239,37113903885608,223,1869227558272,127,91173740720])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255],34,255,-12977725818731,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1664530581030,0,10202707076665,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] [⟨1,1653133863440,0,10191310359075,[(0, 11396717590)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend [⟨2,1653133863440,0,12546782884707,[(0, 11396717590)],[2,3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] [⟨3,3997209671482,0,17234934500791,[(2, -4688151616084),(1, -4688151616084)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1641737145850,0,10168516923895,[(1, 22793435180)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4907081583254,0,19964550236107,[(5, -9796033312212),(3, -2729615735316)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1641737145850,0,11741873764206,[(1, 22793435180)],[9,11,13,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3985812953892,0,21129573713964,[(9, -7032227424126),(3, 34190152770)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1630340428260,0,11707683611436,[(9, 34190152770),(5, 34190152770)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4895684865664,0,24769061361052,[(13, -13061377749616),(11, -3639487647088),(7, 45586870360)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,267843597553,0,1407598293303,[(7, 18556951942804)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,256446879963,0,1572871432547,[(23, 56983587950),(15, 23196189928505)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4673428138470,0,23435520997888,[(7, 934613779136)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4662031420880,0,28006378678049,[(39, 56983587950),(15, 1168267223920)],[47,63,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,34190152769,0,239331069383,[(39, 23196189928505),(23, 1168267223920)],[55,63,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,22793435179,0,170950763843,[(55, 68380305540),(47, 27835427914206),(31, 1401920668704)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,3985812953893,0,21129573713971,[(3, 34190152767)],[67,71,75,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,4895684865665,0,24769061361059,[(67, -3639487647088),(7, 45586870356)],[71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,3974416236303,0,25012816209554,[(67, 45586870360),(11, 45586870356)],[75,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,4884288148075,0,29562175768414,[(75, -4549359558860),(71, 56983587950),(15, 56983587945)],[79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,256446879964,0,1572871432554,[(71, 23196189928505),(23, 56983587945)],[87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,245050162374,0,1726747854208,[(87, 68380305540),(79, 27835427914206),(31, 68380305534)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,4662031420881,0,28006378678056,[(71, 1168267223920),(39, 56983587945)],[103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,4650634703291,0,32565839640627,[(103, 68380305540),(79, 1401920668704),(47, 68380305534)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,22793435180,0,170950763850,[(103, 27835427914206),(87, 1401920668704),(55, 68380305534)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,11396717590,0,91173740720,[(119, 79777023130),(111, 32474665899907),(95, 1635574113488),(63, 79777023123)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 71 (default : Site)) [⟨26,4884288148075,0,29562175768414,[(71, 56983587950)],[199,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,4872891430485,0,34343893458179,[(199, 68380305540),(79, 68380305540)],[207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,245050162374,0,1726747854208,[(199, 27835427914206),(87, 68380305540)],[215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,233653444784,0,1869227558272,[(215, 79777023130),(207, 32474665899907),(95, 79777023130)],[223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,4650634703291,0,32565839640627,[(199, 1401920668704),(103, 68380305540)],[231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,4639237985701,0,37113903885608,[(231, 79777023130),(207, 1635574113488),(111, 79777023130)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨32,11396717590,0,91173740720,[(231, 32474665899907),(215, 1635574113488),(119, 79777023130)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨33,0,0,0,[(247, 91173740720),(239, 37113903885608),(223, 1869227558272),(127, 91173740720)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,199,207,215,223,231,239,247]⟩
def initial : Sparse.Cells := [(33, 318, 2836414552584182),(32, 48, 303803868925290),(31, 73, -1486885132352165),(30, 13, -258631185325380),(29, 73, 385488297537560),(28, 13, 36542978916059),(27, 23, -503605707528553),(26, 5, -105605639755529),(25, 124, 772557039666417),(24, 22, 80703860651616),(23, 37, -766255295264956),(22, 8, -160582191357691),(21, 37, 101644859295693),(20, 8, 2424436656238),(19, 18, -399572814800444),(18, 5, -90228990996125),(17, 5, -105890557695279),(16, 2, -35240581128916),(15, 28, 90395883332145),(14, 6, 4552544856585),(13, 11, -232634086948687),(12, 3, -60703920545847),(11, 11, -3543690821003),(10, 3, -7836906054843),(9, 8, -181447254958050),(8, 2, -25818691026382),(7, 3, -55216344218997),(6, 1, -12943535665961),(5, 3, -63507761883255),(4, 1, -12943535665961),(3, 2, -35308961434450),(2, 1, -12966329101141),(1, 1, -12966329101141),(0, 1, -12977725818731)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[1]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05613

namespace NOTTKernel.R05613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05613

namespace NOTTKernel.R05613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05613

namespace NOTTKernel.R05613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05613

namespace NOTTKernel.R05613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05613

namespace NOTTKernel.R05613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05613

namespace NOTTKernel.R05613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,3,71],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05613
