import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,47,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002823007095,[],[[404470100436300000,0,1,2],[207887201459100000,0,4,5],[327673054124500000,0,5,6],[7567899062300000,0,7,8],[13100436229450000,2,1,2],[2620087245890000000,32,8,100,997,9970,3],[3136674550000000,1,0],[3136674550000000,1,1],[3136674550000000,1,2],[3136674550000000,1,3],[3136674550000000,1,4],[3136674550000000,1,5],[3136674550000000,1,6],[3136674550000000,1,7],[3136674550000000,1,8]]⟩
def wire : List Int := (([9,7,-5618172597691,22,0,0,0,264831731684,0,0,1,1,0,264518064229,0,1,0,313667455,2,1,0,2509339640,0,1,0,262322392044,3,2,1,2195672185,0,2,2,627334910,1,524644784088,5,2,1,526213121363,0,1,1,3521310890095,7,3,1,263890729319] ++ [0,2,5,786967176132,3,-785085171402,15,4,1,263577061864,0,1,7,1254669820,21,3,1,525899453908,0,1,5,941002365,23,4,1,263577061864,0,2,21,1049289568176,7,1254669820,31,5,1,263263394409,0,2,23,1568337275,15,1568337275,47,5,1,263263394409,0,1]) ++ ([15,2080440351866,63,6,1,262949726954,0,2,47,1882004730,31,1882004730,79,5,1,263263394409,0,1,15,3278298878520,95,6,1,262949726954,0,2,79,1882004730,31,3278612545975,111,6,1,262949726954,0,2,79,2080754019321,47,1882004730,127,7,1,262636059499,0,3,111,2195672185] ++ ([95,2195672185,63,2195672185,175,6,1,262949726954,0,1,47,1882004730,191,7,1,262636059499,0,2,175,2195672185,63,2195672185,239,7,1,262636059499,0,2,175,2195672185,111,2195672185,255,8,1,262322392044,0,3,239,2509339640,191,2509339640,127,2509339640,383,8,1,313667455] ++ [0,1,127,2174258126975,511,9,1,0,0,2,383,2823007095,255,2360901528396])))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,383,511],22,511,-5618172597691,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,264831731684,0,1661846373632,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩] [⟨1,264518064229,0,1923541430766,[(0, 313667455)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩]) (HAppend.hAppend [⟨2,2509339640,0,1399523981588,[(0, 262322392044)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩] (HAppend.hAppend [⟨3,2195672185,0,1398896646678,[(2, 627334910),(1, 524644784088)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,526213121363,0,2970948994212,[(1, 3521310890095)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,263890729319,0,2183981818080,[(5, 786967176132),(3, -785085171402)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,263577061864,0,2182727148260,[(7, 1254669820)],[15,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,525899453908,0,3232016716436,[(5, 941002365)],[21,23,31,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,263577061864,0,2182727148260,[(21, 1049289568176),(7, 1254669820)],[23,31,63,95,127,191,255,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,263263394409,0,2181158810985,[(23, 1568337275),(15, 1568337275)],[31,63,95,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,263263394409,0,2181158810985,[(15, 2080440351866)],[47,63,111,127,175,191,239,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,262949726954,0,2179276806255,[(47, 1882004730),(31, 1882004730)],[63,127,191,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,263263394409,0,2181158810985,[(15, 3278298878520)],[79,95,111,127,239,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,262949726954,0,2179276806255,[(79, 1882004730),(31, 3278612545975)],[95,127,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,262949726954,0,2179276806255,[(79, 2080754019321),(47, 1882004730)],[111,127,239,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,262636059499,0,2177081134070,[(111, 2195672185),(95, 2195672185),(63, 2195672185)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨16,262949726954,0,2365606540221,[(47, 1882004730)],[175,191,239,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,262636059499,0,2363410868036,[(175, 2195672185),(63, 2195672185)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨18,262636059499,0,2363410868036,[(175, 2195672185),(111, 2195672185)],[239,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,262322392044,0,2360901528396,[(239, 2509339640),(191, 2509339640),(127, 2509339640)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨20,313667455,0,2823007095,[(127, 2174258126975)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 2823007095),(255, 2360901528396)],[511]⟩]))))))).toArray,[3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,383]⟩
def initial : Sparse.Cells := [(21, 74, 22400254103742),(20, 26, 9296824184690),(19, 48, -100293241628426),(18, 9, -11382418759950),(17, 13, -41797384054536),(16, 3, -7077457144450),(15, 26, -47233887116660),(14, 6, -4324722665165),(13, 10, -8217781279814),(12, 3, -3489527578678),(11, 10, -34748470648491),(10, 3, -7083103158640),(9, 7, -27684187537151),(8, 4, -14370741683838),(7, 1, -2095607037776),(6, 3, -13324424214238),(5, 3, -13328188223698),(4, 1, -2096548040141),(3, 2, -10448437016885),(2, 1, -5355850205647),(1, 1, -5617858930236),(0, 1, -5618172597691)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,173,[]⟩]
def batchB001 : List Choice := [⟨5,38,[]⟩,⟨7,36,[]⟩,⟨15,17,[]⟩]
def batchB004 : List Choice := [⟨21,19,[]⟩,⟨23,14,[]⟩,⟨31,9,[]⟩,⟨47,4,[]⟩,⟨63,2,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R10097

namespace NOTTKernel.R10097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10097

namespace NOTTKernel.R10097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10097

namespace NOTTKernel.R10097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10097

namespace NOTTKernel.R10097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 17, 1761938111569291621158423205168002614689411537867576718555306735030189646102218750758051549857751510648766245396216652440657541302732728934102755049423949783563792559812665112893830418201991423318769142769609980823148102656566234735661218517461891361074871295971207010571815970943785614113787968175745730638003786543662748895123262904650321756580186823639746691525349998729472482227310396093345778241232704068026835748668729523664243059792366146792947292804986869149888005685519800534562246692035748346262221259258765929684714842188966275513918683884511648055378383188267298837)] 9 59138086778454383729726994435)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 10, 26819271103371975800814509753632070271548054782311909060929330032209918782356749555942671272353580994320408567314602905080339088011754179747212588090045984161029490735019238902795362742947358207643157926265742376108464995121296329366730007799248980534718069271241583927855113390471640314632756652329014926334243322155978304078636771810909364245)] 1 191),(Sparse.frame 126 [(4503599627370496, 17, 6363693293794418766297057695939048543165361188234518982494407975729624642355413686750376606786403400699517948570007571509441729790961757207146501236448124281145633018605392856063455233343764299389963610918267375498140672486187406122137113422290803180185402538678669771632748632021287010732559241398425437907803278271863105877627574005652006375293271702998604916235423555525507360839198333478574266170222315010827763218879747965685409281417996943642464429197088330467371442141104659437674693539413952139464561539768489858317200729373528257046280174274057171315964013931629352781570069)] 3 801470527),(Sparse.frame 127 [(2251799813685248, 17, 1761938111569291621158423205168002614689411537867576718555306735030189646102218750758051549857751510648766245396216652440657541302732728934102755049423949783563792559812665112893830418201991423318769142769609980823148102656566234735661218517461891361074871295971207010571815970943785614113787968175745730638003786543662748895123262904650321756580186823639746691525349998729472482227310396093345778241232704068026835748668729523664243059792366146792947292804986869149888005685519800534562246692035748346262221259258765929684714842188966275513918683884511648055378383188267298837)] 8 28876018934792179555530759)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 173 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 77 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10097

namespace NOTTKernel.R10097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10097

namespace NOTTKernel.R10097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10097

namespace NOTTKernel.R10097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10097

namespace NOTTKernel.R10097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R10097

namespace NOTTKernel.R10097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,47,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10097
