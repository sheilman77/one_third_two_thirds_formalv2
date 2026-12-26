import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,21,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001914061504,[],[[653192934782600000,0,0,1],[326086956521700000,0,3,4],[10360054347850000000,25,7,20,173],[2392576880000000,1,0],[2392576880000000,1,1],[2392576880000000,1,2],[2392576880000000,1,3],[2392576880000000,1,4],[2392576880000000,1,5],[2392576880000000,1,6],[2392576880000000,1,7]]⟩
def wire : List Int := (([8,1,-5071362809876,19,0,0,0,209115148461,0,0,1,1,1,208875890773,0,1,0,239257688,2,1,1,208875890773,0,1,0,6532168605514,3,2,1,208636633085,0,2,2,478515376,1,478515376,5,2,1,208636633085,0,1,1,478515376,7,3,1,208397375397] ++ [0,2,5,717773064,3,717773064,11,3,1,208397375397,0,1,3,717773064,15,4,1,208158117709,0,2,11,957030752,7,957030752,21,3,1,208397375397,0,1,5,3261587338281,23,4,1,208158117709,0,2,21,957030752,7,3261826595969,31,5,1,207918860021,0,2]) ++ ([23,1196288440,15,1196288440,43,4,1,208158117709,0,1,11,957030752,47,5,1,207918860021,0,2,43,1196288440,15,1196288440,63,6,1,207679602333,0,2,47,1435546128,31,1435546128,85,4,1,208158117709,0,1,21,957030752,87,5,1,207918860021,0,2,85,1196288440] ++ [23,1196288440,95,6,1,207679602333,0,2,87,1435546128,31,1435546128,127,7,1,207440344645,0,2,95,1674803816,63,1674803816,255,8,1,0,0,1,127,1659522757160]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,255],19,255,-5071362809876,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,209115148461,0,1666221972424,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,255]⟩] [⟨1,208875890773,0,1665982714736,[(0, 239257688)],[1,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,255]⟩]) (HAppend.hAppend [⟨2,208875890773,0,1665982714736,[(0, 6532168605514)],[2,3,7,11,15,23,31,43,47,63,87,95,127,255]⟩] [⟨3,208636633085,0,1665504199360,[(2, 478515376),(1, 478515376)],[3,7,11,15,23,31,43,47,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,208636633085,0,1665504199360,[(1, 478515376)],[5,7,15,21,23,31,47,63,85,87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,208397375397,0,1664786426296,[(5, 717773064),(3, 717773064)],[7,15,23,31,47,63,87,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,208397375397,0,1664786426296,[(3, 717773064)],[11,15,31,43,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,208158117709,0,1663829395544,[(11, 957030752),(7, 957030752)],[15,31,47,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,208397375397,0,1664786426296,[(5, 3261587338281)],[21,23,31,63,85,87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,208158117709,0,1663829395544,[(21, 957030752),(7, 3261826595969)],[23,31,63,87,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,207918860021,0,1662633107104,[(23, 1196288440),(15, 1196288440)],[31,63,95,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,208158117709,0,1663829395544,[(11, 957030752)],[43,47,63,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,207918860021,0,1662633107104,[(43, 1196288440),(15, 1196288440)],[47,63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,207679602333,0,1661197560976,[(47, 1435546128),(31, 1435546128)],[63,127,255]⟩] (List.replicate 21 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,208158117709,0,1663829395544,[(21, 957030752)],[85,87,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,207918860021,0,1662633107104,[(85, 1196288440),(23, 1196288440)],[87,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,207679602333,0,1661197560976,[(87, 1435546128),(31, 1435546128)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,207440344645,0,1659522757160,[(95, 1674803816),(63, 1674803816)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(127, 1659522757160)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127]⟩
def initial : Sparse.Cells := [(18, 30, 5556372702521),(17, 30, -44229310012279),(16, 14, -15453194099735),(15, 5, -2502592548869),(14, 1, -1808100667779),(13, 16, -28826360027024),(12, 7, -15878629568414),(11, 2, -3606011118166),(10, 9, -12970699196658),(9, 4, -700473323290),(8, 1, -1809057698531),(7, 5, -12280992469328),(6, 2, -3607925179670),(5, 3, -8677852443418),(4, 1, -5070645036812),(3, 2, -3609360725798),(2, 1, 1460805795638),(1, 1, -5071123552188),(0, 1, -5071362809876)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,164,[]⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,6,[]⟩,⟨5,29,[]⟩,⟨7,8,[]⟩,⟨11,6,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R07029

namespace NOTTKernel.R07029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07029

namespace NOTTKernel.R07029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07029

namespace NOTTKernel.R07029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07029

namespace NOTTKernel.R07029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 17, 95492465514622933107101283205559501010986845007184172324450273477560807453255720190897341108575828661452809923288138485723614991320604549786765989922654769739461235296390869203514081225927632594713556550032332218038872166301648201519501728226904858602489528340648030161773241476634262867108972854663904547594011999081050376848898398206538527879701946584865379804975754623645323189655070269326949414038078426042847706011478345272438280338996347689932171860619974565049483653805439511745409072862590423126150439223181045832178521017243777551406380367346625153694851090)] 12 167543764221072601633707272016739964929)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 17, 35237914892450628979775784007158280356486657185096379172401880713756005037367678414050741500097683523047985728612132349200667452221812756020430371249106923748425766870695079303356312943893701922508078663442200808919476057202917477305600943093548308126365456388211588484539595512058600855116141361362959395805548403918542657886629409629699331819696891242886267126263635170579011296014897632457344170286579693011616114341879274467772569021201483184768001683348431784832039093903961539328301579729322258279945091837715570144249908791001681639648959173155512724157038703168987154)] 6 2270641414436075541),(Sparse.frame 127 [(1125899906842624, 17, 95492465514622933107101283205559501010986845007184172324450273477560807453255720190897341108575828661452809923288138485723614991320604549786765989922654769739461235296390869203514081225927632594713556550032332218038872166301648201519501728226904858602489528340648030161773241476634262867108972854663904547594011999081050376848898398206538527879701946584865379804975754623645323189655070269326949414038078426042847706011478345272438280338996347689932171860619974565049483653805439511745409072862590423126150439223181045832178521017243777551406380367346625153694851090)] 11 81808478623570606266458628914423811)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 164 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 68 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07029

namespace NOTTKernel.R07029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07029

namespace NOTTKernel.R07029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07029

namespace NOTTKernel.R07029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R07029

namespace NOTTKernel.R07029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,21,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07029
