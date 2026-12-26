import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,31,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004383581487,[],[[287535145755600000,0,1,2],[543913554206300000,0,4,5],[45545495973200000,0,6,7],[61502902032400000,4,1,2],[615029020324000000,27,8688],[5479476860000000,1,0],[5479476860000000,1,1],[5479476860000000,1,2],[5479476860000000,1,3],[5479476860000000,1,4],[5479476860000000,1,5],[5479476860000000,1,6],[5479476860000000,1,7]]⟩
def wire : List Int := (([8,6,-8056404771931,23,0,0,0,664186714490,-3690174121944,0,1,1,0,708412879484,-3690174121944,1,0,-44226164994,2,1,1,3835633801,0,1,0,660351080689,3,2,1,48061798795,0,2,2,-88452329988,1,1320702161378,5,2,1,1278119839443,-3690174121944,1,1,1735937537638,7,3,1,617768758754] ++ [0,2,5,1981053242067,3,-1709120879877,9,2,1,707864931798,-3690174121944,1,1,1095895372,11,3,1,47513851109,0,2,9,1981053242067,3,1643843058,13,3,1,1277571891757,-3690174121944,2,9,1166230577679,5,1643843058,15,4,1,617220811068,0,3,13,2641404322756,11,-2278827839836,7,2191790744,21,3]) ++ ([1,1277571891757,-3690174121944,1,5,1643843058,23,4,1,617220811068,0,2,21,2641404322756,7,2191790744,29,4,1,1277023944071,-3690174121944,2,21,2191790744,13,2191790744,31,5,1,616672863382,0,3,29,3301755403445,23,2739738430,15,2739738430,39,4,1,617220811068,0,1,7,5441327332807,47,5] ++ ([1,616672863382,0,2,39,2739738430,15,5441875280493,55,5,1,616672863382,0,2,39,2739738430,23,2739738430,63,6,1,616124915696,0,3,55,3287686116,47,3287686116,31,3287686116,95,6,1,616124915696,0,1,31,3287686116,127,7,1,615576968010,0,2,95,3835633802,63,3835633802] ++ [175,6,1,1095895372,0,1,47,4148916767792,191,7,1,547947686,0,2,175,3835633802,63,4764493735802,255,8,1,0,0,2,191,4383581488,127,4924615744080])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,175,191,255],23,255,-8056404771931,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,664186714490,-3690174121944,3069619495759,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,175,191,255]⟩] [⟨1,708412879484,-3690174121944,3818422906436,[(0, -44226164994)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,3835633801,0,2409268415070,[(0, 660351080689)],[2,3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend [⟨3,48061798795,0,2497720745058,[(2, -88452329988),(1, 1320702161378)],[3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1278119839443,-3690174121944,6758149774647,[(1, 1735937537638)],[5,7,13,15,21,23,29,31,39,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,617768758754,0,4777096532580,[(5, 1981053242067),(3, -1709120879877)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,707864931798,-3690174121944,4477130144067,[(1, 1095895372)],[9,11,13,15,29,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,47513851109,0,2496076902000,[(9, 1981053242067),(3, 1643843058)],[11,15,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1277571891757,-3690174121944,7416309064592,[(9, 1166230577679),(5, 1643843058)],[13,15,29,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,617220811068,0,4774904741836,[(13, 2641404322756),(11, -2278827839836),(7, 2191790744)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,1277571891757,-3690174121944,7416309064592,[(5, 1643843058)],[21,23,29,31,55,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,617220811068,0,4774904741836,[(21, 2641404322756),(7, 2191790744)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,1277023944071,-3690174121944,8073920406851,[(21, 2191790744),(13, 2191790744)],[29,31,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,616672863382,0,4772165003406,[(29, 3301755403445),(23, 2739738430),(15, 2739738430)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,617220811068,0,4159875721512,[(7, 5441327332807)],[39,47,55,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,616672863382,0,4157135983082,[(39, 2739738430),(15, 5441875280493)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,616672863382,0,4772165003406,[(39, 2739738430),(23, 2739738430)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,616124915696,0,4768877317290,[(55, 3287686116),(47, 3287686116),(31, 3287686116)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,616124915696,0,4928451377882,[(31, 3287686116)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,615576968010,0,4924615744080,[(95, 3835633802),(63, 3835633802)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨20,1095895372,0,8219215290,[(47, 4148916767792)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,547947686,0,4383581488,[(175, 3835633802),(63, 4764493735802)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 4383581488),(127, 4924615744080)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,175,191]⟩
def initial : Sparse.Cells := [(22, 92, 40102379989911),(21, 44, 39750024562432),(20, 11, 26149572043851),(19, 48, -236222077873833),(18, 15, -92736155561622),(17, 33, -143670032734707),(16, 7, -31504543121312),(15, 11, -19488512401861),(14, 3, -5742334715330),(13, 15, -92785470853362),(12, 3, -30723350569932),(11, 4, -25781386574992),(10, 1, -10053223678173),(9, 8, -57289399145765),(8, 2, -20676702263991),(7, 3, -20379628910147),(6, 1, -11789709163497),(5, 3, -22066316713751),(4, 1, -10054867521231),(3, 2, -14264434796777),(2, 1, -7396053691242),(1, 1, -11790805058869),(0, 1, -11746578893875)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,143,[]⟩]
def batchB001 : List Choice := [⟨3,55,[]⟩,⟨5,23,[]⟩,⟨7,10,[]⟩]
def batchB004 : List Choice := [⟨9,28,[]⟩,⟨11,11,[]⟩,⟨13,5,[]⟩,⟨15,3,[]⟩,⟨21,5,[]⟩,⟨23,3,[]⟩,⟨29,3,[]⟩,⟨31,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R03548

namespace NOTTKernel.R03548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03548

namespace NOTTKernel.R03548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03548

namespace NOTTKernel.R03548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03548

namespace NOTTKernel.R03548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 16, 257891490489847799710542067257598928388281288256135396168755799552142664871061341002682167853789293764343437832403951384271932702136424746892094535956232084927542292855190738913345435067591948003222985092986229604013804311152405243994761663055767913589050622110966832948303847883021520122768768753225851626335814345232236575868031887042987870567562205601190360187271501654253394876215054456161394934716930048919892764770001537639414937909729784931080446763710758076157072061856535601844072057673890085049104356918695308496035832366805757992576118714390)] 8 14358282333115170179520514)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(9007199254740992, 15, 65013551581072861457773160995384558916360470891369947768390784820637370215968143286548194924099337638417859754605781556267865598920353125204333725516391541574824497106550406443667576702127475584017369594867269833154186064820935427546658065246506612910368791390606909857374419649426579321774679883879266467971118858646754526567720902517908372307290949458780251450732077544702592736335368464645879141367291600949700121122096979236253104992444961188685092442951638855446419287244779521084936851573563661711704690398556103942166)] 6 3423281272200386567),(Sparse.frame 127 [(4503599627370496, 16, 257891490489847799710542067257598928388281288256135396168755799552142664871061341002682167853789293764343437832403951384271932702136424746892094535956232084927542292855190738913345435067591948003222985092986229604013804311152405243994761663055767913589050622110966832948303847883021520122768768753225851626335814345232236575868031887042987870567562205601190360187271501654253394876215054456161394934716930048919892764770001537639414937909729784931080446763710758076157072061856535601844072057673890085049104356918695308496035832366805757992576118714390)] 6 3423281272200386567)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 143 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 47 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03548

namespace NOTTKernel.R03548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03548

namespace NOTTKernel.R03548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03548

namespace NOTTKernel.R03548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03548

namespace NOTTKernel.R03548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R03548

namespace NOTTKernel.R03548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,31,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03548
