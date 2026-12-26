import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,15,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015098962608,[],[[161472318576400000,0,5,6],[15188719581680000,7,4,5],[141487839605800000,4,5,6],[282975679211500000,4,6,7],[14165560585700000000,1,8],[1206891271837000000000,5,7,8],[16776625120000000,1,0],[16776625120000000,1,1],[16776625120000000,1,2],[16776625120000000,1,3],[16776625120000000,1,4],[16776625120000000,1,5],[16776625120000000,1,6],[16776625120000000,1,7]]⟩
def wire : List Int := (([9,7,-13136251904909,32,0,0,0,1429977358663,0,0,1,1,0,1428299696151,0,1,0,1677662512,2,1,0,1428299696151,0,1,0,1677662512,3,2,1,1426622033639,0,2,2,3355325024,1,3355325024,5,2,1,1907140806075,0,1,1,-957682219848,7,3,1,1905463143563] ++ ([0,2,5,5032987536,3,-1436523329772,11,3,1,1733953812826,0,1,3,-921995337561,15,4,1,3625692489053,0,2,11,-7566954704908,7,-6880917381960,21,3,1,9075560193,0,1,5,5694195737646,23,4,1,7397897681,0,2,21,6710650048,7,7592260983528,31,5,1,1727627243171,0,2] ++ [23,-8601146727450,15,9490326229410,37,3,1,1906453558440,0,1,5,2061742905,39,4,1,1904775895928,0,2,37,6710650048,7,2748990540,47,5,1,3625005241418,0,2,39,-8601146727450,15,3436238175,53,4,1,8388312558,0,2,37,7592260983528,21,2748990540,55,5,1,6710650046,0,3])) ++ (([53,8388312560,39,9490326229410,23,3436238175,63,6,1,1726939995536,0,3,55,-10321376072940,47,11388391475292,31,4123485810,75,4,1,8388312559,0,1,11,8516985186832,79,5,1,1900126988786,0,2,75,-9458693381135,15,10242550687099,95,6,1,2061742904,0,2,79,11388391475292,31,11968116187366,111,6] ++ [1,1899439741151,0,2,79,4123485810,47,10353393001602,127,7,1,1374495269,0,3,111,13286456721174,95,4810733445,63,12078958501869,143,5,1,3833982780517,0,1,15,-1041451457320,159,6,1,1935917534635,0,2,143,11388391475292,31,-1249741748784,175,6,1,3833295532882,0,2,143,4123485810,47,-1249741748784]) ++ ([191,7,1,1935230287000,0,3,175,13286456721174,159,4810733445,63,-1458032040248,207,6,1,2108417280250,0,2,143,11968116187366,79,-1249741748784,223,7,1,210352034368,0,3,207,13286456721174,159,13693681687633,95,-1458032040248,239,7,1,2107730032615,0,3,207,4810733445,175,12078958501869,111,-1458032040248,255,8] ++ [1,209664786733,0,4,239,15184521967056,223,5497981080,191,13804524002136,127,-1666322331712,479,8,1,687247635,0,1,223,1677318293864,511,9,1,0,0,2,479,6185228715,255,1886983080597])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,479,511],32,511,-13136251904909,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1429977358663,0,6726581246347,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] (HAppend.hAppend [⟨1,1428299696151,0,6724903583835,[(0, 1677662512)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] [⟨2,1428299696151,0,8140772394769,[(0, 1677662512)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1426622033639,0,8137417069745,[(2, 3355325024),(1, 3355325024)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1907140806075,0,7682585803683,[(1, -957682219848)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,1905463143563,0,9573940399517,[(5, 5032987536),(3, -1436523329772)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,1733953812826,0,10672154763319,[(3, -921995337561)],[11,15,31,47,63,75,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,3625692489053,0,21683913899106,[(11, -7566954704908),(7, -6880917381960)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,9075560193,0,1988390066037,[(5, 5694195737646)],[21,23,31,53,55,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,7397897681,0,1981679415989,[(21, 6710650048),(7, 7592260983528)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1727627243171,0,12193587669696,[(23, -8601146727450),(15, 9490326229410)],[31,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,1906453558440,0,9578892473902,[(5, 2061742905)],[37,39,47,53,55,63,111,127,175,191,239,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,1904775895928,0,11468569407224,[(37, 6710650048),(7, 2748990540)],[39,47,55,63,111,127,175,191,239,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3625005241418,0,23688010726046,[(39, -8601146727450),(15, 3436238175)],[47,63,111,127,175,191,239,255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,8388312558,0,1986631490374,[(37, 7592260983528),(21, 2748990540)],[53,55,63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,6710650046,0,1978243177814,[(53, 8388312560),(39, 9490326229410),(23, 3436238175)],[55,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1726939995536,0,12299619250754,[(55, -10321376072940),(47, 11388391475292),(31, 4123485810)],[63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨17,8388312559,0,2155169576487,[(11, 8516985186832)],[75,79,95,111,127,207,223,239,255,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,1900126988786,0,11613862957622,[(75, -9458693381135),(15, 10242550687099)],[79,95,111,127,207,223,239,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,2061742904,0,225471482330,[(79, 11388391475292),(31, 11968116187366)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1899439741151,0,13507117470059,[(79, 4123485810),(47, 10353393001602)],[111,127,239,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨21,1374495269,0,220660748885,[(111, 13286456721174),(95, 4810733445),(63, 12078958501869)],[127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,3833982780517,0,26765576685504,[(15, -1041451457320)],[143,159,175,191,207,223,239,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨23,1935917534635,0,15377185210212,[(143, 11388391475292),(31, -1249741748784)],[159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,3833295532882,0,28977963803907,[(143, 4123485810),(47, -1249741748784)],[175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1935230287000,0,15691507082733,[(175, 13286456721174),(159, 4810733445),(63, -1458032040248)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,2108417280250,0,14969960243753,[(143, 11968116187366),(79, -1249741748784)],[207,223,239,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,210352034368,0,1683503522579,[(207, 13286456721174),(159, 13693681687633),(95, -1458032040248)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,2107730032615,0,17071505047653,[(207, 4810733445),(175, 12078958501869),(111, -1458032040248)],[239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,209664786733,0,1886983080597,[(239, 15184521967056),(223, 5497981080),(191, 13804524002136),(127, -1666322331712)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨30,687247635,0,6185228715,[(223, 1677318293864)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(479, 6185228715),(255, 1886983080597)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,479]⟩
def initial : Sparse.Cells := [(31, 242, 384460071356316),(30, 42, 40302388907386),(29, 200, -33498713276500),(28, 42, -515064820293766),(27, 42, -30144979434902),(26, 12, -147103556123363),(25, 56, -751998160711612),(24, 14, -322331262451328),(23, 14, -189514802574038),(22, 5, -112313055321163),(21, 60, -47345594874828),(20, 16, -191464636902613),(19, 16, -21347132374483),(18, 7, -85882889497542),(17, 2, -11072458136204),(16, 28, -385404942923968),(15, 10, -63036639134048),(14, 2, -14893245469871),(13, 9, -198791148820159),(12, 4, -57297945066671),(11, 1, -14090194719340),(10, 9, -122896028890279),(9, 4, -28837275092966),(8, 1, -8398060724599),(7, 5, -107105798034563),(6, 2, -28106428509868),(5, 3, -43222707968999),(4, 1, -14092256462245),(3, 2, -26262437834746),(2, 1, -13134574242397),(1, 1, -13134574242397),(0, 1, -13136251904909)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,26,[]⟩,⟨5,60,[]⟩]
def batchB002 : List Choice := [⟨7,12,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩]
def batchB005 : List Choice := [⟨21,88,[1,45,75,76,85]⟩]
def batchB006 : List Choice := [⟨23,24,[16]⟩,⟨31,6,[]⟩,⟨37,12,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,11,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩,⟨75,5,[]⟩,⟨79,4,[]⟩,⟨95,7,[1]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩]
def batchB022 : List Choice := [⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB005 (HAppend.hAppend batchB006 batchB022)))⟩
end NOTTKernel.R08136

namespace NOTTKernel.R08136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08136

namespace NOTTKernel.R08136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08136

namespace NOTTKernel.R08136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08136

namespace NOTTKernel.R08136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08136

namespace NOTTKernel.R08136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08136

namespace NOTTKernel.R08136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08136

namespace NOTTKernel.R08136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08136

namespace NOTTKernel.R08136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08136

namespace NOTTKernel.R08136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB005 (Sparse.both passB006 passB022)))
end NOTTKernel.R08136

namespace NOTTKernel.R08136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,15,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08136
