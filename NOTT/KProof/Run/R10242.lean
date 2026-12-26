import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10060130686792,[],[[110550377415200000,3,4,5,4],[44472481129240000,7,5,6],[22311403923110000000,1,7],[2223624056462000000000,5,6,7],[75163358490000000,1,0],[75163358490000000,1,1],[75163358490000000,1,2],[75163358490000000,1,3],[75163358490000000,1,4],[75163358490000000,1,5],[75163358490000000,1,6]]⟩
def wire : List Int := (([8,7,-18269334045738,19,0,0,0,2283754743252,0,0,1,1,0,2276238407403,0,1,0,7516335849,2,1,0,2276238407403,0,1,0,7516335849,3,2,1,2268722071554,0,2,2,15032671698,1,15032671698,5,2,1,2268722071554,0,1,1,15032671698,7,3,1,5693005161632] ++ [0,2,5,-10272849270234,3,-10272849270234,15,4,1,5685488825783,0,1,7,30065343396,23,4,1,4477173200635,0,1,7,4863327843988,31,5,1,4469656864786,0,2,23,37581679245,15,6079159804985,47,5,1,1230864632695,0,1,15,22273120965440,63,6,1,15032671698,0,2,47,7294991765982]) ++ ([31,26727745158528,71,4,1,5685488825783,0,1,7,30065343396,79,5,1,5677972489934,0,2,71,37581679245,15,37581679245,87,5,1,4469656864786,0,2,71,6079159804985,23,37581679245,95,6,1,4462140528937,0,3,87,45098015094,79,7294991765982,31,45098015094,111,6,1,1223348296846,0,2] ++ [79,26727745158528,47,45098015094,127,7,1,7516335849,0,3,111,8510823726979,95,31182369351616,63,52614350943,239,7,1,1215831960997,0,1,111,52614350943,255,8,1,0,0,2,239,9726655687976,127,60130686792]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,239,255],19,255,-18269334045738,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2283754743252,0,19460622849866,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩] [⟨1,2276238407403,0,19453106514017,[(0, 7516335849)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,2276238407403,0,19453106514017,[(0, 7516335849)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩] [⟨3,2268722071554,0,19438073842319,[(2, 15032671698),(1, 15032671698)],[3,7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2268722071554,0,19438073842319,[(1, 15032671698)],[5,7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5693005161632,0,29710923112553,[(5, -10272849270234),(3, -10272849270234)],[7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5685488825783,0,29680857769157,[(7, 30065343396)],[15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4477173200635,0,26878071875508,[(7, 4863327843988)],[23,31,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4469656864786,0,26840490196263,[(23, 37581679245),(15, 6079159804985)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1230864632695,0,7407736803717,[(15, 22273120965440)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,15032671698,0,112745037735,[(47, 7294991765982),(31, 26727745158528)],[63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5685488825783,0,35336281251544,[(7, 30065343396)],[71,79,87,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5677972489934,0,35298699572299,[(71, 37581679245),(15, 37581679245)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4469656864786,0,31287598053502,[(71, 6079159804985),(23, 37581679245)],[87,95,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4462140528937,0,31242500038408,[(87, 45098015094),(79, 7294991765982),(31, 45098015094)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,1223348296846,0,8570954413771,[(79, 26727745158528),(47, 45098015094)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,7516335849,0,60130686792,[(111, 8510823726979),(95, 31182369351616),(63, 52614350943)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨17,1215831960997,0,9726655687976,[(111, 52614350943)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(239, 9726655687976),(127, 60130686792)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,71,79,87,95,111,127,239]⟩
def initial : Sparse.Cells := [(18, 45, 293751820476666),(17, 9, -28385973558534),(16, 36, 232433188118904),(15, 9, -28859502717021),(14, 18, -402575600609100),(13, 6, -138087401835708),(12, 6, -170711923714704),(11, 3, -85468706895087),(10, 9, 25514700414639),(9, 3, -18649343998767),(8, 6, -138087401835708),(7, 3, -70968919393311),(6, 3, -85468706895087),(5, 3, -85558902925275),(4, 1, -18246785038191),(3, 2, -36493570076382),(2, 1, -18261817709889),(1, 1, -18261817709889),(0, 1, -18269334045738)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10242

namespace NOTTKernel.R10242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10242

namespace NOTTKernel.R10242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10242

namespace NOTTKernel.R10242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10242

namespace NOTTKernel.R10242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10242

namespace NOTTKernel.R10242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10242

namespace NOTTKernel.R10242
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10242
