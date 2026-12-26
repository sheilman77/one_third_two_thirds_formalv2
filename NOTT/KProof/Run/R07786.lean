import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002114124353,[],[[649959262500400000,0,3,4],[313346811913500000,0,6,7],[18346962793100000000,25,7,20,173],[2642655440000000,1,0],[2642655440000000,1,1],[2642655440000000,1,2],[2642655440000000,1,3],[2642655440000000,1,4],[2642655440000000,1,5],[2642655440000000,1,6],[2642655440000000,1,7]]⟩
def wire : List Int := (([8,1,-6400965712231,17,0,0,0,369053380214,0,0,1,1,1,368789114670,0,1,0,264265544,2,1,1,368789114670,0,1,0,264265544,3,2,1,368524849126,0,2,2,528531088,1,528531088,5,2,1,368524849126,0,1,1,528531088,7,3,1,368260583582] ++ [0,2,5,792796632,3,792796632,15,4,1,367996318038,0,1,7,1057062176,23,4,1,367996318038,0,1,7,6500649687180,31,5,1,367732052494,0,2,23,1321327720,15,1321327720,47,5,1,367732052494,0,1,15,1321327720,63,6,1,367467786950,0,2,47,1585593264]) ++ ([31,1585593264,95,6,1,367467786950,0,1,31,1585593264,127,7,1,367203521406,0,2,95,1849858808,63,1849858808,159,6,1,528531088,0,1,31,5336689247571,191,7,1,264265544,0,2,159,1849858808,63,5703892768977,223,7,1,264265544,0,2,159,1849858808,95,2570424649842] ++ [255,8,1,0,0,3,223,2114124352,191,2114124352,127,2937628171248]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,159,191,223,255],17,255,-6400965712231,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,369053380214,0,2578088350618,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,159,191,223,255]⟩] (HAppend.hAppend [⟨1,368789114670,0,2577824085074,[(0, 264265544)],[1,3,5,7,15,23,31,47,63,95,127,159,191,223,255]⟩] [⟨2,368789114670,0,2577824085074,[(0, 264265544)],[2,3,7,15,23,31,47,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,368524849126,0,2577295553986,[(2, 528531088),(1, 528531088)],[3,7,15,23,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,368524849126,0,2577295553986,[(1, 528531088)],[5,7,15,23,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,368260583582,0,2576502757354,[(5, 792796632),(3, 792796632)],[7,15,23,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,367996318038,0,2575445695178,[(7, 1057062176)],[15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,367996318038,0,2575445695178,[(7, 6500649687180)],[23,31,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,367732052494,0,2574124367458,[(23, 1321327720),(15, 1321327720)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,367732052494,0,2941063623320,[(15, 1321327720)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,367467786950,0,2939478030056,[(47, 1585593264),(31, 1585593264)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,367467786950,0,2572538774194,[(31, 1585593264)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,367203521406,0,2937628171248,[(95, 1849858808),(63, 1849858808)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,528531088,0,3963983160,[(31, 5336689247571)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,264265544,0,2114124352,[(159, 1849858808),(63, 5703892768977)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,264265544,0,2114124352,[(159, 1849858808),(95, 2570424649842)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(223, 2114124352),(191, 2114124352),(127, 2937628171248)],[255]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,159,191,223]⟩
def initial : Sparse.Cells := [(16, 42, 23335466331747),(15, 12, 9696831098082),(14, 15, 26423069712402),(13, 6, 13136902986012),(12, 15, -56905938404961),(11, 6, -18873718939830),(10, 9, -38059967347251),(9, 3, -19191005187213),(8, 6, -18883232499414),(7, 3, 303808704639),(6, 3, -19194969170373),(5, 3, -19198140356901),(4, 1, -6400172915599),(3, 2, -12800345831198),(2, 1, -6400701446687),(1, 1, -6400701446687),(0, 1, -6400965712231)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [90]
def hB000P00000_2 : List Nat := [105,109,115,119]
def batchB000 : List Choice := [⟨1,120,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,93,[63,78,82,88,92]⟩]
def batchB002 : List Choice := [⟨3,62,[51,57,61]⟩]
def batchB003 : List Choice := [⟨5,60,[49,55,59]⟩]
def batchB004 : List Choice := [⟨7,35,[24,30,34]⟩]
def batchB005 : List Choice := [⟨15,90,[1,2,3,13,16,28,29,32,39,45,50,51,54,56,57,64,65,71,76,77,82,83,86,88,89]⟩,⟨23,0,[]⟩]
def batchB007 : List Choice := [⟨31,4,[]⟩,⟨47,21,[1,2,8,13,14,19,20]⟩,⟨63,3,[2]⟩,⟨95,2,[]⟩,⟨127,2,[1]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB005 batchB007)))⟩
end NOTTKernel.R07786

namespace NOTTKernel.R07786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07786

namespace NOTTKernel.R07786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07786

namespace NOTTKernel.R07786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07786

namespace NOTTKernel.R07786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 17576322548330475889564695041466435708918437971504887367120055451586977080926358098177694974818307188852301784598451113159692840328516843132452486430696745603090378890650366251223212837025597018540357249471197673257686711238599182001471782896824063689732442803901573972877492550209550896050834373288595873805498576975037816014713554701759387039015176217865474145890261009913500483244355003560364494798495515549474068730856652256122503627858373251095381216813256748700263383469678226849349796543864848)] 11 164915658166651964262581042279356417)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 10, 27491687161763295723958472178545683228372870775955449564378644428607358737609008489233889193880984251016148502774015410954593194355583175025760291095648059455141829842923342420166633924909291186415449575623824457663459293260804454965954903206216609912161187370156145017955048411274996483789352860414819644223247838271499942547944915870067326992)] 1 127),(Sparse.frame 126 [(2251799813685248, 10, 806780830606846210373702234336537097880507965767002658807943781856810830200805145202642751646164550104101064800999662052139782865890693042240555255761932374400678737150878028328138608056295107587995110714928311717018330184100657453782761514381700635524744464406662260863843593144931249846019636334075752245214435039237708745106460175122448)] 5 2235023935764511),(Sparse.frame 127 [(1125899906842624, 15, 17576322548330475889564695041466435708918437971504887367120055451586977080926358098177694974818307188852301784598451113159692840328516843132452486430696745603090378890650366251223212837025597018540357249471197673257686711238599182001471782896824063689732442803901573972877492550209550896050834373288595873805498576975037816014713554701759387039015176217865474145890261009913500483244355003560364494798495515549474068730856652256122503627858373251095381216813256748700263383469678226849349796543864848)] 6 4577329020445718551)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 120 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 24 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07786

namespace NOTTKernel.R07786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07786

namespace NOTTKernel.R07786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07786

namespace NOTTKernel.R07786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07786

namespace NOTTKernel.R07786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07786

namespace NOTTKernel.R07786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07786

namespace NOTTKernel.R07786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07786

namespace NOTTKernel.R07786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07786

namespace NOTTKernel.R07786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB005 passB007)))
end NOTTKernel.R07786

namespace NOTTKernel.R07786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07786
