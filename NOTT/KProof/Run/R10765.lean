import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,63,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032740161363,[],[[31549732670710000,7,6,7],[35758383037910000,7,7,8],[326918842913800000,6,8],[36377957070000000,1,0],[36377957070000000,1,1],[36377957070000000,1,2],[36377957070000000,1,3],[36377957070000000,1,4],[36377957070000000,1,5],[36377957070000000,1,6],[36377957070000000,1,7],[36377957070000000,1,8]]⟩
def wire : List Int := (([9,7,-31425623150131,20,0,0,0,3301928590498,0,0,1,1,0,3298290794791,0,1,0,3637795707,2,1,0,3298290794791,0,1,0,3637795707,3,2,1,4487462133402,0,2,2,-2378342677222,1,-2378342677222,5,2,1,3294652999084,0,1,1,7275591414,7,3,1,4483824337695] ++ [0,2,5,-3567514015833,3,10913387121,15,4,1,4480186541988,0,1,7,14551182828,31,5,1,4476548746281,0,1,15,18188978535,63,6,1,5257079556105,0,1,31,-4683184858944,127,7,1,1314299887797,0,1,63,27599457678156,191,7,1,3943802113271,0,1,63,9192942099838,255,8]) ++ ([1,1022444963,0,2,191,31542237346464,127,10506219542672,259,3,1,4486439688439,0,1,3,3067334889,263,4,1,4482801892732,0,2,259,14551182828,7,4089779852,271,5,1,4479164097025,0,2,263,18188978535,15,5112224815,287,6,1,4475526301318,0,2,271,21826774242,31,6134669778,319,7] ++ [1,5256057111142,0,2,287,-5463715668768,63,7157114741,383,8,1,1313277442834,0,2,319,31542237346464,127,8179559704,447,8,1,3942779668308,0,2,319,10506219542672,191,8179559704,511,9,1,0,0,3,447,35485017014772,383,11819496985506,255,9202004667]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,191,255,259,263,271,287,319,383,447,511],20,511,-31425623150131,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3301928590498,0,29907833899202,[],[0,1,2,3,5,7,15,31,63,127,191,255,259,263,271,287,319,383,447,511]⟩] [⟨1,3298290794791,0,29904196103495,[(0, 3637795707)],[1,3,5,7,15,31,63,127,191,255,259,263,271,287,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,3298290794791,0,31097005237813,[(0, 3637795707)],[2,3,7,15,31,63,127,191,255,259,263,271,287,319,383,447,511]⟩] [⟨3,4487462133402,0,33475347915035,[(2, -2378342677222),(1, -2378342677222)],[3,7,15,31,63,127,191,255,259,263,271,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3294652999084,0,29896920512081,[(1, 7275591414)],[5,7,15,31,63,127,191,255,263,271,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4483824337695,0,33464434527914,[(5, -3567514015833),(3, 10913387121)],[7,15,31,63,127,191,255,263,271,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4480186541988,0,33449883345086,[(7, 14551182828)],[15,31,63,127,191,255,271,287,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,4476548746281,0,33431694366551,[(15, 18188978535)],[31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5257079556105,0,38114879225495,[(31, -4683184858944)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨9,1314299887797,0,10515421547339,[(63, 27599457678156)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨10,3943802113271,0,31551439351131,[(63, 9192942099838)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,1022444963,0,9202004667,[(191, 31542237346464),(127, 10506219542672)],[255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,4486439688439,0,37952585598807,[(3, 3067334889)],[259,263,271,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,4482801892732,0,37938034415979,[(259, 14551182828),(7, 4089779852)],[263,271,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,4479164097025,0,37919845437444,[(263, 18188978535),(15, 5112224815)],[271,287,319,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4475526301318,0,37898018663202,[(271, 21826774242),(31, 6134669778)],[287,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,5256057111142,0,43361734331970,[(287, -5463715668768),(63, 7157114741)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1313277442834,0,11819496985506,[(319, 31542237346464),(127, 8179559704)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,3942779668308,0,35485017014772,[(319, 10506219542672),(191, 8179559704)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 35485017014772),(383, 11819496985506),(255, 9202004667)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,127,191,255,259,263,271,287,319,383,447]⟩
def initial : Sparse.Cells := [(19, 40, 171035798007926),(18, 17, -493208871846481),(17, 17, -143485075858439),(16, 14, -551386923261879),(15, 11, -374795135089018),(14, 8, -272525320708484),(13, 5, -170114202756195),(12, 2, -67594521393514),(11, 6, 3497795680118),(10, 3, -88933560861122),(9, 3, -33714014126168),(8, 3, -116512387160636),(7, 3, -102462832583804),(6, 3, -102517399519409),(5, 3, -102561053067893),(4, 1, -31414709763010),(3, 2, -67600656063292),(2, 1, -31421985354424),(1, 1, -31421985354424),(0, 1, -31425623150131)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10765

namespace NOTTKernel.R10765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10765

namespace NOTTKernel.R10765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10765

namespace NOTTKernel.R10765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10765

namespace NOTTKernel.R10765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10765

namespace NOTTKernel.R10765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10765

namespace NOTTKernel.R10765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,63,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10765
