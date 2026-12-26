import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09337
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨287280000000000,2874315055506133680,[1,1,1,2,1,3,2,5,1,4,9,5,14,5,14,10,38,10,48],[[83587059566707032000000,15],[1825941064995381600000,7,5,6],[1245917790575992800000000,1,7],[58191709380169680000000000,5,6,7],[1893819382308000000000,1,0],[1893819382308000000000,1,1],[1893819382308000000000,1,2],[1893819382308000000000,1,3],[1893819382308000000000,1,4],[1893819382308000000000,1,5],[1893819382308000000000,1,6],[1,33,5,0,2507611787001210960000000000],[1,34,5,1,2507611787001210960000000000],[1,33,7,0,2507611787001210960000000000],[1,34,7,1,835870595667070320000000000],[1,33,15,0,2507611787001210960000000000],[1,34,15,1,501522357400242192000000000],[1,33,21,0,2507611787001210960000000000],[1,34,21,1,2507611787001210960000000000],[1,33,23,0,5015223574002421920000000000],[1,34,23,1,1253805893500605480000000000],[1,33,31,0,7522835361003632880000000000],[1,34,31,1,835870595667070320000000000],[1,33,47,0,2507611787001210960000000000],[1,34,47,1,501522357400242192000000000],[1,33,63,0,10030447148004843840000000000],[1,34,63,1,716460510571774560000000000],[1,33,79,0,2507611787001210960000000000],[1,34,79,1,501522357400242192000000000],[1,33,95,0,10030447148004843840000000000],[1,34,95,1,716460510571774560000000000],[1,33,111,0,5015223574002421920000000000],[1,34,111,1,501522357400242192000000000],[1,33,127,0,25076117870012109600000000000],[1,34,127,1,659897838684529200000000000],[1,33,239,0,5015223574002421920000000000],[1,34,239,1,501522357400242192000000000],[1,33,255,0,30091341444014531520000000000],[1,34,255,1,626902946750302740000000000]]⟩
def wire : List Int := (([8,7,-969165128930,19,0,0,0,438309150045,0,0,1,1,0,437649925810,0,1,0,659224235,2,1,0,437649925810,0,1,0,659224235,3,2,1,436990701575,0,2,2,1318448470,1,1318448470,5,2,1,436990701575,-8728807390007,1,1,1318448470,7,3,1,436331477340] ++ [-2909602463336,2,5,1977672705,3,1977672705,11,3,1,436331477340,0,1,3,1977672705,15,4,1,796210663544,-1745761478002,2,11,-1439516744816,7,-1439516744816,21,3,1,436331477340,-8728807390007,1,5,1977672705,23,4,1,435672253105,-4364403695004,2,21,2636896940,7,2636896940,31,5,1,795551439309,-2909602463336,2]) ++ ([23,-1799395931020,15,3296121175,47,5,1,1977672705,-1745761478002,1,15,3971164954195,63,6,1,1318448470,-2493944968574,2,47,3955345410,31,4765397945034,79,5,1,1026025846644,-1745761478002,1,15,-1149075915500,95,6,1,1025366622409,-2493944968574,2,79,3955345410,31,-1378891098600,111,6,1,231792855805,-1745761478002,2,79,4765397945034] ++ [47,-1378891098600,127,7,1,231133631570,-2297054576318,3,111,4614569645,95,5559630935873,63,-1608706281700,239,7,1,659224235,-1745761478002,1,111,1617935420990,255,8,1,0,-2182201847502,2,239,5273793880,127,1849069052560]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,239,255],19,255,-969165128930,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,438309150045,0,2779921671059,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,239,255]⟩] [⟨1,437649925810,0,2779262446824,[(0, 659224235)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,437649925810,0,2779262446824,[(0, 659224235)],[2,3,7,11,15,23,31,47,63,79,95,111,127,239,255]⟩] [⟨3,436990701575,0,2777943998354,[(2, 1318448470),(1, 1318448470)],[3,7,11,15,23,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,436990701575,-8728807390007,2777943998354,[(1, 1318448470)],[5,7,15,21,23,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,436331477340,-2909602463336,2775966325649,[(5, 1977672705),(3, 1977672705)],[7,15,23,31,47,63,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,436331477340,0,2775966325649,[(3, 1977672705)],[11,15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,796210663544,-1745761478002,4215483070465,[(11, -1439516744816),(7, -1439516744816)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,436331477340,-8728807390007,3209001681814,[(5, 1977672705)],[21,23,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,435672253105,-4364403695004,3206364784874,[(21, 2636896940),(7, 2636896940)],[23,31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,795551439309,-2909602463336,5005760715894,[(23, -1799395931020),(15, 3296121175)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,1977672705,-1745761478002,244318116270,[(15, 3971164954195)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1318448470,-2493944968574,240362770860,[(47, 3955345410),(31, 4765397945034)],[63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,1026025846644,-1745761478002,6388607159904,[(15, -1149075915500)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1025366622409,-2493944968574,7408699988433,[(79, 3955345410),(31, -1378891098600)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,231792855805,-1745761478002,1623209214870,[(79, 4765397945034),(47, -1378891098600)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,231133631570,-2297054576318,1849069052560,[(111, 4614569645),(95, 5559630935873),(63, -1608706281700)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨17,659224235,-1745761478002,5273793880,[(111, 1617935420990)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,-2182201847502,0,[(239, 5273793880),(127, 1849069052560)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(18, 48, 25572786975037),(17, 10, 5717453572165),(16, 38, -50462028533216),(15, 10, -10461900637735),(14, 14, -88129512245771),(13, 5, -26497819609190),(12, 14, -7229706504590),(11, 5, -896615260715),(10, 9, -49241449476229),(9, 4, -21307906326336),(8, 1, -9694017173527),(7, 5, -20752440031690),(6, 2, -1930419567040),(5, 3, -11624436740568),(4, 1, -9695994846232),(3, 2, -1934374912450),(2, 1, -968505904695),(1, 1, -968505904695),(0, 1, -969165128930)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,75,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]
def batchB005 : List Choice := [⟨21,20,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09337

namespace NOTTKernel.R09337
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09337

namespace NOTTKernel.R09337
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09337

namespace NOTTKernel.R09337
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09337

namespace NOTTKernel.R09337
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09337

namespace NOTTKernel.R09337
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09337

namespace NOTTKernel.R09337
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09337

namespace NOTTKernel.R09337
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09337
