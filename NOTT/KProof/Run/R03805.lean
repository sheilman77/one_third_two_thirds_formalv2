import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,15,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10064472690456,[],[[50000000000000000,7,4,5],[28227725435620000000,1,7],[2185286542745000000000,5,5,7],[80590863070000000,1,0],[80590863070000000,1,1],[80590863070000000,1,2],[80590863070000000,1,3],[80590863070000000,1,4],[80590863070000000,1,5],[80590863070000000,1,6]]⟩
def wire : List Int := (([8,2,-25057777936044,24,0,0,0,2879186147711,0,0,1,1,0,2871127061404,0,1,0,8059086307,2,1,1,6299163604149,0,1,0,-3419977456438,3,2,1,6291104517842,0,2,2,16118172614,1,-6839954912876,5,2,1,2863067975097,0,1,1,16118172614,7,3,1,6283045431535] ++ [0,2,5,-10259932369314,3,24177258921,9,2,1,2863067975097,0,1,1,16118172614,11,3,1,6283045431535,0,2,9,-10259932369314,3,24177258921,13,3,1,2855008888790,0,2,9,24177258921,5,24177258921,15,4,1,6274986345228,0,3,13,-13679909825752,11,32236345228,7,32236345228,23,4]) ++ ([1,32236345228,0,1,7,25003236345228,31,5,1,24177258921,0,2,23,40295431535,15,31254045431535,34,2,1,6920531432352,0,1,2,-1242735656406,35,3,1,6912472346045,0,2,34,24177258921,3,-1864103484609,39,4,1,6904413259738,0,2,35,32236345228,7,-2485471312812,43,4,1,6904413259738] ++ ([0,2,35,32236345228,11,-2485471312812,47,5,1,6896354173431,0,3,43,40295431535,39,40295431535,15,-3106839141015,55,5,1,653604173431,0,2,39,31254045431535,23,-3106839141015,63,6,1,645545087124,0,3,55,48354517842,47,37504854517842,31,-3728206969218,79,5,1,6266927258921,0,1,15,40295431535] ++ [95,6,1,16118172614,0,2,79,37504854517842,31,48354517842,111,6,1,6888295087124,0,2,79,-3728206969218,47,48354517842,127,7,1,637486000817,0,3,111,43755663604149,95,-4349574797421,63,56413604149,255,8,1,0,0,1,127,5099888006536])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,255],24,255,-25057777936044,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2879186147711,0,15606444393327,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,255]⟩] [⟨1,2871127061404,0,15598385307020,[(0, 8059086307)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,6299163604149,0,25882494935255,[(0, -3419977456438)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,6291104517842,0,25866376762641,[(2, 16118172614),(1, -6839954912876)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2863067975097,0,15582267134406,[(1, 16118172614)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6283045431535,0,25842199503720,[(5, -10259932369314),(3, 24177258921)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2863067975097,0,18396980591661,[(1, 16118172614)],[9,11,13,15,31,43,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6283045431535,0,32084949503720,[(9, -10259932369314),(3, 24177258921)],[11,15,31,43,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2855008888790,0,18372803332740,[(9, 24177258921),(5, 24177258921)],[13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6274986345228,0,32052713158492,[(13, -13679909825752),(11, 32236345228),(7, 32236345228)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,32236345228,0,838963158492,[(7, 25003236345228)],[23,31,55,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,24177258921,0,798667726957,[(23, 40295431535),(15, 31254045431535)],[31,63,95,127,255]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6920531432352,0,36515115164211,[(2, -1242735656406)],[34,35,39,43,47,55,63,111,127,255]⟩] [⟨13,6912472346045,0,36490937905290,[(34, 24177258921),(3, -1864103484609)],[35,39,43,47,55,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,6904413259738,0,36458701560062,[(35, 32236345228),(7, -2485471312812)],[39,47,55,63,111,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,6904413259738,0,42701451560062,[(35, 32236345228),(11, -2485471312812)],[43,47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6896354173431,0,42661156128527,[(43, 40295431535),(39, 40295431535),(15, -3106839141015)],[47,63,111,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,653604173431,0,5204656128527,[(39, 31254045431535),(23, -3106839141015)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,645545087124,0,5156301610685,[(55, 48354517842),(47, 37504854517842),(31, -3728206969218)],[63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,6266927258921,0,38255167726957,[(15, 40295431535)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,16118172614,0,750313209115,[(79, 37504854517842),(31, 48354517842)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,6888295087124,0,48855551610685,[(79, -3728206969218),(47, 48354517842)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,637486000817,0,5099888006536,[(111, 43755663604149),(95, -4349574797421),(63, 56413604149)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨23,0,0,0,[(127, 5099888006536)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(23, 87, 544420444127176),(22, 87, 100730187558544),(21, 28, -983127877082696),(20, 19, -6296886314613),(19, 8, -268055863986412),(18, 40, -54618252975280),(17, 9, -39115051464721),(16, 20, -686213447699380),(15, 6, -196732026155494),(14, 6, -196732026155494),(13, 3, -93775831741666),(12, 1, -29720491048888),(11, 11, -38811758167199),(10, 3, -20586780475392),(9, 8, -268378227438692),(8, 2, -50018846836404),(7, 3, -95596489511076),(6, 1, -25033600677123),(5, 3, -95596489511076),(4, 1, -25033600677123),(3, 2, -60351310982481),(2, 1, -28477755392482),(1, 1, -25049718849737),(0, 1, -25057777936044)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,16,[]⟩,⟨7,10,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,21,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03805

namespace NOTTKernel.R03805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03805

namespace NOTTKernel.R03805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03805

namespace NOTTKernel.R03805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03805

namespace NOTTKernel.R03805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03805

namespace NOTTKernel.R03805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03805

namespace NOTTKernel.R03805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,15,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03805
