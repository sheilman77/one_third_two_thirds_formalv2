import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,13,111],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10072938519088,[],[[112362468024700000,4,1,2],[43761158028190000,7,4,5],[4500259516934000000,27,8688],[91173148860000000,1,0],[91173148860000000,1,1],[91173148860000000,1,2],[91173148860000000,1,3],[91173148860000000,1,4],[91173148860000000,1,5],[91173148860000000,1,6],[91173148860000000,1,7]]⟩
def wire : List Int := (([8,6,-37630793797195,26,0,0,0,4654997912741,-27001557101604,0,1,1,0,4727680474577,-27001557101604,1,0,-72682561836,2,1,1,3440456040887,0,1,0,1214541871854,3,2,1,3513138602723,0,2,2,-145365123672,1,2429083743708,5,2,1,6848071546008,-27001557101604,1,1,-4240782142862,7,3,1,5633529674154] ++ ([0,2,5,3643625615562,3,-6361173214293,9,2,1,4718563159691,-27001557101604,1,1,18234629772,11,3,1,3504021287837,0,2,9,3643625615562,3,27351944658,13,3,1,6838954231122,-27001557101604,2,9,-6361173214293,5,27351944658,15,4,1,5624412359268,0,3,13,4858167487416,11,-8481564285724,7,36469259544,23,4] ++ [1,160612973659,0,1,7,21891666801980,31,5,1,151495658773,0,2,23,45586574430,15,27364583502475,37,3,1,11215070033941,-27001557101604,1,5,-13100995463799,39,4,1,10000528162087,0,2,37,4858167487416,7,-17467993951732,45,4,1,11205952719055,-27001557101604,2,37,36469259544,13,-17467993951732,47,5,1,9991410847201])) ++ ([0,3,45,6072709359270,39,45586574430,15,-21834992439665,55,5,1,4527611461592,0,2,39,27364583502475,23,-21834992439665,63,6,1,4518494146706,0,3,55,54703889316,47,32837500202970,31,-26201990927598,77,4,1,6829836916236,-27001557101604,1,13,36469259544,79,5,1,5615295044382,0,2,77,6072709359270,15,45586574430] ++ ([95,6,1,142378343887,0,2,79,32837500202970,31,54703889316,109,5,1,11196835404169,-27001557101604,2,77,-21834992439665,45,45586574430,111,6,1,9982293532315,0,3,109,7287251231124,79,-26201990927598,47,54703889316,127,7,1,4509376831820,0,3,111,38310416903465,95,-30568989415531,63,63821204202,239,7,1,5472916700495] ++ [0,1,111,31565637822740,255,8,1,0,0,2,239,43783333603960,127,36075014654560])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,239,255],26,255,-37630793797195,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4654997912741,-27001557101604,22205986038644,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,239,255]⟩] (HAppend.hAppend [⟨1,4727680474577,-27001557101604,23565893034170,[(0, -72682561836)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,239,255]⟩] [⟨2,3440456040887,0,20991444166790,[(0, 1214541871854)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend [⟨3,3513138602723,0,21136809290462,[(2, -145365123672),(1, 2429083743708)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6848071546008,-27001557101604,31141608120317,[(1, -4240782142862)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5633529674154,0,27497982504755,[(5, 3643625615562),(3, -6361173214293)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4718563159691,-27001557101604,28087373960658,[(1, 18234629772)],[9,11,13,15,31,45,47,63,77,79,95,109,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3504021287837,0,24443748345096,[(9, 3643625615562),(3, 27351944658)],[11,15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,6838954231122,-27001557101604,37783480118236,[(9, -6361173214293),(5, 27351944658)],[13,15,31,45,47,63,77,79,95,109,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,5624412359268,0,32925312630820,[(13, 4858167487416),(11, -8481564285724),(7, 36469259544)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,160612973659,0,5606315702775,[(7, 21891666801980)],[23,31,55,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,151495658773,0,5560729128345,[(23, 45586574430),(15, 27364583502475)],[31,63,95,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,11215070033941,-27001557101604,68416290737969,[(5, -13100995463799)],[37,39,45,47,55,63,109,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,10000528162087,0,63558123250553,[(37, 4858167487416),(7, -17467993951732)],[39,47,55,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,11205952719055,-27001557101604,75049045421002,[(37, 36469259544),(13, -17467993951732)],[45,47,63,109,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,9991410847201,0,68976336061732,[(45, 6072709359270),(39, 45586574430),(15, -21834992439665)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4527611461592,0,36193539748078,[(39, 27364583502475),(23, -21834992439665)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4518494146706,0,36138835858762,[(55, 54703889316),(47, 32837500202970),(31, -26201990927598)],[63,127,255]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend [⟨18,6829836916236,-27001557101604,44416234801269,[(13, 36469259544)],[77,79,95,109,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,5615295044382,0,38343525441999,[(77, 6072709359270),(15, 45586574430)],[79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,142378343887,0,5506025239029,[(79, 32837500202970),(31, 54703889316)],[95,127,255]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend [⟨21,11196835404169,-27001557101604,81672682789149,[(77, -21834992439665),(45, 45586574430)],[109,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,9982293532315,0,74385431558025,[(109, 7287251231124),(79, -26201990927598),(47, 54703889316)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,4509376831820,0,36075014654560,[(111, 38310416903465),(95, -30568989415531),(63, 63821204202)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨24,5472916700495,0,43783333603960,[(111, 31565637822740)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 43783333603960),(127, 36075014654560)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,239]⟩
def initial : Sparse.Cells := [(25, 114, 823641948388151),(24, 30, -874671915524121),(23, 84, -2645487375189568),(22, 30, -1821641050206321),(21, 5, -440339487756158),(20, 21, -243062452630696),(19, 10, -403644454140184),(18, 2, -139893497184907),(17, 33, -1090253701469016),(16, 7, -238680689195133),(15, 15, -887901799037379),(14, 3, -256912765415211),(13, 4, -225450057312725),(12, 1, -82046811067296),(11, 11, -168394743302688),(10, 3, -57183988573313),(9, 8, -330264182472465),(8, 2, -139966435703995),(7, 3, -105822921888717),(6, 1, -64686798830863),(5, 3, -122858988979253),(4, 1, -68945815603497),(3, 2, -71836009664336),(2, 1, -36416251925341),(1, 1, -64705033460635),(0, 1, -64632350898799)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,73,[]⟩]
def batchB001 : List Choice := [⟨3,48,[]⟩]
def batchB002 : List Choice := [⟨5,74,[]⟩]
def batchB003 : List Choice := [⟨7,25,[]⟩,⟨9,67,[]⟩]
def batchB005 : List Choice := [⟨11,7,[]⟩,⟨13,23,[]⟩,⟨15,6,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨37,1,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB005)))⟩
end NOTTKernel.R05526

namespace NOTTKernel.R05526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05526

namespace NOTTKernel.R05526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05526

namespace NOTTKernel.R05526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05526

namespace NOTTKernel.R05526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05526

namespace NOTTKernel.R05526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05526

namespace NOTTKernel.R05526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05526

namespace NOTTKernel.R05526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05526

namespace NOTTKernel.R05526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05526

namespace NOTTKernel.R05526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB005)))
end NOTTKernel.R05526

namespace NOTTKernel.R05526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,13,111],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05526
