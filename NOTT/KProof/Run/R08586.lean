import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,7,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029442456904,[],[[262174758238700000,4,5,6],[26254278895000000000,1,7],[2281903193960000000000,5,6,7],[2474601641266000,28,4,6,5],[36803071130000000,1,0],[36803071130000000,1,1],[36803071130000000,1,2],[36803071130000000,1,3],[36803071130000000,1,4],[36803071130000000,1,5],[36803071130000000,1,6]]⟩
def wire : List Int := (([8,7,-20315651144168,22,0,0,0,2651190039289,0,0,1,1,0,2647509732176,0,1,0,3680307113,2,1,0,2647509732176,0,1,0,3680307113,3,2,1,2643829425063,0,2,2,7360614226,1,7360614226,5,2,1,2643829425063,0,1,1,7360614226,7,3,1,5112915535908] ++ [0,2,5,-7407258332535,3,-7407258332535,11,3,1,2831012341948,0,1,3,-561548750655,15,4,1,5300098452793,0,2,11,-9876344443380,7,-748731667540,21,3,1,165547476684,0,1,5,7434845845137,23,4,1,2634633587529,0,2,21,-9876344443380,7,9913127793516,31,5,1,2821816504414,0,2]) ++ ([23,-935914584425,15,12391409741895,43,4,1,14721228451,0,1,11,11265164453988,47,5,1,2483807339296,0,2,43,-12345430554225,15,14081455567485,63,6,1,5525390917,0,2,47,14869691690274,31,16897746680982,71,4,1,5450914840531,0,1,7,-1351997218492,79,5,1,5638097757416,0,2,71,-935914584425] ++ ([15,-1689996523115,87,5,1,2972632892152,0,2,71,12391409741895,23,-1689996523115,95,6,1,3159815809037,0,3,87,-1123097501310,79,14869691690274,31,-2027995827738,111,6,1,2821806643919,0,2,79,16897746680982,47,-2027995827738,127,7,1,343524695540,0,3,111,17347973638653,95,19714037794479,63,-2365995132361,239,7] ++ [1,2478281948379,0,1,111,2404672868780,255,8,1,0,0,2,239,19826255587032,127,2748197564320])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,239,255],22,255,-20315651144168,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2651190039289,0,13621120192680,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,239,255]⟩] [⟨1,2647509732176,0,13617439885567,[(0, 3680307113)],[1,3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,2647509732176,0,13617439885567,[(0, 3680307113)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,2643829425063,0,13610079271341,[(2, 7360614226),(1, 7360614226)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2643829425063,0,13902535930273,[(1, 7360614226)],[5,7,15,21,23,31,47,63,71,79,87,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5112915535908,0,26257162322032,[(5, -7407258332535),(3, -7407258332535)],[7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2831012341948,0,14171628021996,[(3, -561548750655)],[11,15,31,43,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5300098452793,0,29333349689718,[(11, -9876344443380),(7, -748731667540)],[15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,165547476684,0,6467690085136,[(5, 7434845845137)],[21,23,31,63,87,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2634633587529,0,16344034528516,[(21, -9876344443380),(7, 9913127793516)],[23,31,63,87,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,2821816504414,0,17279949112941,[(23, -935914584425),(15, 12391409741895)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,14721228451,0,2906463568008,[(11, 11265164453988)],[43,47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2483807339296,0,15251894122233,[(43, -12345430554225),(15, 14081455567485)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,5525390917,0,382202431959,[(47, 14869691690274),(31, 16897746680982)],[63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,5450914840531,0,33730547599384,[(7, -1351997218492)],[71,79,87,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,5638097757416,0,36993917883955,[(71, -935914584425),(15, -1689996523115)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2972632892152,0,21339137857489,[(71, 12391409741895),(23, -1689996523115)],[87,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3159815809037,0,22462235358799,[(87, -1123097501310),(79, 14869691690274),(31, -2027995827738)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,2821806643919,0,20096171202973,[(79, 16897746680982),(47, -2027995827738)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,343524695540,0,2748197564320,[(111, 17347973638653),(95, 19714037794479),(63, -2365995132361)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨20,2478281948379,0,19826255587032,[(111, 2404672868780)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 19826255587032),(127, 2748197564320)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,71,79,87,95,111,127,239]⟩
def initial : Sparse.Cells := [(21, 70, 211582123450345),(20, 15, -208612415319925),(19, 55, -28350161072810),(18, 15, -244682508351625),(17, 24, -450187676161718),(16, 7, -132919685294959),(15, 8, -245316131192858),(14, 3, -87191597321568),(13, 16, -28980566088982),(12, 7, -120352379812457),(11, 2, -19201989038992),(10, 9, -164795748237281),(9, 4, -76142331106616),(8, 1, -12869764377692),(7, 5, -146866807502440),(6, 2, -41732317946968),(5, 3, -83135605666092),(4, 1, -20304610222829),(3, 2, -40609220445658),(2, 1, -20311970837055),(1, 1, -20311970837055),(0, 1, -20315651144168)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨11,4,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,6,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08586

namespace NOTTKernel.R08586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08586

namespace NOTTKernel.R08586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08586

namespace NOTTKernel.R08586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08586

namespace NOTTKernel.R08586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08586

namespace NOTTKernel.R08586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08586

namespace NOTTKernel.R08586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,7,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08586
