import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09897
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,15,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000362356280,[],[[320365215495800000,0,1,2],[350359139270200000,0,3,4],[265640682011400000,0,4,5],[28928194437000000,0,5,6],[20557483492200000,0,6,7],[1415381474690000000,1,7],[452945350000000,1,0],[452945350000000,1,1],[452945350000000,1,2],[452945350000000,1,3],[452945350000000,1,4],[452945350000000,1,5],[452945350000000,1,6]]⟩
def wire : List Int := (([8,7,-4616280356240,21,0,0,0,141855209214,0,0,1,1,0,141809914679,0,1,0,45294535,2,1,0,141809914679,0,1,0,45294535,3,2,1,141764620144,0,2,2,90589070,1,90589070,5,2,1,141764620144,0,1,1,3203742744028,7,3,1,141719325609] ++ [0,2,5,135883605,3,135883605,13,3,1,141719325609,0,1,5,135883605,15,4,1,141674031074,0,2,13,181178140,7,181178140,19,3,1,141719325609,0,1,3,3503727276307,23,4,1,141674031074,0,2,19,181178140,7,3503772570842,31,5,1,141628736539,0,2]) ++ ([23,226472675,15,226472675,47,5,1,141628736539,0,1,15,2656633292789,63,6,1,141583442004,0,2,47,271767210,31,271767210,79,5,1,141628736539,0,1,15,289508417045,95,6,1,141583442004,0,2,79,271767210,31,289553711580,111,6,1,141583442004,0,2,79,2656678587324] ++ ([47,271767210,127,7,1,141538147469,0,3,111,317061745,95,317061745,63,317061745,175,6,1,90589070,0,1,47,1054803719736,191,7,1,45294535,0,2,175,317061745,63,1196341867205,239,7,1,45294535,0,2,175,317061745,111,990767032283,255,8,1,0,0,3] ++ [239,362356280,191,362356280,127,1132305179752])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,175,191,239,255],21,255,-4616280356240,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,141855209214,0,1133573426732,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,175,191,239,255]⟩] [⟨1,141809914679,0,1133528132197,[(0, 45294535)],[1,3,5,7,13,15,19,23,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,141809914679,0,1133528132197,[(0, 45294535)],[2,3,7,15,19,23,31,47,63,79,95,111,127,175,191,239,255]⟩] [⟨3,141764620144,0,1133437543127,[(2, 90589070),(1, 90589070)],[3,7,15,19,23,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,141764620144,0,1133437543127,[(1, 3203742744028)],[5,7,13,15,23,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,141719325609,0,1133301659522,[(5, 135883605),(3, 135883605)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,141719325609,0,1133301659522,[(5, 135883605)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,141674031074,0,1133120481382,[(13, 181178140),(7, 181178140)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,141719325609,0,1133301659522,[(3, 3503727276307)],[19,23,31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,141674031074,0,1133120481382,[(19, 181178140),(7, 3503772570842)],[23,31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,141628736539,0,1132894008707,[(23, 226472675),(15, 226472675)],[31,63,95,127,191,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,141628736539,0,991401155773,[(15, 2656633292789)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,141583442004,0,1132622241497,[(47, 271767210),(31, 271767210)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,141628736539,0,1132894008707,[(15, 289508417045)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,141583442004,0,1132622241497,[(79, 271767210),(31, 289553711580)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,141583442004,0,991129388563,[(79, 2656678587324),(47, 271767210)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,141538147469,0,1132305179752,[(111, 317061745),(95, 317061745),(63, 317061745)],[127,255]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,90589070,0,679418025,[(47, 1054803719736)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,45294535,0,362356280,[(175, 317061745),(63, 1196341867205)],[191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨19,45294535,0,362356280,[(175, 317061745),(111, 990767032283)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(239, 362356280),(191, 362356280),(127, 1132305179752)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,47,63,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(20, 63, 9803717565614),(19, 12, 9017504811884),(18, 17, 2506021032792),(17, 4, 2789742716456),(16, 34, -40228692722750),(15, 8, -1699642409816),(14, 13, -22702396207955),(13, 4, -10897971665464),(12, 13, -15837434204309),(11, 4, -1429472162488),(10, 9, -14411495015551),(9, 5, -2357527935982),(8, 2, -2224834392656),(7, 4, -12056005333644),(6, 1, -1412356434072),(5, 3, -10644373612132),(4, 1, -1412492317677),(3, 2, -9232288945270),(2, 1, -4616235061705),(1, 1, -4616235061705),(0, 1, -4616280356240)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [90]
def hB000P00000_2 : List Nat := [102,103,116,123,133]
def batchB000 : List Choice := [⟨3,137,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,39,[]⟩,⟨7,35,[17]⟩,⟨13,19,[12]⟩]
def batchB004 : List Choice := [⟨15,26,[10,11]⟩,⟨19,4,[]⟩,⟨23,3,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,6,[]⟩,⟨95,4,[1]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R09897

namespace NOTTKernel.R09897
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09897

namespace NOTTKernel.R09897
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09897

namespace NOTTKernel.R09897
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09897

namespace NOTTKernel.R09897
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 16, 31523577090948892022332308947658741320257578319033048385041041702774277439668958784338016671882645565867057283738447714250310172617260442805088174377688082569602172268431734384196237372170804138648496199414759055149540853300774283567988718891880768931618428620582535887807498484034813095974450494887354755391899236824175566970766742162051517863278409591733346371287888676360502062666774832010228802332603524842730947407100605743197774020912548319543544587401026656079049931338152542588985302473204955196386765163827377545236)] 12 337768057405055323560976194660288444419)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 12, 1781177078729398440007475168550336566575251463357187634512909258338572531984576706350013375017478608272285003323001850853709894298305320727791377116235496532327001666772999516119857067061045038120650179743105763367524946692294929893500071911280088389882987550849424562649837115190877928972274397463228424153328829636872874459571389482448511621310228352449701148505312013534245838131340527425054198671777812)] 5 1671936543389727),(Sparse.frame 126 [(2251799813685248, 12, 41043228043897932858797468082543063123638570213700685685438168972923329278177933791259023864603480372846329735320383470823457799173653939068724181697661553537677332915830520458689765764086884663792714137787726033152958864788562760809598856268587103628745192193741902866580998953218719719900742162057104310710637747530050337723986758187882176339673515192092467678323921469663513058388195303790713303815397396)] 7 9374946857850100611103),(Sparse.frame 127 [(562949953421312, 16, 31523577090948892022332308947658741320257578319033048385041041702774277439668958784338016671882645565867057283738447714250310172617260442805088174377688082569602172268431734384196237372170804138648496199414759055149540853300774283567988718891880768931618428620582535887807498484034813095974450494887354755391899236824175566970766742162051517863278409591733346371287888676360502062666774832010228802332603524842730947407100605743197774020912548319543544587401026656079049931338152542588985302473204955196386765163827377545236)] 9 39321377105668108393551804435)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 137 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 41 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09897

namespace NOTTKernel.R09897
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09897

namespace NOTTKernel.R09897
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09897

namespace NOTTKernel.R09897
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09897

namespace NOTTKernel.R09897
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R09897

namespace NOTTKernel.R09897
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,15,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09897
