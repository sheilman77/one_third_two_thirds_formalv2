import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10654
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,63,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3240000000000,32404370385967920,[1,1,1,2,1,3,3,3,3,6,3,9,6,15,9,24],[[1197517913865720000000,0,4,5],[391088128832100000000,0,7,8],[6701632562556000000,2,1,2],[172567038487104000000,31],[4244367289656600000000,32,8,200,1849,9245,3],[4855984408800000000,1,0],[4855984408800000000,1,1],[4855984408800000000,1,2],[4855984408800000000,1,3],[4855984408800000000,1,4],[4855984408800000000,1,5],[4855984408800000000,1,6],[4855984408800000000,1,7],[4855984408800000000,1,8],[1,34,3,1,7765516731919680000000000],[1,34,5,1,15531033463839360000000000]]⟩
def wire : List Int := ([9,7,-3934655865389,16,0,0,0,263346865401,0,0,1,1,0,263196989339,0,1,0,149876062,2,1,0,221828887101,0,1,0,41517978300,3,2,1,221679011039,-2396764423432,2,2,299752124,1,83035956600,5,2,1,304415215515,-4793528846864,1,1,-82436452352,7,3,1,262897237215] ++ ([0,2,5,124553934900,3,-123654678528,15,4,1,262747361153,0,1,7,599504248,31,5,1,262597485091,0,1,15,749380310,47,5,1,262597485091,0,1,15,3696792324340,63,6,1,262447609029,0,2,47,899256372,31,899256372,95,6,1,262447609029,0,1,31,899256372] ++ [127,7,1,262297732967,0,2,95,1049132434,63,1049132434,191,7,1,262297732967,0,1,63,1049132434,255,8,1,262147856905,0,2,191,1199008496,127,1199008496,383,8,1,149876062,0,1,127,3304244981265,511,9,1,0,0,2,383,1348884558,255,2359330712145]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,191,255,383,511],16,511,-3934655865389,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,263346865401,0,2281990045901,[],[0,1,2,3,5,7,15,31,47,63,95,127,191,255,383,511]⟩] (HAppend.hAppend [⟨1,263196989339,0,2323208272077,[(0, 149876062)],[1,3,5,7,15,31,47,63,95,127,191,255,383,511]⟩] [⟨2,221828887101,0,2240472067601,[(0, 41517978300)],[2,3,7,15,31,47,63,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,221679011039,-2396764423432,2240172315477,[(2, 299752124),(1, 83035956600)],[3,7,15,31,47,63,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,304415215515,-4793528846864,2488380928905,[(1, -82436452352)],[5,7,15,31,47,63,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,262897237215,0,2363826994005,[(5, 124553934900),(3, -123654678528)],[7,15,31,47,63,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,262747361153,0,2363227489757,[(7, 599504248)],[15,31,47,63,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,262597485091,0,2362478109447,[(15, 749380310)],[31,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,262597485091,0,2362478109447,[(15, 3696792324340)],[47,63,127,191,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,262447609029,0,2361578853075,[(47, 899256372),(31, 899256372)],[63,127,191,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,262447609029,0,2361578853075,[(31, 899256372)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,262297732967,0,2360529720641,[(95, 1049132434),(63, 1049132434)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,262297732967,0,2360529720641,[(63, 1049132434)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,262147856905,0,2359330712145,[(191, 1199008496),(127, 1199008496)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,149876062,0,1348884558,[(127, 3304244981265)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(383, 1348884558),(255, 2359330712145)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,191,255,383]⟩
def initial : Sparse.Cells := [(15, 24, 3429763406812),(14, 9, 5203991029170),(13, 15, -37176328265555),(12, 6, -12660099590780),(11, 9, -24534213802215),(10, 3, -11877261608737),(9, 6, -12666394385384),(8, 3, -791830545763),(7, 3, -11879959377853),(6, 3, -11882207518783),(5, 3, -11884006031527),(4, 1, -8810471288543),(3, 2, -12537837014556),(2, 1, -3893137887089),(1, 1, -3934505989327),(0, 1, -3934655865389)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,115,[]⟩]
def batchB001 : List Choice := [⟨5,119,[]⟩]
def batchB002 : List Choice := [⟨7,29,[]⟩,⟨15,14,[]⟩,⟨31,12,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,5,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10654

namespace NOTTKernel.R10654
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10654

namespace NOTTKernel.R10654
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10654

namespace NOTTKernel.R10654
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10654

namespace NOTTKernel.R10654
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 12, 240094217841146119708254159264499201992123331255981820940032001685744004706333892671620007195013223869371917181768109317829247054929524461796767103927843678492000386726647742149456554587908905766411837412270398339926294133953541798660761079602375207740035182743252262550687039627402038430626386032469732372452253568176854272671307151895937002200103540174676747751527746884482032667596738494479)] 10 161684582364684545370515159660547)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 10, 51934236277262628647866059299941917764533699968870440966305150344052838452127950192191009345360020165201342449765030452627055056323965708457244078892676680989922077314321208870522460525975706268728681036540088109456362757663099262958819311616663678711251414841297237135374774231741583032811982153195262441321989379930360336965894159)] 3 532871231),(Sparse.frame 127 [(562949953421312, 12, 240094217841146119708254159264499201992123331255981820940032001685744004706333892671620007195013223869371917181768109317829247054929524461796767103927843678492000386726647742149456554587908905766411837412270398339926294133953541798660761079602375207740035182743252262550687039627402038430626386032469732372452253568176854272671307151895937002200103540174676747751527746884482032667596738494479)] 7 18822562690438300530719)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 115 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 19 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10654

namespace NOTTKernel.R10654
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10654

namespace NOTTKernel.R10654
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 12, 168858442024390312467687770866049386479522132554854390695431992050255454457505095534556607322200874947776726665463752655190948480263973836765984010863527062022634687757042277038726818105386188764113050123167171301998435626608432254156540010809017240822146628558806228166325347082993100259673775805093893057776296498748527212389181291860863837996355854497903287436861361951401611156380585754639)] 10 161684582364684545370515159660549)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 10, 45442456742604800066882801887453198655160245468524005542446393732565251688312169181972584425185557832747337575775212304515594773653559345274986171387412287049053977061036460087837947678775267258103230606542319828946981186554740818599645338175773688005693721117382196801330176672686354707544520812016659189463343926864482131135987727)] 5 2235023935764511),(Sparse.frame 127 [(562949953421312, 12, 168858442024390312467687770866049386479522132554854390695431992050255454457505095534556607322200874947776726665463752655190948480263973836765984010863527062022634687757042277038726818105386188764113050123167171301998435626608432254156540010809017240822146628558806228166325347082993100259673775805093893057776296498748527212389181291860863837996355854497903287436861361951401611156380585754639)] 7 18822562690438300530719)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 119 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 23 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10654

namespace NOTTKernel.R10654
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10654

namespace NOTTKernel.R10654
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10654

namespace NOTTKernel.R10654
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10654

namespace NOTTKernel.R10654
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,63,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10654
