import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,2,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10064617123168,[],[[220317041804400000,4,4,5],[38984147909780000,7,5,6],[22112475584400000000,1,7],[1695244372934000000000,5,6,7],[80771403960000000,1,0],[80771403960000000,1,1],[80771403960000000,1,2],[80771403960000000,1,3],[80771403960000000,1,4],[80771403960000000,1,5],[80771403960000000,1,6]]⟩
def wire : List Int := (([8,2,-18844761601530,31,0,0,0,2267787541210,0,0,1,1,0,2259710400814,0,1,0,8077140396,2,1,1,4923905770046,0,1,0,-2656118228836,3,2,1,4915828629650,0,2,2,16154280792,1,-5312236457672,5,2,1,2412024066852,0,1,1,-304627332076,7,3,1,5228533102122] ++ ([0,2,5,-8449527105810,3,-938113417416,9,2,1,2251633260418,0,1,1,16154280792,11,3,1,4907751489254,0,2,9,-7968354686508,3,24231421188,13,3,1,2403946926456,0,2,9,-456940998114,5,24231421188,15,4,1,5220455961726,0,3,13,-11266036141080,11,-1250817889888,7,32308561584,21,3] ++ [1,40385701979,0,1,5,7114915094619,23,4,1,2856894737249,0,2,21,-11266036141080,7,9486553459492,29,4,1,32308561583,0,2,21,32308561584,13,9486553459492,31,5,1,2848817596853,0,3,29,-14082545176350,23,40385701980,15,11858191824365,39,4,1,2395869786061,0,1,7,11330653264244,47,5])) ++ (([1,2387792645665,0,2,39,40385701980,15,14163316580305,55,5,1,24231421188,0,2,39,11858191824365,23,14163316580305,63,6,1,16154280792,0,3,55,48462842376,47,14229830189238,31,16995979896366,66,2,1,5423754674760,0,1,2,-999697809428,67,3,1,5415677534364,0,2,66,24231421188,3,-1499546714142] ++ [71,4,1,5728382006836,0,2,67,-1250817889888,7,-1999395618856,75,4,1,5407600393968,0,2,67,32308561584,11,-1999395618856,79,5,1,5720304866440,0,3,75,-1563522362360,71,40385701980,15,-2499244523570,87,5,1,3356743641963,0,2,71,11858191824365,23,-2499244523570,95,6,1,3348666501567,0,3]) ++ ([87,48462842376,79,14229830189238,31,-2999093428284,103,5,1,2895718690775,0,2,71,14163316580305,39,-2499244523570,111,6,1,2887641550379,0,3,103,48462842376,79,16995979896366,47,-2999093428284,119,6,1,524080325902,0,3,103,14229830189238,87,16995979896366,55,-2999093428284,127,7,1,516003185506,0,4,119,56539982772] ++ [111,16601468554111,95,19828643212427,63,-3498942332998,239,7,1,2371638364873,0,1,111,3612022298542,255,8,1,0,0,2,239,18973106918984,127,4128025484048])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,239,255],31,255,-18844761601530,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2267787541210,0,10393191335589,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend [⟨1,2259710400814,0,10385114195193,[(0, 8077140396)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,239,255]⟩] [⟨2,4923905770046,0,22944431945411,[(0, -2656118228836)],[2,3,7,11,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4915828629650,0,22928277664619,[(2, 16154280792),(1, -5312236457672)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2412024066852,0,10689741527269,[(1, -304627332076)],[5,7,13,15,21,23,29,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5228533102122,0,23866391082035,[(5, -8449527105810),(3, -938113417416)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2251633260418,0,12572130332444,[(1, 16154280792)],[9,11,13,15,29,31,47,63,75,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4907751489254,0,27771412030705,[(9, -7968354686508),(3, 24231421188)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2403946926456,0,13029071330558,[(9, -456940998114),(5, 24231421188)],[13,15,29,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5220455961726,0,29022229920593,[(13, -11266036141080),(11, -1250817889888),(7, 32308561584)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,40385701979,0,3574826432650,[(5, 7114915094619)],[21,23,29,31,55,63,87,95,119,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,2856894737249,0,14840862573731,[(21, -11266036141080),(7, 9486553459492)],[23,31,55,63,87,95,119,127,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,32308561583,0,3542517871066,[(21, 32308561584),(13, 9486553459492)],[29,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,2848817596853,0,17625063047416,[(29, -14082545176350),(23, 40385701980),(15, 11858191824365)],[31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2395869786061,0,12535737817791,[(7, 11330653264244)],[39,47,55,63,103,111,119,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2387792645665,0,14858913340288,[(39, 40385701980),(15, 14163316580305)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,24231421188,0,677545993426,[(39, 11858191824365),(23, 14163316580305)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,16154280792,0,629083151050,[(55, 48462842376),(47, 14229830189238),(31, 16995979896366)],[63,127,255]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨18,5423754674760,0,31351125767663,[(2, -999697809428)],[66,67,71,75,79,87,95,103,111,119,127,239,255]⟩] [⟨19,5415677534364,0,31326894346475,[(66, 24231421188),(3, -1499546714142)],[67,71,75,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,5728382006836,0,32577712236363,[(67, -1250817889888),(7, -1999395618856)],[71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,5407600393968,0,36161951572165,[(67, 32308561584),(11, -1999395618856)],[75,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,5720304866440,0,37725473934525,[(75, -1563522362360),(71, 40385701980),(15, -2499244523570)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,3356743641963,0,21180545363186,[(71, 11858191824365),(23, -2499244523570)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3348666501567,0,23956668696475,[(87, 48462842376),(79, 14229830189238),(31, -2999093428284)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2895718690775,0,18414395656058,[(71, 14163316580305),(39, -2499244523570)],[103,111,119,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,2887641550379,0,20729494038159,[(103, 48462842376),(79, 16995979896366),(47, -2999093428284)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,524080325902,0,4184565466820,[(103, 14229830189238),(87, 16995979896366),(55, -2999093428284)],[119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,516003185506,0,4128025484048,[(119, 56539982772),(111, 16601468554111),(95, 19828643212427),(63, -3498942332998)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨29,2371638364873,0,18973106918984,[(111, 3612022298542)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 18973106918984),(127, 4128025484048)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,239]⟩
def initial : Sparse.Cells := [(30, 184, 1177917397744385),(29, 40, -354012956063760),(28, 144, 178570407345873),(27, 26, -26108554607163),(26, 40, -498493848005440),(25, 9, -119587025342114),(24, 45, -731807991228915),(23, 10, -164741750655251),(22, 20, -546534563287150),(21, 6, -149384415779940),(20, 6, -155960438843734),(19, 3, -71109086115270),(18, 1, -22500577639794),(17, 33, -7371828099402),(16, 7, -18814395278612),(15, 11, -139737995173756),(14, 3, -41108752409500),(13, 15, -260626508070774),(12, 3, -31415532768501),(11, 4, -69933484663427),(10, 1, -12026396698591),(9, 8, -212056932512636),(8, 2, -38394551550478),(7, 3, -72374068492854),(6, 1, -18820530180342),(5, 3, -75100712202232),(4, 1, -19141311793210),(3, 2, -45633646468380),(2, 1, -21500879830366),(1, 1, -18836684461134),(0, 1, -18844761601530)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,18,[]⟩,⟨7,0,[]⟩,⟨9,8,[]⟩,⟨11,0,[]⟩,⟨13,4,[]⟩,⟨15,0,[]⟩,⟨21,12,[]⟩,⟨23,4,[]⟩,⟨29,1,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03400

namespace NOTTKernel.R03400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03400

namespace NOTTKernel.R03400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03400

namespace NOTTKernel.R03400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03400

namespace NOTTKernel.R03400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03400

namespace NOTTKernel.R03400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03400

namespace NOTTKernel.R03400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,2,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03400
