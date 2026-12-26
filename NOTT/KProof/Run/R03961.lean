import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,23,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003271403808,[],[[78252500765900000,0,3,4],[525045626846100000,0,4,5],[375637237670400000,0,5,6],[2110552726520000000,1,7],[4089254760000000,1,0],[4089254760000000,1,1],[4089254760000000,1,2],[4089254760000000,1,3],[4089254760000000,1,4],[4089254760000000,1,5],[4089254760000000,1,6]]⟩
def wire : List Int := (([8,2,-5257527559833,25,0,0,0,213917750984,0,0,1,1,0,213508825508,0,1,0,408925476,2,1,1,213508825508,0,1,0,408925476,3,2,1,213099900032,0,2,2,817850952,1,817850952,5,2,1,213099900032,0,1,1,817850952,7,3,1,212690974556] ++ ([0,2,5,1226776428,3,1226776428,9,2,1,213099900032,0,1,1,817850952,11,3,1,212690974556,0,2,9,1226776428,3,1226776428,13,3,1,212690974556,0,2,9,1226776428,5,1226776428,15,4,1,212282049080,0,3,13,1635701904,11,1635701904,7,1635701904,23,4] ++ [1,212282049080,0,1,7,784160709563,31,5,1,211873123604,0,2,23,2044627380,15,2044627380,34,2,1,213099900032,0,1,2,5251274119413,35,3,1,212690974556,0,2,34,1226776428,3,5251683044889,39,4,1,212282049080,0,2,35,1635701904,7,5252091970365,43,4,1,212282049080])) ++ ([0,2,35,1635701904,11,5252091970365,47,5,1,211873123604,0,3,43,2044627380,39,2044627380,15,5252500895841,55,5,1,211873123604,0,2,39,784569635039,23,2044627380,63,6,1,211464198128,0,3,55,2453552856,47,2453552856,31,2453552856,87,5,1,211873123604,0,1,23,3758417004084] ++ ([95,6,1,211464198128,0,2,87,2453552856,31,3758825929560,119,6,1,211464198128,0,2,87,2453552856,55,2453552856,127,7,1,211055272652,0,3,119,2862478332,95,2862478332,63,2862478332,223,7,1,408925476,0,1,95,1477386908564,255,8,1,0,0,2,223,3271403808] ++ [127,1688442181216])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,223,255],25,255,-5257527559833,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,213917750984,0,1699892094544,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,223,255]⟩] [⟨1,213508825508,0,1699483169068,[(0, 408925476)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,223,255]⟩]) (HAppend.hAppend [⟨2,213508825508,0,1699483169068,[(0, 408925476)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend [⟨3,213099900032,0,1698665318116,[(2, 817850952),(1, 817850952)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,213099900032,0,1698665318116,[(1, 817850952)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,212690974556,0,1697438541688,[(5, 1226776428),(3, 1226776428)],[7,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,213099900032,0,1698665318116,[(1, 817850952)],[9,11,13,15,31,43,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,212690974556,0,1697438541688,[(9, 1226776428),(3, 1226776428)],[11,15,31,43,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,212690974556,0,1697438541688,[(9, 1226776428),(5, 1226776428)],[13,15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,212282049080,0,1695802839784,[(13, 1635701904),(11, 1635701904),(7, 1635701904)],[15,31,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,212282049080,0,1695802839784,[(7, 784160709563)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,211873123604,0,1693758212404,[(23, 2044627380),(15, 2044627380)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,213099900032,0,1698665318116,[(2, 5251274119413)],[34,35,39,43,47,55,63,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,212690974556,0,1697438541688,[(34, 1226776428),(3, 5251683044889)],[35,39,43,47,55,63,119,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,212282049080,0,1695802839784,[(35, 1635701904),(7, 5252091970365)],[39,47,55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,212282049080,0,1695802839784,[(35, 1635701904),(11, 5252091970365)],[43,47,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,211873123604,0,1693758212404,[(43, 2044627380),(39, 2044627380),(15, 5252500895841)],[47,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,211873123604,0,1693758212404,[(39, 784569635039),(23, 2044627380)],[55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,211464198128,0,1691304659548,[(55, 2453552856),(47, 2453552856),(31, 2453552856)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨19,211873123604,0,1483111865228,[(23, 3758417004084)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,211464198128,0,1480658312372,[(87, 2453552856),(31, 3758825929560)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,211464198128,0,1691304659548,[(87, 2453552856),(55, 2453552856)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,211055272652,0,1688442181216,[(119, 2862478332),(95, 2862478332),(63, 2862478332)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨23,408925476,0,3271403808,[(95, 1477386908564)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 3271403808),(127, 1688442181216)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,223]⟩
def initial : Sparse.Cells := [(24, 80, 25073158460716),(23, 14, 4482618291988),(22, 66, -90892443444840),(21, 12, -10825126665258),(20, 14, -16200798427908),(19, 3, -2137488879990),(18, 40, -64055441921586),(17, 9, -8717080419540),(16, 20, -18748184640),(15, 6, -17892219672),(14, 6, -17892219672),(13, 3, -13853215548),(12, 1, -5844514944),(11, 11, -55417755431646),(10, 3, -13412739892242),(9, 8, -42027506440584),(8, 2, -10510148013954),(7, 3, -15765222020931),(6, 1, -5256300783405),(5, 3, -15765222020931),(4, 1, -5256300783405),(3, 2, -10512601566810),(2, 1, -5257118634357),(1, 1, -5257118634357),(0, 1, -5257527559833)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,148,[]⟩]
def batchB001 : List Choice := [⟨3,69,[]⟩]
def batchB002 : List Choice := [⟨5,71,[]⟩]
def batchB003 : List Choice := [⟨7,30,[]⟩,⟨9,57,[53]⟩]
def batchB005 : List Choice := [⟨11,21,[]⟩,⟨13,21,[]⟩,⟨15,10,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB005)))⟩
end NOTTKernel.R03961

namespace NOTTKernel.R03961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03961

namespace NOTTKernel.R03961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03961

namespace NOTTKernel.R03961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03961

namespace NOTTKernel.R03961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 20, 1733253425461616556256351139653722995217987155038691413490637904778214769968453536206166877736279111150736432208715096127255515557999152324784822299969338634117877330346706711209553105985556172631489464805461575388811701464861179480066490488637668424080643826512751716515496154291367613044018020152618321453499985326704793971235053042973770449060542072119671549070898746660881805351195480263006944427466856118836561823610718316612169798353756129513136547970935823849185857728634882737354449755556003921147804296715865944732514144616932391409925583770493367879152228091359198732010230943391237292138160621784020344795672939920717991181137279148673843075815283930333208)] 7 2288225191448729884674)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 10, 2271985044408199957992510091189160484511247202548333461264501862812944977778358164266571731471412153979226985937962297911110603127254255282085019839982001298425184260975293637425217549705482067008070723159831321570998231725798398965574054168644601470573508262801600707837946240525385794773411179232223120511301538735155435602980335828764011132432408)] 1 31),(Sparse.frame 126 [(4503599627370496, 18, 38482718708719570481946109148631967328764269258052678750854329007120165015856366918829390888440230937370205130221300755001793927721640471946502122555904777864546090864680743197592649889509174349603696567108418082067811703711201938564905837520192693433132881497900112914906841658570990971810518104176244885387945003224667521354464795470370431458741730137977992694515635874705433409731646380318262401970859781804645754487151410755389125740680720977716906658362133240799478395401126977805938498965463290265622165018392823433921105508306181326451765748776732851017440394204454291219550313832229637696883715008207331829088280)] 3 130070543),(Sparse.frame 127 [(1125899906842624, 20, 1733253425461616556256351139653722995217987155038691413490637904778214769968453536206166877736279111150736432208715096127255515557999152324784822299969338634117877330346706711209553105985556172631489464805461575388811701464861179480066490488637668424080643826512751716515496154291367613044018020152618321453499985326704793971235053042973770449060542072119671549070898746660881805351195480263006944427466856118836561823610718316612169798353756129513136547970935823849185857728634882737354449755556003921147804296715865944732514144616932391409925583770493367879152228091359198732010230943391237292138160621784020344795672939920717991181137279148673843075815283930333208)] 5 545555398809607)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 148 :=
  Sparse.segment view sB000P00000_1 96 [] [] 52 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03961

namespace NOTTKernel.R03961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03961

namespace NOTTKernel.R03961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03961

namespace NOTTKernel.R03961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03961

namespace NOTTKernel.R03961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03961

namespace NOTTKernel.R03961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03961

namespace NOTTKernel.R03961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB005)))
end NOTTKernel.R03961

namespace NOTTKernel.R03961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,23,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03961
