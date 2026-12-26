import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08835
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,21,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨15120000000000,151227803036766960,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,1,5,14,30,30],[[6185871165968424000000,0,3,4],[337736423908296000000,0,5,6],[2785905785673864000000,15],[23902259105995200000000,1,7],[34753795977600000000,1,0],[34753795977600000000,1,1],[34753795977600000000,1,2],[34753795977600000000,1,3],[34753795977600000000,1,4],[34753795977600000000,1,5],[34753795977600000000,1,6],[1,33,5,0,83577173570215920000000000],[1,34,5,1,83577173570215920000000000],[1,33,7,0,83577173570215920000000000],[1,34,7,1,27859057856738640000000000],[1,33,15,0,83577173570215920000000000],[1,34,15,1,16715434714043184000000000],[1,33,21,0,83577173570215920000000000],[1,34,21,1,83577173570215920000000000],[1,33,23,0,167154347140431840000000000],[1,34,23,1,41788586785107960000000000],[1,33,31,0,250731520710647760000000000],[1,34,31,1,27859057856738640000000000],[1,33,47,0,83577173570215920000000000],[1,34,47,1,11939596224316560000000000],[1,33,63,0,334308694280863680000000000],[1,34,63,1,20894293392553980000000000],[1,33,85,0,83577173570215920000000000],[1,34,85,1,83577173570215920000000000],[1,33,87,0,250731520710647760000000000],[1,34,87,1,50146304142129552000000000],[1,33,95,0,501463041421295520000000000],[1,34,95,1,35818788672949680000000000],[1,33,127,0,835771735702159200000000000],[1,34,127,1,27859057856738640000000000],[1,33,255,0,835771735702159200000000000],[1,34,255,1,27859057856738640000000000]]⟩
def wire : List Int := (([8,7,-1089578142521,19,0,0,0,159692696282,0,0,1,1,0,159462843134,0,1,0,229853148,2,1,0,159462843134,0,1,0,229853148,3,2,1,159232989986,0,2,2,459706296,1,459706296,5,2,1,159232989986,-5527590844591,1,1,459706296,7,3,1,159003136838] ++ [-1842530281531,2,5,689559444,3,689559444,11,3,1,159003136838,0,1,3,689559444,15,4,1,158773283690,-1105518168919,2,11,919412592,7,919412592,21,3,1,159003136838,-5527590844591,1,5,4091874193021,23,4,1,158773283690,-2763795422296,2,21,919412592,7,4092104046169,31,5,1,158543430542,-1842530281531,2]) ++ ([23,1149265740,15,1149265740,43,4,1,158773283690,0,1,11,919412592,47,5,1,158543430542,-789655834942,2,43,1149265740,15,1149265740,63,6,1,158313577394,-1381897711148,2,47,1379118888,31,1379118888,85,4,1,158773283690,-5527590844591,1,21,224290063325,87,5,1,158543430542,-3316554506755,2,85,1149265740] ++ [23,224519916473,95,6,1,158313577394,-2368967504825,2,87,1379118888,31,224749769621,127,7,1,158083724246,-1842530281531,2,95,1608972036,63,1608972036,255,8,1,0,-1842530281531,1,127,1264669793968]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,255],19,255,-1089578142521,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,159692696282,0,1271105682112,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,255]⟩] [⟨1,159462843134,0,1270875828964,[(0, 229853148)],[1,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,255]⟩]) (HAppend.hAppend [⟨2,159462843134,0,1270875828964,[(0, 229853148)],[2,3,7,11,15,23,31,43,47,63,87,95,127,255]⟩] [⟨3,159232989986,0,1270416122668,[(2, 459706296),(1, 459706296)],[3,7,11,15,23,31,43,47,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,159232989986,-5527590844591,1270416122668,[(1, 459706296)],[5,7,15,21,23,31,47,63,85,87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,159003136838,-1842530281531,1269726563224,[(5, 689559444),(3, 689559444)],[7,15,23,31,47,63,87,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,159003136838,0,1269726563224,[(3, 689559444)],[11,15,31,43,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,158773283690,-1105518168919,1268807150632,[(11, 919412592),(7, 919412592)],[15,31,47,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,159003136838,-5527590844591,1269726563224,[(5, 4091874193021)],[21,23,31,63,85,87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,158773283690,-2763795422296,1268807150632,[(21, 919412592),(7, 4092104046169)],[23,31,63,87,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,158543430542,-1842530281531,1267657884892,[(23, 1149265740),(15, 1149265740)],[31,63,95,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,158773283690,0,1268807150632,[(11, 919412592)],[43,47,63,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,158543430542,-789655834942,1267657884892,[(43, 1149265740),(15, 1149265740)],[47,63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,158313577394,-1381897711148,1266278766004,[(47, 1379118888),(31, 1379118888)],[63,127,255]⟩] (List.replicate 21 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,158773283690,-5527590844591,1268807150632,[(21, 224290063325)],[85,87,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,158543430542,-3316554506755,1267657884892,[(85, 1149265740),(23, 224519916473)],[87,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,158313577394,-2368967504825,1266278766004,[(87, 1379118888),(31, 224749769621)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,158083724246,-1842530281531,1264669793968,[(95, 1608972036),(63, 1608972036)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,-1842530281531,0,[(127, 1264669793968)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,85,87,95,127]⟩
def initial : Sparse.Cells := [(18, 30, 6482507088563),(17, 30, -31457586730477),(16, 14, -8404211424877),(15, 5, -440647838730),(14, 1, -2300315171322),(13, 16, -23101644466668),(12, 7, -13130503261701),(11, 2, -2174559222082),(10, 9, -9993207107180),(9, 4, 960438400960),(8, 1, -2524605234647),(7, 5, -10963988899800),(6, 2, -2176398047266),(5, 3, -8792187915492),(4, 1, -6616479427668),(3, 2, -2177777166154),(2, 1, -1089348289373),(1, 1, -1089348289373),(0, 1, -1089578142521)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,9,[]⟩]
def batchB001 : List Choice := [⟨5,102,[]⟩]
def batchB002 : List Choice := [⟨7,20,[]⟩,⟨11,6,[]⟩,⟨15,8,[]⟩,⟨21,5,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨85,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R08835

namespace NOTTKernel.R08835
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08835

namespace NOTTKernel.R08835
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08835

namespace NOTTKernel.R08835
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08835

namespace NOTTKernel.R08835
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08835

namespace NOTTKernel.R08835
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 13, 83197720107733497457198179636355857510202645135138794676203611431084384964385985892281320136725859851591928133017086663199538657934408773468131961650409181405523587851251294248945985646127846240714538379298687948680800521910138809016849829512971194905635674321588305481839941395645535056167859056061806648872031024751869233552638435542125289019324988653305855156659663032241580471806362524857339333459327137470086738302681106)] 9 26315749594748979412071364613)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 13, 83197720107733497457198179636355857510202645135138794676203611431084384964385985892281320136725859851591928133017086663199538657934408773468131961650409181405523587851251294248945985646127846240714538379298687948680800521910138809016849829512971194905635674321588305481839941395645535056167859056061806648872031024751869233552638435542125289019324988653305855156659663032241580471806362524857339333459327137470086738302681106)] 4 730408777759)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 102 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 6 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08835

namespace NOTTKernel.R08835
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R08835

namespace NOTTKernel.R08835
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08835

namespace NOTTKernel.R08835
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R08835

namespace NOTTKernel.R08835
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,21,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08835
