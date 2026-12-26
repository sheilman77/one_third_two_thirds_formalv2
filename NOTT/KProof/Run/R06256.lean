import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,95,39],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000614000161,[],[[268864760264500000,0,1,2],[390960250020900000,0,4,5],[288792188933200000,0,5,6],[23764110702100000,3,7,8,8],[276186900794000000,27,9418],[682222400000000,1,0],[682222400000000,1,1],[682222400000000,1,2],[682222400000000,1,3],[682222400000000,1,4],[682222400000000,1,5],[682222400000000,1,6],[682222400000000,1,7],[682222400000000,1,8]]⟩
def wire : List Int := (([9,6,-5665626563629,26,0,0,0,276800900953,-1657121404764,0,1,1,0,276732678713,-1657121404764,1,0,68222240,2,1,1,276732678713,0,1,0,68222240,3,2,1,276664456473,0,2,2,136444480,1,136444480,5,2,1,276664456473,-1657121404764,1,1,2688784047125,7,3,1,276596234233] ++ ([0,2,5,204666720,3,204666720,9,2,1,276664456473,-1657121404764,1,1,136444480,11,3,1,276596234233,0,2,9,204666720,3,204666720,13,3,1,276596234233,-1657121404764,2,9,2688852269365,5,204666720,15,4,1,276528011993,0,3,13,272888960,11,272888960,7,272888960,23,4] ++ [1,276528011993,0,1,7,272888960,31,5,1,276459789753,0,2,23,341111200,15,341111200,39,4,1,298628634946,0,1,7,3821472897357,47,5,1,298560412706,0,2,39,341111200,15,3799440496644,55,5,1,298560412706,0,2,39,341111200,23,-110162003565,63,6,1,298492190466])) ++ ([0,3,55,409333440,47,409333440,31,-132194404278,95,6,1,276391567513,0,1,31,2888331222772,127,7,1,298423968226,0,2,95,-154226804991,63,477555680,223,7,1,38682238252,0,1,95,1663965304827,255,8,1,60714638965,0,2,223,-176259205704,127,1901674634088,295,5,1,237913995981] ++ ([0,1,39,303573194825,303,6,1,237845773741,0,2,295,409333440,47,364287833790,311,6,1,237845773741,0,2,295,409333440,55,364287833790,319,7,1,237777551501,0,3,311,477555680,303,477555680,63,425002472755,383,8,1,237709329261,0,2,319,545777920,127,485717111720,511,9] ++ [1,0,0,2,383,2139383963349,255,546431750685])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,295,303,311,319,383,511],26,511,-5665626563629,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,276800900953,-1657121404764,2317412869775,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,295,303,311,319,383,511]⟩] (HAppend.hAppend [⟨1,276732678713,-1657121404764,2317344647535,[(0, 68222240)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,295,303,311,319,383,511]⟩] [⟨2,276732678713,0,2317344647535,[(0, 68222240)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255,295,303,311,319,383,511]⟩])) (HAppend.hAppend [⟨3,276664456473,0,2317208203055,[(2, 136444480),(1, 136444480)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255,295,303,311,319,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,276664456473,-1657121404764,2317208203055,[(1, 2688784047125)],[5,7,13,15,23,31,39,47,55,63,95,127,223,255,295,303,311,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,276596234233,0,2317003536335,[(5, 204666720),(3, 204666720)],[7,15,23,31,39,47,55,63,95,127,223,255,295,303,311,319,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,276664456473,-1657121404764,2317208203055,[(1, 136444480)],[9,11,13,15,31,47,63,95,127,223,255,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,276596234233,0,2317003536335,[(9, 204666720),(3, 204666720)],[11,15,31,47,63,95,127,223,255,303,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,276596234233,-1657121404764,2317003536335,[(9, 2688852269365),(5, 204666720)],[13,15,31,47,63,95,127,223,255,303,319,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,276528011993,0,2316730647375,[(13, 272888960),(11, 272888960),(7, 272888960)],[15,31,47,63,95,127,223,255,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,276528011993,0,2316730647375,[(7, 272888960)],[23,31,55,63,95,127,223,255,311,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,276459789753,0,2316389536175,[(23, 341111200),(15, 341111200)],[31,63,95,127,223,255,319,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,298628634946,0,2444389825214,[(7, 3821472897357)],[39,47,55,63,127,255,295,303,311,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,298560412706,0,2448993273893,[(39, 341111200),(15, 3799440496644)],[47,63,127,255,303,319,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,298560412706,0,2448993273893,[(39, 341111200),(23, -110162003565)],[55,63,127,255,311,319,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,298492190466,0,2448583940453,[(55, 409333440),(47, 409333440),(31, -132194404278)],[63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,276391567513,0,2034137849808,[(31, 2888331222772)],[95,127,223,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,298423968226,0,2448106384773,[(95, -154226804991),(63, 477555680)],[127,255,383,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨18,38682238252,0,370172544981,[(95, 1663965304827)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,60714638965,0,546431750685,[(223, -176259205704),(127, 1901674634088)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) (HAppend.hAppend [⟨20,237913995981,0,2140816630389,[(39, 303573194825)],[295,303,311,319,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,237845773741,0,2140407296949,[(295, 409333440),(47, 364287833790)],[303,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,237845773741,0,2140407296949,[(295, 409333440),(55, 364287833790)],[311,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,237777551501,0,2139929741269,[(311, 477555680),(303, 477555680),(63, 425002472755)],[319,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,237709329261,0,2139383963349,[(319, 545777920),(127, 485717111720)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨25,0,0,0,[(383, 2139383963349),(255, 546431750685)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,295,303,311,319,383]⟩
def initial : Sparse.Cells := [(25, 140, 13169034342193),(24, 90, -175794152675596),(23, 51, -93116321338187),(22, 9, -17223144302304),(21, 14, -7623121650362),(20, 3, -1931865811376),(19, 50, -30902957217871),(18, 11, -1480783316150),(17, 39, -101648633368409),(16, 11, -19784401669247),(15, 28, -80181108403301),(14, 6, -17478233493988),(13, 11, -9699650010996),(12, 3, -2842585395851),(11, 11, -51556045119739),(10, 3, -14306185421042),(9, 8, -37253611921897),(8, 2, -9267382064616),(7, 3, -16995651690567),(6, 1, -7322543301673),(5, 3, -14307004087922),(4, 1, -4633895699028),(3, 2, -11330843793818),(2, 1, -5665558341389),(1, 1, -7322679746153),(0, 1, -7322747968393)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,159,[]⟩]
def batchB001 : List Choice := [⟨3,72,[]⟩]
def batchB002 : List Choice := [⟨5,44,[]⟩,⟨7,20,[]⟩]
def batchB004 : List Choice := [⟨9,44,[]⟩,⟨11,14,[]⟩,⟨13,12,[]⟩,⟨15,8,[]⟩]
def batchB008 : List Choice := [⟨23,19,[]⟩,⟨31,7,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩,⟨255,1,[]⟩,⟨295,0,[]⟩,⟨303,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB008)))⟩
end NOTTKernel.R06256

namespace NOTTKernel.R06256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06256

namespace NOTTKernel.R06256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06256

namespace NOTTKernel.R06256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06256

namespace NOTTKernel.R06256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 21, 10572411565525473729157768016025725099704952734446874893174272818573367427568638371049467788716183739366321022494082188438713350548646133515541290851762160297595548461067322202974793664862971549573238137258603819931931097091440064645414669737068384637116872707031063268787863825735894143251977896187833755226406804558977185634303188942156514362027894137025768342452213509370905150265368618533785074040607366024324768770037111722429512862415901387148524596365400164741620740286561888171291379817125789606591968805183676748883830023612699016235562350900145900325968795636648313186978031654523170049615045820402031105319634840480027930533146594891816913662846797739168842976819016505052235435976240094626933232599065)] 13 691706404716096556894503582570278815799298)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(9007199254740992, 20, 47391963474283327680243739135632412832075988459963145791913707304176551902153653511357532724047207130888452170255841359146802108413004507764998774280213805481319178323213675790203751293740504764749903688924989508851545304466612139788318428570091660938646922711791741663713376277174701922323737496273949685965835008692604925979912232724643301716146633114165454301797650395003991971564167223363540400685064042366415326280019889605732904461268292442006957191829067773431017256493918558496896565527132487906529288834021928316828501659522369212602153062032529730301694214950343417069409919305242040614140498051677700261583132998325634214503771636464464473442415669869236871987638248697140016989225997352985)] 3 264353839),(Sparse.frame 127 [(2251799813685248, 21, 10572411565525473729157768016025725099704952734446874893174272818573367427568638371049467788716183739366321022494082188438713350548646133515541290851762160297595548461067322202974793664862971549573238137258603819931931097091440064645414669737068384637116872707031063268787863825735894143251977896187833755226406804558977185634303188942156514362027894137025768342452213509370905150265368618533785074040607366024324768770037111722429512862415901387148524596365400164741620740286561888171291379817125789606591968805183676748883830023612699016235562350900145900325968795636648313186978031654523170049615045820402031105319634840480027930533146594891816913662846797739168842976819016505052235435976240094626933232599065)] 11 164915658167862071250558753626413063)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 159 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 63 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06256

namespace NOTTKernel.R06256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06256

namespace NOTTKernel.R06256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06256

namespace NOTTKernel.R06256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06256

namespace NOTTKernel.R06256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06256

namespace NOTTKernel.R06256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06256

namespace NOTTKernel.R06256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB008)))
end NOTTKernel.R06256

namespace NOTTKernel.R06256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,95,39],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06256
