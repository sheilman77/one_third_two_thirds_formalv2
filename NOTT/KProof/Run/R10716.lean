import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,15,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10060769740213,[],[[25579954922670000,7,5,6],[28613792067590000,7,6,7],[22903126504870000,7,7,8],[4580625300974000000,32,8,500,4721,9442,3],[67521933570000000,1,0],[67521933570000000,1,1],[67521933570000000,1,2],[67521933570000000,1,3],[67521933570000000,1,4],[67521933570000000,1,5],[67521933570000000,1,6],[67521933570000000,1,7],[67521933570000000,1,8]]⟩
def wire : List Int := (([9,7,-18370047849360,27,0,0,0,2351082390697,0,0,1,1,0,2344330197340,0,1,0,6752193357,2,1,0,2344330197340,0,1,0,6752193357,3,2,1,2337578003983,0,2,2,13504386714,1,13504386714,5,2,1,2337578003983,0,1,1,13504386714,7,3,1,2900083019905] ++ ([0,2,5,-1687515047766,3,-1687515047766,15,4,1,3604526628388,0,1,7,-2817774433932,31,5,1,4233564214634,0,1,15,-3145187931230,63,6,1,1033026749408,0,1,31,19203224791356,95,6,1,3212232504946,0,1,31,6127990258128,127,7,1,11695039720,0,2,95,22403762256582,63,7149321967816] ++ [143,5,1,3599583782025,0,1,15,24714231815,159,6,1,4228621368271,0,2,143,-3774225517476,31,29657078178,191,7,1,1028083903045,0,2,159,22403762256582,63,34599924541,223,7,1,3207289658583,0,2,159,7149321967816,95,34599924541,255,8,1,6752193357,0,3,223,25604299721808,191,8170653677504])) ++ ([127,39542770904,263,4,1,2893330826548,0,1,7,27008773428,271,5,1,3597774435031,0,2,263,-3522218042415,15,33760966785,287,6,1,4226812021277,0,2,271,-3774225517476,31,40513160142,319,7,1,1026274556051,0,2,287,22403762256582,63,47265353499,351,7,1,3205480311589,0,2,287,7149321967816] ++ ([95,47265353499,383,8,1,4942846363,0,3,351,25604299721808,319,8170653677504,127,54017546856,399,6,1,3592831588668,0,2,271,29657078178,143,40513160142,415,7,1,4221869174914,0,3,399,-4403263103722,287,34599924541,159,47265353499,447,8,1,1021331709688,0,3,415,25604299721808,319,39542770904,191,54017546856] ++ [479,8,1,3200537465226,0,3,415,8170653677504,351,39542770904,223,54017546856,511,9,1,0,0,4,479,28804837187034,447,9191985387192,383,44485617267,255,60769740213])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,263,271,287,319,351,383,399,415,447,479,511],27,511,-18370047849360,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2351082390697,0,18820829090438,[],[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,263,271,287,319,351,383,399,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2344330197340,0,18814076897081,[(0, 6752193357)],[1,3,5,7,15,31,63,95,127,143,159,191,223,255,263,271,287,319,351,383,399,415,447,479,511]⟩] [⟨2,2344330197340,0,18814076897081,[(0, 6752193357)],[2,3,7,15,31,63,95,127,143,159,191,223,255,263,271,287,319,351,383,399,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,2337578003983,0,18800572510367,[(2, 13504386714),(1, 13504386714)],[3,7,15,31,63,95,127,143,159,191,223,255,263,271,287,319,351,383,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2337578003983,0,18800572510367,[(1, 13504386714)],[5,7,15,31,63,95,127,143,159,191,223,255,263,271,287,319,351,383,399,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2900083019905,0,20488087558133,[(5, -1687515047766),(3, -1687515047766)],[7,15,31,63,95,127,143,159,191,223,255,263,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,3604526628388,0,23305861992065,[(7, -2817774433932)],[15,31,63,95,127,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4233564214634,0,26451049923295,[(15, -3145187931230)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,1033026749408,0,7247825131939,[(31, 19203224791356)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨9,3212232504946,0,22502265420705,[(31, 6127990258128)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,11695039720,0,98503164123,[(95, 22403762256582),(63, 7149321967816)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,3599583782025,0,26860960156823,[(15, 24714231815)],[143,159,191,223,255,399,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4228621368271,0,30635185674299,[(143, -3774225517476),(31, 29657078178)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,1028083903045,0,8231423417717,[(159, 22403762256582),(63, 34599924541)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3207289658583,0,25665069462021,[(159, 7149321967816),(95, 34599924541)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,6752193357,0,60769740213,[(223, 25604299721808),(191, 8170653677504),(127, 39542770904)],[255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2893330826548,0,23322457991462,[(7, 27008773428)],[263,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3597774435031,0,26844676033877,[(263, -3522218042415),(15, 33760966785)],[271,287,319,351,383,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,4226812021277,0,30618901551353,[(271, -3774225517476),(31, 40513160142)],[287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,1026274556051,0,8215139294771,[(287, 22403762256582),(63, 47265353499)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3205480311589,0,25648785339075,[(287, 7149321967816),(95, 47265353499)],[351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,4942846363,0,44485617267,[(351, 25604299721808),(319, 8170653677504),(127, 54017546856)],[383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,3592831588668,0,30393022005278,[(271, 29657078178),(143, 40513160142)],[399,415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4221869174914,0,34796285109000,[(399, -4403263103722),(287, 34599924541),(159, 47265353499)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,1021331709688,0,9191985387192,[(415, 25604299721808),(319, 39542770904),(191, 54017546856)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,3200537465226,0,28804837187034,[(415, 8170653677504),(351, 39542770904),(223, 54017546856)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(479, 28804837187034),(447, 9191985387192),(383, 44485617267),(255, 60769740213)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,143,159,191,223,255,263,271,287,319,351,383,399,415,447,479]⟩
def initial : Sparse.Cells := [(26, 144, 943405858445682),(25, 45, -855602859378663),(24, 45, -129927342784509),(23, 24, -643599236914263),(22, 9, -207253123718754),(21, 30, 121355963433324),(20, 12, -234717267283239),(19, 12, -58201601084661),(18, 9, -239586125781813),(17, 6, -139061506110732),(16, 3, -60030892630881),(15, 24, 94930039052238),(14, 9, -174342714613809),(13, 9, -43590369281529),(12, 6, -157725610922061),(11, 3, -68491099557516),(10, 6, 8651285728344),(9, 3, -59616835272267),(8, 3, -20391131672583),(7, 3, -78000806046651),(6, 3, -68565242252961),(5, 3, -60111918951165),(4, 1, -18349791269289),(3, 2, -36699582538578),(2, 1, -18363295656003),(1, 1, -18363295656003),(0, 1, -18370047849360)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10716

namespace NOTTKernel.R10716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10716

namespace NOTTKernel.R10716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10716

namespace NOTTKernel.R10716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10716

namespace NOTTKernel.R10716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10716

namespace NOTTKernel.R10716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10716

namespace NOTTKernel.R10716
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,15,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10716
