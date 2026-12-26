import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,39],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002739358072,[],[[154176993608000000,0,3,4],[706359584493700000,0,4,5],[8355994425900000,0,6,7],[65553713736200000,4,1,2],[655537137362000000,27,8688],[3424197590000000,1,0],[3424197590000000,1,1],[3424197590000000,1,2],[3424197590000000,1,3],[3424197590000000,1,4],[3424197590000000,1,5],[3424197590000000,1,6],[3424197590000000,1,7]]⟩
def wire : List Int := (([8,6,-8355915419511,26,0,0,0,705999599032,-3933222824172,0,1,1,0,753380282873,-3933222824172,1,0,-47380683841,2,1,1,2396938312,0,1,0,703602660720,3,2,1,49777622153,0,2,2,-94761367682,1,1407205321440,5,2,1,1360851896877,-3933222824172,1,1,-1214943228008,7,3,1,657249236157] ++ ([0,2,5,2110807982160,3,-1822414842012,9,2,1,753037863114,-3933222824172,1,1,684839518,11,3,1,49435202394,0,2,9,2110807982160,3,1027259277,13,3,1,1360509477118,-3933222824172,2,9,-1822414842012,5,1027259277,15,4,1,656906816398,0,3,13,2814410642880,11,-2429886456016,7,1369679036,23,4] ++ [1,656906816398,0,1,7,1543139615116,31,5,1,656564396639,0,2,23,1712098795,15,1712098795,39,4,1,656906816398,0,1,7,7064965523973,47,5,1,656564396639,0,2,39,1712098795,15,7065307943732,55,5,1,656564396639,0,2,39,1543482034875,23,1712098795,63,6,1,656221976880])) ++ ([0,3,55,2054518554,47,2054518554,31,2054518554,87,5,1,656564396639,0,1,23,1712098795,95,6,1,656221976880,0,2,87,2054518554,31,2054518554,119,6,1,656221976880,0,2,87,2054518554,55,2054518554,127,7,1,655879557121,0,3,119,2396938313,95,2396938313,63,2396938313] ++ ([167,5,1,1027259277,0,1,39,3362957729864,175,6,1,684839518,0,2,167,2054518554,47,4018837286985,183,6,1,684839518,0,2,167,1543824454634,55,4018837286985,191,7,1,342419759,0,3,183,2396938313,175,2396938313,63,4674716844106,247,7,1,342419759,0,2,183,2396938313] ++ [119,4591156899847,255,8,1,0,0,3,247,2739358072,191,2739358072,127,5247036456968])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255],26,255,-8355915419511,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,705999599032,-3933222824172,2861204915826,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend [⟨1,753380282873,-3933222824172,3659568944228,[(0, -47380683841)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] [⟨2,2396938312,0,2157602255106,[(0, 703602660720)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩])) (HAppend.hAppend [⟨3,49777622153,0,2252363622788,[(2, -94761367682),(1, 1407205321440)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1360851896877,-3933222824172,6793400480723,[(1, -1214943228008)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,657249236157,0,4682592498563,[(5, 2110807982160),(3, -1822414842012)],[7,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,753037863114,-3933222824172,4362144345671,[(1, 684839518)],[9,11,13,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,49435202394,0,2251336363511,[(9, 2110807982160),(3, 1027259277)],[11,15,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1360509477118,-3933222824172,7495633462407,[(9, -1822414842012),(5, 1027259277)],[13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,656906816398,0,4681222819527,[(13, 2814410642880),(11, -2429886456016),(7, 1369679036)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,656906816398,0,4025685682165,[(7, 1543139615116)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,656564396639,0,4679510720732,[(23, 1712098795),(15, 1712098795)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,656906816398,0,3370148544803,[(7, 7064965523973)],[39,47,55,63,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,656564396639,0,4023973583370,[(39, 1712098795),(15, 7065307943732)],[47,63,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,656564396639,0,4023973583370,[(39, 1543482034875),(23, 1712098795)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,656221976880,0,4677456202178,[(55, 2054518554),(47, 2054518554),(31, 2054518554)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,656564396639,0,4595950776473,[(23, 1712098795)],[87,95,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,656221976880,0,5249433395281,[(87, 2054518554),(31, 2054518554)],[95,127,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,656221976880,0,4593896257919,[(87, 2054518554),(55, 2054518554)],[119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,655879557121,0,5247036456968,[(119, 2396938313),(95, 2396938313),(63, 2396938313)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) (HAppend.hAppend [⟨20,1027259277,0,7190814939,[(39, 3362957729864)],[167,175,183,191,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,684839518,0,5136296385,[(167, 2054518554),(47, 4018837286985)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,684839518,0,5136296385,[(167, 1543824454634),(55, 4018837286985)],[183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,342419759,0,2739358072,[(183, 2396938313),(175, 2396938313),(63, 4674716844106)],[191,255]⟩] (List.replicate 55 (default : Site)))) (HAppend.hAppend [⟨24,342419759,0,2739358072,[(183, 2396938313),(119, 4591156899847)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(247, 2739358072),(191, 2739358072),(127, 5247036456968)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247]⟩
def initial : Sparse.Cells := [(25, 120, 47655013196978),(24, 18, 11570537186382),(23, 51, 49202424478827),(22, 9, 12801886840773),(21, 14, 33001481172727),(20, 3, 5388343819902),(19, 51, -280905823480567),(18, 9, -42573334197831),(17, 14, -110906588385859),(16, 3, -21260870799876),(15, 28, -127548144750840),(14, 6, -21330954064941),(13, 11, -16600236359672),(12, 3, -4700529369690),(11, 11, -89674480845739),(10, 3, -21266007096261),(9, 8, -68427306836223),(8, 2, -27708683826273),(7, 3, -21032913671505),(6, 1, -12335834088006),(5, 3, -25895425941609),(4, 1, -13551462155532),(3, 2, -14743164908385),(2, 1, -7652312758791),(1, 1, -12336518927524),(0, 1, -12289138243683)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,115,[]⟩]
def batchB001 : List Choice := [⟨3,58,[]⟩]
def batchB002 : List Choice := [⟨5,37,[]⟩,⟨7,21,[]⟩]
def batchB004 : List Choice := [⟨9,61,[50,51]⟩,⟨11,14,[]⟩,⟨13,14,[]⟩]
def batchB007 : List Choice := [⟨15,9,[]⟩,⟨23,15,[6]⟩,⟨31,7,[1]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,4,[]⟩,⟨95,2,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB007)))⟩
end NOTTKernel.R06021

namespace NOTTKernel.R06021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06021

namespace NOTTKernel.R06021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06021

namespace NOTTKernel.R06021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06021

namespace NOTTKernel.R06021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 21, 33003986884906595344537330777616517748628397973818151452862747566569195371504963964552460372704466636530331655957059263275592931679282843447053066553932089870734434849808852598191064281948615425499946299971407189817445960595438396576008756569220287411728464425515564377024340353071002021957463923854609120297380677504884861084897897429219033266695471259718769643745846443110248288296816084545559090504105052332403142447885558003920047704916106340887773448922578239442687288556728823022226671469852853706414980096495650199118281118695345068581166593348528260542565528179257663742978550325067462106673845627230674673663839799873298855033232693900038430287760591871510024349865126049809028194477693708144191962619257345935605785)] 9 29414225289541282069859014658)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 9, 644422584127611703847547356808663924244576557350302223246660030059410985519263623489965066984778230560576356477988054718209975215598121740929567480417409246414972030909284366261218572045097987848710991439201052903706798383952681049172418786980680189990129159809359503990612362759258669025098470082589486366745)] 1 95),(Sparse.frame 126 [(4503599627370496, 10, 2014432880850866336412763395038744770967263406304454043540782464511584255620409444670678832132128284808973275357106004058499672099655860671368871622569591432383262614437765017126297554953815437948104408917385007131336454372596388357105055403665132264835667415990881142452687145334933156609322411799731075698793894170214005223371457254657507353)] 2 194591),(Sparse.frame 127 [(4503599627370496, 21, 33003986884906595344537330777616517748628397973818151452862747566569195371504963964552460372704466636530331655957059263275592931679282843447053066553932089870734434849808852598191064281948615425499946299971407189817445960595438396576008756569220287411728464425515564377024340353071002021957463923854609120297380677504884861084897897429219033266695471259718769643745846443110248288296816084545559090504105052332403142447885558003920047704916106340887773448922578239442687288556728823022226671469852853706414980096495650199118281118695345068581166593348528260542565528179257663742978550325067462106673845627230674673663839799873298855033232693900038430287760591871510024349865126049809028194477693708144191962619257345935605785)] 5 1672005128599567)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 115 :=
  Sparse.segment view sB000P00000_1 96 [] [] 19 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06021

namespace NOTTKernel.R06021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06021

namespace NOTTKernel.R06021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06021

namespace NOTTKernel.R06021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06021

namespace NOTTKernel.R06021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06021

namespace NOTTKernel.R06021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06021

namespace NOTTKernel.R06021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB007)))
end NOTTKernel.R06021

namespace NOTTKernel.R06021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,39],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06021
