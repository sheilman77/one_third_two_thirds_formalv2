import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,11,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10074160247656,[],[[50000000000000000,7,4,5],[28656147324890000000,1,7],[2143655298468000000000,5,5,7],[92700309570000000,1,0],[92700309570000000,1,1],[92700309570000000,1,2],[92700309570000000,1,3],[92700309570000000,1,4],[92700309570000000,1,5],[92700309570000000,1,6]]⟩
def wire : List Int := (([8,2,-25504215467678,26,0,0,0,2930504949188,0,0,1,1,0,2921234918231,0,1,0,9270030957,2,1,1,6307640216699,0,1,0,-3377135267511,3,2,1,6298370185742,0,2,2,18540061914,1,-6754270535022,5,2,1,2911964887274,0,1,1,18540061914,7,3,1,6289100154785] ++ ([0,2,5,-10131405802533,3,27810092871,9,2,1,2911964887274,0,1,1,18540061914,11,3,1,6289100154785,0,2,9,-10131405802533,3,27810092871,13,3,1,2902694856317,0,2,9,27810092871,5,27810092871,15,4,1,6279830123828,0,3,13,-13508541070044,11,37080123828,7,37080123828,23,4] ++ [1,37080123828,0,1,7,25008080123828,31,5,1,27810092871,0,2,23,46350154785,15,31260100154785,34,2,1,7011059588806,0,1,2,-1406838744214,35,3,1,7001789557849,0,2,34,27810092871,3,-2110258116321,39,4,1,6992519526892,0,2,35,37080123828,7,-2813677488428,43,4,1,6992519526892])) ++ ([0,2,35,37080123828,11,-2813677488428,47,5,1,6983249495935,0,3,43,46350154785,39,46350154785,15,-3517096860535,55,5,1,740499495935,0,2,39,31260100154785,23,-3517096860535,63,6,1,731229464978,0,3,55,55620185742,47,37512120185742,31,-4220516232642,75,4,1,6279830123828,0,1,11,37080123828] ++ ([79,5,1,6270560092871,0,2,75,46350154785,15,46350154785,95,6,1,18540061914,0,2,79,37512120185742,31,55620185742,107,5,1,6983249495935,0,2,75,-3517096860535,43,46350154785,111,6,1,6973979464978,0,3,107,55620185742,79,-4220516232642,47,55620185742,127,7,1,721959434021,0,3] ++ [111,43764140216699,95,-4923935604749,63,64890216699,255,8,1,0,0,1,127,5775675472168])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,255],26,255,-25504215467678,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2930504949188,0,15858194622112,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,255]⟩] [⟨1,2921234918231,0,15848924591155,[(0, 9270030957)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,255]⟩]) (HAppend.hAppend [⟨2,6307640216699,0,26008140486559,[(0, -3377135267511)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,255]⟩] (HAppend.hAppend [⟨3,6298370185742,0,25989600424645,[(2, 18540061914),(1, -6754270535022)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2911964887274,0,15830384529241,[(1, 18540061914)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6289100154785,0,25961790331774,[(5, -10131405802533),(3, 27810092871)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2911964887274,0,18686729230773,[(1, 18540061914)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6289100154785,0,32204540331774,[(9, -10131405802533),(3, 27810092871)],[11,15,31,43,47,63,75,79,95,107,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2902694856317,0,18658919137902,[(9, 27810092871),(5, 27810092871)],[13,15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6279830123828,0,32167460207946,[(13, -13508541070044),(11, 37080123828),(7, 37080123828)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,37080123828,0,953710207946,[(7, 25008080123828)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,27810092871,0,907360053161,[(23, 46350154785),(15, 31260100154785)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨12,7011059588806,0,37221176246093,[(2, -1406838744214)],[34,35,39,43,47,55,63,107,111,127,255]⟩] [⟨13,7001789557849,0,37193366153222,[(34, 27810092871),(3, -2110258116321)],[35,39,43,47,55,63,107,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,6992519526892,0,37156286029394,[(35, 37080123828),(7, -2813677488428)],[39,47,55,63,111,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,6992519526892,0,43399036029394,[(35, 37080123828),(11, -2813677488428)],[43,47,63,107,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6983249495935,0,43352685874609,[(43, 46350154785),(39, 46350154785),(15, -3517096860535)],[47,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,740499495935,0,5896185874609,[(39, 31260100154785),(23, -3517096860535)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,731229464978,0,5840565688867,[(55, 55620185742),(47, 37512120185742),(31, -4220516232642)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨19,6279830123828,0,38410210207946,[(11, 37080123828)],[75,79,95,107,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,6270560092871,0,38363860053161,[(75, 46350154785),(15, 46350154785)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,18540061914,0,851739867419,[(79, 37512120185742),(31, 55620185742)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨22,6983249495935,0,49595435874609,[(75, -3517096860535),(43, 46350154785)],[107,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,6973979464978,0,49539815688867,[(107, 55620185742),(79, -4220516232642),(47, 55620185742)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,721959434021,0,5775675472168,[(111, 43764140216699),(95, -4923935604749),(63, 64890216699)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨25,0,0,0,[(127, 5775675472168)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127]⟩
def initial : Sparse.Cells := [(25, 102, 735515852421060),(24, 102, 146396954259924),(23, 40, -1419063809132200),(22, 9, -307413098912635),(21, 22, 3741438492882),(20, 11, -367063352796721),(19, 3, -96552977265132),(18, 40, -83115309132200),(17, 9, -45217598912635),(16, 20, -699774664250300),(15, 6, -200586931994608),(14, 6, -200586931994608),(13, 3, -95592922264192),(12, 1, -30288189479403),(11, 11, -42440352796721),(10, 3, -21639977265132),(9, 8, -271020227234224),(8, 2, -50897190563872),(7, 3, -96664217636616),(6, 1, -25476405374807),(5, 3, -96664217636616),(4, 1, -25476405374807),(3, 2, -61112026645018),(2, 1, -28881350735189),(1, 1, -25494945436721),(0, 1, -25504215467678)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,16,[]⟩,⟨7,10,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,5,[]⟩,⟨15,0,[]⟩,⟨23,15,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03687

namespace NOTTKernel.R03687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03687

namespace NOTTKernel.R03687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03687

namespace NOTTKernel.R03687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03687

namespace NOTTKernel.R03687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03687

namespace NOTTKernel.R03687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03687

namespace NOTTKernel.R03687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,11,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03687
