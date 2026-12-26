import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003046309808,[],[[309837155459100000,0,3,4],[384254616277100000,0,4,5],[287137142906500000,0,5,6],[1880916422990000000,1,7],[3807887260000000,1,0],[3807887260000000,1,1],[3807887260000000,1,2],[3807887260000000,1,3],[3807887260000000,1,4],[3807887260000000,1,5],[3807887260000000,1,6]]⟩
def wire : List Int := (([8,7,-5049185863084,22,0,0,0,190757163381,0,0,1,1,0,190376374655,0,1,0,380788726,2,1,0,190376374655,0,1,0,380788726,3,2,1,189995585929,0,2,2,761577452,1,761577452,5,2,1,189995585929,0,1,1,761577452,7,3,1,189614797203] ++ [0,2,5,1142366178,3,1142366178,11,3,1,189614797203,0,1,3,1142366178,15,4,1,189234008477,0,2,11,1523154904,7,1523154904,21,3,1,189614797203,0,1,5,3099513920769,23,4,1,189234008477,0,2,21,1523154904,7,3099894709495,31,5,1,188853219751,0,2]) ++ ([23,1903943630,15,1903943630,37,3,1,189614797203,0,1,5,3843688528949,39,4,1,189234008477,0,2,37,1523154904,7,3844069317675,47,5,1,188853219751,0,2,39,1903943630,15,3844450106401,53,4,1,189234008477,0,2,37,3099894709495,21,1523154904,55,5,1,188853219751,0,3] ++ ([53,1903943630,39,3100275498221,23,1903943630,63,6,1,188472431025,0,3,55,2284732356,47,2284732356,31,2284732356,79,5,1,188853219751,0,1,15,2873275372695,95,6,1,188472431025,0,2,79,2284732356,31,2873656161421,111,6,1,188472431025,0,2,79,3844830895127,47,2284732356,127,7] ++ [1,188091642299,0,3,111,2665521082,95,2665521082,63,2665521082,255,8,1,0,0,1,127,1504733138392])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,255],22,255,-5049185863084,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,190757163381,0,1515395222720,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,255]⟩] [⟨1,190376374655,0,1515014433994,[(0, 380788726)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,190376374655,0,1515014433994,[(0, 380788726)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,189995585929,0,1514252856542,[(2, 761577452),(1, 761577452)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,189995585929,0,1514252856542,[(1, 761577452)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,189614797203,0,1513110490364,[(5, 1142366178),(3, 1142366178)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,189614797203,0,1513110490364,[(3, 1142366178)],[11,15,31,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,189234008477,0,1511587335460,[(11, 1523154904),(7, 1523154904)],[15,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,189614797203,0,1513110490364,[(5, 3099513920769)],[21,23,31,53,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,189234008477,0,1511587335460,[(21, 1523154904),(7, 3099894709495)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,188853219751,0,1509683391830,[(23, 1903943630),(15, 1903943630)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,189614797203,0,1513110490364,[(5, 3843688528949)],[37,39,47,53,55,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,189234008477,0,1511587335460,[(37, 1523154904),(7, 3844069317675)],[39,47,55,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,188853219751,0,1509683391830,[(39, 1903943630),(15, 3844450106401)],[47,63,111,127,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,189234008477,0,1511587335460,[(37, 3099894709495),(21, 1523154904)],[53,55,63,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,188853219751,0,1509683391830,[(53, 1903943630),(39, 3100275498221),(23, 1903943630)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,188472431025,0,1507398659474,[(55, 2284732356),(47, 2284732356),(31, 2284732356)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,188853219751,0,1509683391830,[(15, 2873275372695)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,188472431025,0,1507398659474,[(79, 2284732356),(31, 2873656161421)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,188472431025,0,1507398659474,[(79, 3844830895127),(47, 2284732356)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,188091642299,0,1504733138392,[(111, 2665521082),(95, 2665521082),(63, 2665521082)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(127, 1504733138392)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(21, 56, 20025761832077),(20, 56, -64239293917875),(19, 14, -2424146773613),(18, 14, -17983963972458),(17, 5, -10860513015645),(16, 28, -43980452352396),(15, 10, -238293962175),(14, 2, -51466679695),(13, 9, -10808350824807),(12, 4, -4811327252212),(11, 1, -1204354967957),(10, 9, -32997780071382),(9, 4, -7788025684932),(8, 1, -1948529576137),(7, 5, -25226889879120),(6, 2, -10093802261456),(5, 3, -15140703392184),(4, 1, -5048043496906),(3, 2, -10096086993812),(2, 1, -5048805074358),(1, 1, -5048805074358),(0, 1, -5049185863084)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,87,[]⟩]
def batchB001 : List Choice := [⟨5,45,[]⟩,⟨7,26,[]⟩]
def batchB003 : List Choice := [⟨11,31,[]⟩,⟨15,13,[]⟩,⟨21,5,[]⟩,⟨23,4,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,1,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R08312

namespace NOTTKernel.R08312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08312

namespace NOTTKernel.R08312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08312

namespace NOTTKernel.R08312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08312

namespace NOTTKernel.R08312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08312

namespace NOTTKernel.R08312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08312

namespace NOTTKernel.R08312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08312

namespace NOTTKernel.R08312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R08312

namespace NOTTKernel.R08312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08312
