import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,2,5,5,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003675575275,[],[[618689152892400000,0,0,1],[354641459310200000,0,3,4],[13334693898750000000,25,6,20,157],[5250821820000000,1,0],[5250821820000000,1,1],[5250821820000000,1,2],[5250821820000000,1,3],[5250821820000000,1,4],[5250821820000000,1,5],[5250821820000000,1,6]]⟩
def wire : List Int := (([7,1,-5361252288497,22,0,0,0,270369453249,0,0,1,1,1,269844371067,0,1,0,525082182,2,1,1,269844371067,0,1,0,6187416611106,3,2,1,269319288885,0,2,2,1050164364,1,1050164364,5,2,1,269319288885,0,1,1,1050164364,7,3,1,268794206703] ++ [0,2,5,1575246546,3,1575246546,10,2,1,269319288885,0,1,2,1050164364,11,3,1,268794206703,0,2,10,1575246546,3,1575246546,15,4,1,268269124521,0,2,11,2100328728,7,2100328728,21,3,1,268794206703,0,1,5,3547989839648,23,4,1,268269124521,0,2]) ++ ([21,2100328728,7,3548514921830,31,5,1,267744042339,0,2,23,2625410910,15,2625410910,37,3,1,268794206703,0,1,5,1575246546,39,4,1,268269124521,0,2,37,2100328728,7,2100328728,47,5,1,267744042339,0,2,39,2625410910,15,2625410910,53,4,1,268269124521,0,2] ++ ([37,3548514921830,21,2100328728,55,5,1,267744042339,0,3,53,2625410910,39,3549040004012,23,2625410910,63,6,1,267218960157,0,3,55,3150493092,47,3150493092,31,3150493092,87,5,1,1050164364,0,1,23,1336094800785,95,6,1,525082182,0,2,87,3150493092,31,1603313760942,119,6] ++ [1,525082182,0,2,87,3150493092,55,1603313760942,127,7,1,0,0,3,119,3675575274,95,3675575274,63,1870532721099])))
def view : Image := ⟨[0,1,2,3,5,7,10,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127],22,127,-5361252288497,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,270369453249,0,1614865568946,[],[0,1,2,3,5,7,10,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127]⟩] [⟨1,269844371067,0,1614340486764,[(0, 525082182)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,269844371067,0,1614340486764,[(0, 6187416611106)],[2,3,7,10,11,15,23,31,39,47,55,63,87,95,119,127]⟩] [⟨3,269319288885,0,1613290322400,[(2, 1050164364),(1, 1050164364)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,269319288885,0,1613290322400,[(1, 1050164364)],[5,7,15,21,23,31,37,39,47,53,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,268794206703,0,1611715075854,[(5, 1575246546),(3, 1575246546)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 2 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,269319288885,0,1613290322400,[(2, 1050164364)],[10,11,15,31,47,63,95,127]⟩] [⟨7,268794206703,0,1611715075854,[(10, 1575246546),(3, 1575246546)],[11,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,268269124521,0,1609614747126,[(11, 2100328728),(7, 2100328728)],[15,31,47,63,95,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,268794206703,0,1345021197879,[(5, 3547989839648)],[21,23,31,53,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨10,268269124521,0,1342920869151,[(21, 2100328728),(7, 3548514921830)],[23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,267744042339,0,1606989336216,[(23, 2625410910),(15, 2625410910)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,268794206703,0,1878408953829,[(5, 1575246546)],[37,39,47,53,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,268269124521,0,1876308625101,[(37, 2100328728),(7, 2100328728)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,267744042339,0,1873683214191,[(39, 2625410910),(15, 2625410910)],[47,63,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨15,268269124521,0,1609614747126,[(37, 3548514921830),(21, 2100328728)],[53,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,267744042339,0,1606989336216,[(53, 2625410910),(39, 3549040004012),(23, 2625410910)],[55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,267218960157,0,1870532721099,[(55, 3150493092),(47, 3150493092),(31, 3150493092)],[63,127]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,1050164364,0,6826068366,[(23, 1336094800785)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,525082182,0,3675575274,[(87, 3150493092),(31, 1603313760942)],[95,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,525082182,0,3675575274,[(87, 3150493092),(55, 1603313760942)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,0,0,0,[(119, 3675575274),(95, 3675575274),(63, 1870532721099)],[127]⟩]))))))).toArray,[1,2,3,5,7,10,11,15,21,23,31,37,39,47,53,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(21, 58, 27611808453796),(20, 14, 14642831250750),(19, 14, 5738126749986),(18, 4, 4292923237764),(17, 30, -48988047287582),(16, 10, -5695831568802),(15, 2, -3619173747150),(14, 10, -28786194441974),(13, 4, -15237114337784),(12, 1, -5358101795405),(11, 10, -14600536069566),(10, 4, -1051455965376),(9, 1, -1811687202303),(8, 6, -13575334213290),(7, 3, -3700522328367),(6, 1, 827214486973),(5, 3, -9887413857291),(4, 1, -5359677041951),(3, 2, -4532462554978),(2, 1, 826164322609),(1, 1, -5360727206315),(0, 1, -5361252288497)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,120,[]⟩]
def batchB001 : List Choice := [⟨2,8,[]⟩,⟨3,10,[]⟩,⟨5,37,[]⟩,⟨7,10,[]⟩,⟨10,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,8,[]⟩]
def batchB012 : List Choice := [⟨39,4,[]⟩,⟨47,1,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB012))⟩
end NOTTKernel.R06624

namespace NOTTKernel.R06624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06624

namespace NOTTKernel.R06624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06624

namespace NOTTKernel.R06624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06624

namespace NOTTKernel.R06624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 19, 4903140410632683396828726629252416840871316461550454695392916050047511865697564437479853056326806425838119778903397049934178833750048723178860756942311199622066669424172248143271545806433631650609667127434536138950585571166954901330485611875860674934263065106265058471258379878307386915026073857793346640329708478065746808488110660864465940020480222080950572594987217343785972815739346755049838404062830744944153822317204268194117095835410589341808991070737621817200523283848321207276417991516390926290503358761112534078101313283921904633003242928093663123592542836820420874450383080959773552986123055741396400861531869205)] 10 29801864613578406238233808607233)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 6, 4482282532355554819493478830227187694159270397631737658844758232943433644106221269836938682946579332713384551999054048573071543361115701879514093999808661435410849778830250471255318951755636900507959317)] 2 96295),(Sparse.frame 126 [(2251799813685248, 16, 8750438806006323636266420745622965264993564390633469261433691435761875459844628629716801109824820535936788759823682941841843274709107436326570331879251084716281614354359951612157496361205934535855725950708376893917132459174688724482124307723061725476043753549628815375191718975919574674761813667707307391466021170843941835482464530668962850965539008261024336998899116716684097774697845992502740559290357989759560873697586254648901220808039217651563509844890740157890597953423130974072425120787517541957474194570136902561969512258582651731989)] 1 47),(Sparse.frame 127 [(562949953421312, 19, 4903140410632683396828726629252416840871316461550454695392916050047511865697564437479853056326806425838119778903397049934178833750048723178860756942311199622066669424172248143271545806433631650609667127434536138950585571166954901330485611875860674934263065106265058471258379878307386915026073857793346640329708478065746808488110660864465940020480222080950572594987217343785972815739346755049838404062830744944153822317204268194117095835410589341808991070737621817200523283848321207276417991516390926290503358761112534078101313283921904633003242928093663123592542836820420874450383080959773552986123055741396400861531869205)] 7 3469393660032470505479)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 120 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 24 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06624

namespace NOTTKernel.R06624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06624

namespace NOTTKernel.R06624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06624

namespace NOTTKernel.R06624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06624

namespace NOTTKernel.R06624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB012))
end NOTTKernel.R06624

namespace NOTTKernel.R06624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,2,5,5,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06624
