import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002669780609,[],[[89189103392400000,0,3,4],[505133504507700000,0,4,5],[385922847546900000,0,5,6],[1978791681070000000,1,7],[3337225760000000,1,0],[3337225760000000,1,1],[3337225760000000,1,2],[3337225760000000,1,3],[3337225760000000,1,4],[3337225760000000,1,5],[3337225760000000,1,6]]⟩
def wire : List Int := (([8,2,-5135749379363,24,0,0,0,200215226139,0,0,1,1,0,199881503563,0,1,0,333722576,2,1,1,199881503563,0,1,0,333722576,3,2,1,199547780987,0,2,2,667445152,1,667445152,5,2,1,199547780987,0,1,1,667445152,7,3,1,199214058411] ++ [0,2,5,1001167728,3,1001167728,9,2,1,199547780987,0,1,1,667445152,11,3,1,199214058411,0,2,9,1001167728,3,1001167728,13,3,1,199214058411,0,2,9,1001167728,5,1001167728,15,4,1,198880335835,0,3,13,1334890304,11,1334890304,7,1334890304,23,4]) ++ ([1,198880335835,0,1,7,893225924228,31,5,1,198546613259,0,2,23,1668612880,15,1668612880,35,3,1,199214058411,0,1,3,5052336212805,39,4,1,198880335835,0,2,35,1334890304,7,5052669935381,43,4,1,198880335835,0,2,35,1334890304,11,5052669935381,47,5,1,198546613259] ++ ([0,3,43,1668612880,39,1668612880,15,5053003657957,55,5,1,198546613259,0,2,39,893559646804,23,1668612880,63,6,1,198212890683,0,3,55,2002335456,47,2002335456,31,2002335456,87,5,1,198546613259,0,1,23,3860897088349,95,6,1,198212890683,0,2,87,2002335456,31,3861230810925] ++ [119,6,1,198212890683,0,2,87,2002335456,55,2002335456,127,7,1,197879168107,0,3,119,2336058032,95,2336058032,63,2336058032,223,7,1,333722576,0,1,95,1385154176749,255,8,1,0,0,2,223,2669780608,127,1583033344856])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,223,255],24,255,-5135749379363,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,200215226139,0,1592377576984,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,223,255]⟩] [⟨1,199881503563,0,1592043854408,[(0, 333722576)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,223,255]⟩]) (HAppend.hAppend [⟨2,199881503563,0,1592043854408,[(0, 333722576)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend [⟨3,199547780987,0,1591376409256,[(2, 667445152),(1, 667445152)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,199547780987,0,1591376409256,[(1, 667445152)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,199214058411,0,1590375241528,[(5, 1001167728),(3, 1001167728)],[7,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,199547780987,0,1591376409256,[(1, 667445152)],[9,11,13,15,31,43,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,199214058411,0,1590375241528,[(9, 1001167728),(3, 1001167728)],[11,15,31,43,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,199214058411,0,1590375241528,[(9, 1001167728),(5, 1001167728)],[13,15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,198880335835,0,1589040351224,[(13, 1334890304),(11, 1334890304),(7, 1334890304)],[15,31,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,198880335835,0,1589040351224,[(7, 893225924228)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,198546613259,0,1587371738344,[(23, 1668612880),(15, 1668612880)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,199214058411,0,1590375241528,[(3, 5052336212805)],[35,39,43,47,55,63,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,198880335835,0,1589040351224,[(35, 1334890304),(7, 5052669935381)],[39,47,55,63,119,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,198880335835,0,1589040351224,[(35, 1334890304),(11, 5052669935381)],[43,47,63,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,198546613259,0,1587371738344,[(43, 1668612880),(39, 1668612880),(15, 5053003657957)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,198546613259,0,1587371738344,[(39, 893559646804),(23, 1668612880)],[55,63,119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,198212890683,0,1585369402888,[(55, 2002335456),(47, 2002335456),(31, 2002335456)],[63,127,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,198546613259,0,1389826292813,[(23, 3860897088349)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,198212890683,0,1387823957357,[(87, 2002335456),(31, 3861230810925)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,198212890683,0,1585369402888,[(87, 2002335456),(55, 2002335456)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,197879168107,0,1583033344856,[(119, 2336058032),(95, 2336058032),(63, 2336058032)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨22,333722576,0,2669780608,[(95, 1385154176749)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 2669780608),(127, 1583033344856)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,223]⟩
def initial : Sparse.Cells := [(23, 76, 19335865936873),(22, 14, 6970326460858),(21, 62, -85819904833569),(20, 11, -9770991232981),(19, 14, -12421832013628),(18, 3, -1138872093990),(17, 37, -63771917184944),(16, 8, -8654144829007),(15, 18, -1429352921628),(14, 5, -405385542630),(13, 5, -405385542630),(12, 2, -164823997660),(11, 11, -53762505846181),(10, 3, -12721563359037),(9, 8, -41059297228824),(8, 2, -10267494087814),(7, 3, -15401241131721),(6, 1, -5134748211635),(5, 3, -15401241131721),(4, 1, -5134748211635),(3, 2, -10269496423270),(2, 1, -5135415656787),(1, 1, -5135415656787),(0, 1, -5135749379363)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,180,[]⟩]
def batchB001 : List Choice := [⟨3,73,[]⟩]
def batchB002 : List Choice := [⟨5,85,[77]⟩]
def batchB003 : List Choice := [⟨7,40,[]⟩]
def batchB004 : List Choice := [⟨9,66,[59]⟩,⟨11,24,[17]⟩]
def batchB006 : List Choice := [⟨13,27,[21]⟩,⟨15,14,[8]⟩,⟨23,14,[]⟩,⟨31,6,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB006)))⟩
end NOTTKernel.R04929

namespace NOTTKernel.R04929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04929

namespace NOTTKernel.R04929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04929

namespace NOTTKernel.R04929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04929

namespace NOTTKernel.R04929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 19, 653318910750255844861741569525929320167506352985409766483231181861546455773968614767363102852566963303701825258747566881762992343056098913998551651686798193223027001535296111734658473879213940392269465946881304807312196779271801769319643256063127300594348559949567268067008425518334063276328825725643719090878221787287608349825591655916587473626335557481540335434417654051652725349010225846165734024504717435028385954200989564786382052989269516238433400194473464928819024802064297004136825658053615365284691021528917060392478156337504144490040014621760291297787382345305793495599695940192398673885442557427501908228862831618045280279)] 7 2288225191448729884674)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(9007199254740992, 18, 168183207315564627573168925953762011065295627517587988428858573414982739557292013783052712539416363096990154473933961592027164711568973469310139147328020733407545366642471066273273128154000683870892938464450862973920856257156513058517021464170660165152953354690007455895254949660070115309151051326942537894440853061465572924170728880934390313594627581017445172642019774171100509481280387981783728134730412032520068812211790096071767569509063032954424301002046473783742823178833991998360273977105760919506910196087061463855999691611381738292155442463699091784079155169739950012190857086946700204720151)] 3 130070543),(Sparse.frame 125 [(9007199254740992, 18, 168198098747009248861423934342617570985325751163476072784226290668182861683689051095896524957622292036994140845868665813475828495335893046730228959085766222473664055402981864651085869278719335298176301314646292151818832768042891891844695281109969750021182337923685309568788462741945184708009245558351543818611291960977007477270784741426445743622642392006609967655044104261497569844308824958637952924641376942674434608566557869252595963517670310693773510681090497260457753093834265271436617096127964071782716202794423426180788706722121286758434177861416927039636832539519141272651773116835608114593815)] 5 545555398809607),(Sparse.frame 126 [(2251799813685248, 18, 1048768306846797078100466692306050819416062507994348105022564330428441604682751337639857220150968846330440923502114204474154323116277185596468458184742419546819679909697858191404863040317710967554781672948808213724296387204759207743326058033105002107586225173243179125628534639809910408856585106352903407939631392107329401987807718625042533615386763430717818434461841215153763176334479615383800499391108440954176988415090294213682534111749911401955463220520932444137511261536720662588567080511993652996455345458245814774766853674867634413535299237951865757108896243298298143077054829957988293795024768539279383)] 5 545555398809607),(Sparse.frame 127 [(1125899906842624, 19, 653318910750255844861741569525929320167506352985409766483231181861546455773968614767363102852566963303701825258747566881762992343056098913998551651686798193223027001535296111734658473879213940392269465946881304807312196779271801769319643256063127300594348559949567268067008425518334063276328825725643719090878221787287608349825591655916587473626335557481540335434417654051652725349010225846165734024504717435028385954200989564786382052989269516238433400194473464928819024802064297004136825658053615365284691021528917060392478156337504144490040014621760291297787382345305793495599695940192398673885442557427501908228862831618045280279)] 5 545555398809607)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 180 :=
  Sparse.segment view sB000P00000_1 96 [] [] 84 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R04929

namespace NOTTKernel.R04929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R04929

namespace NOTTKernel.R04929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04929

namespace NOTTKernel.R04929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04929

namespace NOTTKernel.R04929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04929

namespace NOTTKernel.R04929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04929

namespace NOTTKernel.R04929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04929

namespace NOTTKernel.R04929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB006)))
end NOTTKernel.R04929

namespace NOTTKernel.R04929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04929
