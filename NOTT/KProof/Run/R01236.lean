import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,11,15],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005114230191,[],[[678547517189300000,0,2,3],[260128786068600000,0,5,6],[26656155959100000,4,1,2],[17333770391500000000,25,6,20,157],[7306043130000000,1,0],[7306043130000000,1,1],[7306043130000000,1,2],[7306043130000000,1,3],[7306043130000000,1,4],[7306043130000000,1,5],[7306043130000000,1,6]]⟩
def wire : List Int := (([7,4,-5777511268742,19,0,0,0,371195319558,0,0,1,1,1,389870396784,0,1,0,-18675077226,2,1,1,84497474116,0,1,0,286697845442,3,2,1,103172551342,0,2,2,-37350154452,1,573395690884,5,2,1,636295670524,0,1,1,-492850547480,7,3,1,349597825082] ++ [0,2,5,860093536326,3,-739275821220,9,2,1,389139792471,0,1,1,6786936380519,11,3,1,102441947029,0,2,9,860093536326,3,6787666984832,13,3,1,635565066211,0,2,9,-739275821220,5,2191812939,15,4,1,348867220769,0,3,13,1146791381768,11,-985701094960,7,2922417252,23,4]) ++ ([1,348867220769,0,1,7,2922417252,31,5,1,348136616456,0,2,23,3653021565,15,3653021565,43,4,1,101711342716,0,1,11,2922417252,47,5,1,348136616456,0,2,43,-1232126368700,15,3653021565,63,6,1,347406012143,0,2,47,4383625878,31,4383625878,79,5,1,1461208626] ++ [0,1,15,4338317921401,95,6,1,730604313,0,2,79,4383625878,31,4685723933544,111,6,1,730604313,0,2,79,4383625878,47,2084436072858,127,7,1,0,0,3,111,5114230191,95,5114230191,63,2431842085001]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,79,95,111,127],19,127,-5777511268742,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,371195319558,0,1606197611636,[],[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,79,95,111,127]⟩] [⟨1,389870396784,0,1930245611530,[(0, -18675077226)],[1,3,5,7,9,11,13,15,23,31,43,47,63,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,84497474116,0,1319499766194,[(0, 286697845442)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127]⟩] [⟨3,103172551342,0,1356849920646,[(2, -37350154452),(1, 573395690884)],[3,7,11,15,23,31,43,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,636295670524,0,2956219278192,[(1, -492850547480)],[5,7,13,15,23,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,349597825082,0,2096125741866,[(5, 860093536326),(3, -739275821220)],[7,15,23,31,47,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,389139792471,0,1720439887927,[(1, 6786936380519)],[9,11,13,15,31,43,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,102441947029,0,860346351601,[(9, 860093536326),(3, 6787666984832)],[11,15,31,43,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,635565066211,0,3239994706382,[(9, -739275821220),(5, 2191812939)],[13,15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,348867220769,0,2093203324614,[(13, 1146791381768),(11, -985701094960),(7, 2922417252)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,348867220769,0,2439878732444,[(7, 2922417252)],[23,31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,348136616456,0,2436225710879,[(23, 3653021565),(15, 3653021565)],[31,63,95,127]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,101711342716,0,857423934349,[(11, 2922417252)],[43,47,63,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,348136616456,0,2089550303049,[(43, -1232126368700),(15, 3653021565)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,347406012143,0,2431842085001,[(47, 4383625878),(31, 4383625878)],[63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,1461208626,0,9497856069,[(15, 4338317921401)],[79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,730604313,0,5114230191,[(79, 4383625878),(31, 4685723933544)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,730604313,0,5114230191,[(79, 4383625878),(47, 2084436072858)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(111, 5114230191),(95, 5114230191),(63, 2431842085001)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,43,47,63,79,95,111]⟩
def initial : Sparse.Cells := [(18, 60, 46520864609636),(17, 19, 19340544682633),(16, 19, 29328376780871),(15, 8, 15033193309749),(14, 22, -55842923471148),(13, 11, -18656514435578),(12, 3, 4683990559461),(11, 11, -37282848804886),(10, 3, -17649681980642),(9, 8, -19673350061459),(8, 2, -6035370867178),(7, 3, 4675223307705),(6, 1, 990750034551),(5, 3, -17658449232398),(4, 1, -6289036893448),(3, 2, -10750954232836),(2, 1, -5490813423300),(1, 1, -5796186345968),(0, 1, -5777511268742)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,52,[]⟩]
def batchB001 : List Choice := [⟨2,62,[]⟩]
def batchB002 : List Choice := [⟨3,34,[]⟩]
def batchB003 : List Choice := [⟨5,65,[1,25,27,29,30,40,49,51,55,61]⟩]
def batchB004 : List Choice := [⟨7,32,[1,2,23]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,9,[1]⟩,⟨31,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB004)))⟩
end NOTTKernel.R01236

namespace NOTTKernel.R01236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01236

namespace NOTTKernel.R01236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01236

namespace NOTTKernel.R01236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01236

namespace NOTTKernel.R01236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01236

namespace NOTTKernel.R01236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01236

namespace NOTTKernel.R01236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01236

namespace NOTTKernel.R01236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01236

namespace NOTTKernel.R01236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01236

namespace NOTTKernel.R01236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB004)))
end NOTTKernel.R01236

namespace NOTTKernel.R01236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,11,15],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01236
