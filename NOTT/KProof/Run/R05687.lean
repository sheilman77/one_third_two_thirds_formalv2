import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,9,111],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058012937248,[],[[6260905484200000000,1,7],[5000000000000000,12,4,6],[4381161068736000000,27,8688],[72516171560000000,1,0],[72516171560000000,1,1],[72516171560000000,1,2],[72516171560000000,1,3],[72516171560000000,1,4],[72516171560000000,1,5],[72516171560000000,1,6]]⟩
def wire : List Int := (([8,6,-37372815584141,25,0,0,0,5058012937248,-26286966412416,0,1,1,0,5050761320092,-26286966412416,1,0,7251617156,2,1,1,5050761320092,0,1,0,7251617156,3,2,1,5043509702936,0,2,2,14503234312,1,14503234312,5,2,1,5043509702936,-26286966412416,1,1,14503234312,7,3,1,5036258085780] ++ ([0,2,5,21754851468,3,21754851468,9,2,1,5043509702936,-26286966412416,1,1,14503234312,11,3,1,5036258085780,0,2,9,21754851468,3,21754851468,13,3,1,5036258085780,-26286966412416,2,9,21754851468,5,21754851468,15,4,1,5029006468624,0,3,13,29006468624,11,29006468624,7,29006468624,23,4] ++ [1,29006468624,0,1,7,20029006468624,31,5,1,21754851468,0,2,23,36258085780,15,25036258085780,39,4,1,5029006468624,0,1,7,29006468624,47,5,1,5021754851468,0,2,39,36258085780,15,36258085780,55,5,1,21754851468,0,2,39,25036258085780,23,36258085780,63,6,1,14503234312])) ++ ([0,3,55,43509702936,47,30043509702936,31,43509702936,73,3,1,10036258085780,-26286966412416,1,9,-14978245148532,75,4,1,10029006468624,0,2,73,29006468624,11,-19970993531376,77,4,1,10029006468624,-26286966412416,2,73,29006468624,13,-19970993531376,79,5,1,10021754851468,0,3,77,36258085780,75,36258085780,15,-24963741914220] ++ ([95,6,1,5014503234312,0,2,79,30043509702936,31,-29956490297064,111,6,1,10014503234312,0,2,79,43509702936,47,-29956490297064,127,7,1,5007251617156,0,3,111,35050761320092,95,50761320092,63,-34949238679908,239,7,1,5007251617156,0,1,111,35050761320092,255,8,1,0,0,2,239,40058012937248] ++ [127,40058012937248])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,239,255],25,255,-37372815584141,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5058012937248,-26286966412416,25261058217616,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,239,255]⟩] [⟨1,5050761320092,-26286966412416,25253806600460,[(0, 7251617156)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,5050761320092,0,25253806600460,[(0, 7251617156)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,5043509702936,0,25239303366148,[(2, 14503234312),(1, 14503234312)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5043509702936,-26286966412416,25239303366148,[(1, 14503234312)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5036258085780,0,25217548514680,[(5, 21754851468),(3, 21754851468)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,5043509702936,-26286966412416,30239303366148,[(1, 14503234312)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5036258085780,0,30217548514680,[(9, 21754851468),(3, 21754851468)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5036258085780,-26286966412416,30217548514680,[(9, 21754851468),(5, 21754851468)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5029006468624,0,30188542046056,[(13, 29006468624),(11, 29006468624),(7, 29006468624)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,29006468624,0,5188542046056,[(7, 20029006468624)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,21754851468,0,5152283960276,[(23, 36258085780),(15, 25036258085780)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,5029006468624,0,30188542046056,[(7, 29006468624)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,5021754851468,0,35152283960276,[(39, 36258085780),(15, 36258085780)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,21754851468,0,5152283960276,[(39, 25036258085780),(23, 36258085780)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,14503234312,0,5108774257340,[(55, 43509702936),(47, 30043509702936),(31, 43509702936)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨16,10036258085780,-26286966412416,70217548514680,[(9, -14978245148532)],[73,75,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,10029006468624,0,70188542046056,[(73, 29006468624),(11, -19970993531376)],[75,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,10029006468624,-26286966412416,70188542046056,[(73, 29006468624),(13, -19970993531376)],[77,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,10021754851468,0,70152283960276,[(77, 36258085780),(75, 36258085780),(15, -24963741914220)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,5014503234312,0,40108774257340,[(79, 30043509702936),(31, -29956490297064)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,10014503234312,0,75108774257340,[(79, 43509702936),(47, -29956490297064)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,5007251617156,0,40058012937248,[(111, 35050761320092),(95, 50761320092),(63, -34949238679908)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨23,5007251617156,0,40058012937248,[(111, 35050761320092)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 40058012937248),(127, 40058012937248)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(24, 106, 601153719148350),(23, 26, -716414027898098),(22, 80, -2928581624301840),(21, 26, -1627733822220490),(20, 26, -917733822220490),(19, 15, -888960619902015),(18, 3, -245761797474991),(17, 4, -224201197650324),(16, 1, -78616272293621),(15, 28, -317174885468220),(14, 6, -88584247960806),(13, 11, -409904454594811),(12, 3, -111900898237743),(11, 11, -149904454594811),(10, 3, -51900898237743),(9, 8, -298402395300648),(8, 2, -127232544587242),(7, 3, -111987917643615),(6, 1, -63638027145089),(5, 3, -111987917643615),(4, 1, -63638027145089),(3, 2, -74702121465346),(2, 1, -37365563966985),(1, 1, -63652530379401),(0, 1, -63659781996557)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,88,[]⟩]
def batchB001 : List Choice := [⟨3,67,[]⟩]
def batchB002 : List Choice := [⟨5,151,[]⟩]
def batchB003 : List Choice := [⟨7,46,[]⟩]
def batchB004 : List Choice := [⟨9,59,[]⟩,⟨11,7,[]⟩,⟨13,21,[]⟩]
def batchB007 : List Choice := [⟨15,6,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,2,[]⟩,⟨75,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB007)))⟩
end NOTTKernel.R05687

namespace NOTTKernel.R05687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05687

namespace NOTTKernel.R05687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05687

namespace NOTTKernel.R05687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05687

namespace NOTTKernel.R05687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05687

namespace NOTTKernel.R05687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05687

namespace NOTTKernel.R05687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 17, 53819331240094386899789984392367829786171996702336344813897298170128415416473224775770216591984128939801595059894880005700859921913599706138866748050833511709215735232157030915703480684681828203840847643715375935927910803437087695178181211301253232202573232566689028689090938011727104446201700263351249651713645178047333437618708871098649579937504095102145062765634028525004650166123240227745040400404482266832105600138292244157685427374836471386533011072932983737872872663318806034982354941142023463239749641831929244466951446362262153991873396152108496520632297678209763453955508540418176159334486294093508024610840)] 11 99991662549483479248946882213328901)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(18014398509481984, 4, 1884969292669478753664239927348398769103173883145153399464884387073867570450506590595522507644059353869285555230658256285953208226940698648)] 1 63),(Sparse.frame 125 [(36028797018963968, 7, 6044235982240895217587172419944980409018396410525088801094720430035273697868613533927614549643260069909738503606399880715610749625427375385172050670598230052112943303207134207085623030337456363572935979538589619688966962161544307178939399675543027736)] 1 63),(Sparse.frame 126 [(72057594037927936, 14, 132181519751943706737580352034567169728376741083142741271795940256159135364157399657836528118746954883003968091015116471846513276752743373929670844461850424519327137093104421250818492274733695775810845103128398724345999743317473058846964980202920062897346398934130650411345681180083401997035035731529430342758395694535871853913784404114261515248452578598914389089665026397870763845425529028473546301435016365177118611886914284276234534055648811980507306769923447078071782185847978726329118757204470908795516295389208)] 5 1108780364412959),(Sparse.frame 127 [(36028797018963968, 17, 53819331240094386899789984392367829786171996702336344813897298170128415416473224775770216591984128939801595059894880005700859921913599706138866748050833511709215735232157030915703480684681828203840847643715375935927910803437087695178181211301253232202573232566689028689090938011727104446201700263351249651713645178047333437618708871098649579937504095102145062765634028525004650166123240227745040400404482266832105600138292244157685427374836471386533011072932983737872872663318806034982354941142023463239749641831929244466951446362262153991873396152108496520632297678209763453955508540418176159334486294093508024610840)] 9 23839870107050771534191818765)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 151 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 55 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05687

namespace NOTTKernel.R05687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R05687

namespace NOTTKernel.R05687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05687

namespace NOTTKernel.R05687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05687

namespace NOTTKernel.R05687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05687

namespace NOTTKernel.R05687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB007)))
end NOTTKernel.R05687

namespace NOTTKernel.R05687
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,9,111],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05687
