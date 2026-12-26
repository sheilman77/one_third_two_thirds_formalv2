import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,15,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002411781432,[],[[291581275181100000,0,2,3],[264137779992400000,0,3,4],[249360067491300000,0,4,5],[177911699181300000,0,5,6],[1703932542180000000,1,7],[3014726790000000,1,0],[3014726790000000,1,1],[3014726790000000,1,2],[3014726790000000,1,3],[3014726790000000,1,4],[3014726790000000,1,5],[3014726790000000,1,6]]⟩
def wire : List Int := (([8,2,-4886432496900,25,0,0,0,172503562971,0,0,1,1,0,172202090292,0,1,0,301472679,2,1,1,172202090292,0,1,0,301472679,3,2,1,171900617613,0,2,2,602945358,1,602945358,5,2,1,171900617613,0,1,1,602945358,7,3,1,171599144934] ++ ([0,2,5,904418037,3,904418037,9,2,1,171900617613,0,1,1,2916415697169,11,3,1,171599144934,0,2,9,904418037,3,2916717169848,13,3,1,171599144934,0,2,9,904418037,5,904418037,15,4,1,171297672255,0,3,13,1205890716,11,1205890716,7,1205890716,18,2] ++ [1,171900617613,0,1,2,2641980745282,19,3,1,171599144934,0,2,18,904418037,3,2642282217961,23,4,1,171297672255,0,2,19,1205890716,7,2642583690640,27,4,1,171297672255,0,2,19,2917018642527,11,1205890716,31,5,1,170996199576,0,3,27,1507363395,23,1507363395,15,1507363395])) ++ ([39,4,1,171297672255,0,1,7,2494806565629,47,5,1,170996199576,0,2,39,1507363395,15,2495108038308,55,5,1,170996199576,0,2,39,2642885163319,23,1507363395,63,6,1,170694726897,0,3,55,1808836074,47,1808836074,31,1808836074,79,5,1,170996199576,0,1,15,1780624355208] ++ ([95,6,1,170694726897,0,2,79,1808836074,31,1780925827887,111,6,1,170694726897,0,2,79,2495409510987,47,1808836074,127,7,1,170393254218,0,3,111,2110308753,95,2110308753,63,2110308753,239,7,1,301472679,0,1,111,1192752779526,255,8,1,0,0,2,239,2411781432] ++ [127,1363146033744])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,79,95,111,127,239,255],25,255,-4886432496900,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,172503562971,0,1371587268756,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,79,95,111,127,239,255]⟩] [⟨1,172202090292,0,1371285796077,[(0, 301472679)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,172202090292,0,1371285796077,[(0, 301472679)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,171900617613,0,1370682850719,[(2, 602945358),(1, 602945358)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,171900617613,0,1370682850719,[(1, 602945358)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,171599144934,0,1369778432682,[(5, 904418037),(3, 904418037)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,171900617613,0,1370682850719,[(1, 2916415697169)],[9,11,13,15,27,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,171599144934,0,1369778432682,[(9, 904418037),(3, 2916717169848)],[11,15,27,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,171599144934,0,1369778432682,[(9, 904418037),(5, 904418037)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,171297672255,0,1368572541966,[(13, 1205890716),(11, 1205890716),(7, 1205890716)],[15,31,47,63,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,171900617613,0,1370682850719,[(2, 2641980745282)],[18,19,23,27,31,55,63,95,127,255]⟩] [⟨11,171599144934,0,1369778432682,[(18, 904418037),(3, 2642282217961)],[19,23,27,31,55,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,171297672255,0,1368572541966,[(19, 1205890716),(7, 2642583690640)],[23,31,55,63,95,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,171297672255,0,1368572541966,[(19, 2917018642527),(11, 1205890716)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,170996199576,0,1367065178571,[(27, 1507363395),(23, 1507363395),(15, 1507363395)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,171297672255,0,1198480760427,[(7, 2494806565629)],[39,47,55,63,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,170996199576,0,1196973397032,[(39, 1507363395),(15, 2495108038308)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,170996199576,0,1367065178571,[(39, 2642885163319),(23, 1507363395)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,170694726897,0,1365256342497,[(55, 1808836074),(47, 1808836074),(31, 1808836074)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,170996199576,0,1367065178571,[(15, 1780624355208)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,170694726897,0,1365256342497,[(79, 1808836074),(31, 1780925827887)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,170694726897,0,1195164560958,[(79, 2495409510987),(47, 1808836074)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,170393254218,0,1363146033744,[(111, 2110308753),(95, 2110308753),(63, 2110308753)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨23,301472679,0,2411781432,[(111, 1192752779526)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 2411781432),(127, 1363146033744)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(24, 106, 31756006380375),(23, 19, 14878223741154),(22, 87, -101761746143715),(21, 19, -7784079069840),(20, 28, -22233789482514),(19, 8, -13159096311972),(18, 40, -71927474452872),(17, 9, -12683991436380),(16, 11, -14608156042578),(15, 3, -7169451285591),(14, 20, -44707680416874),(13, 6, -3881496710022),(12, 6, -13452239821116),(11, 3, -6729737582706),(10, 1, -2244150278939),(9, 8, -27404091153636),(8, 2, -6853434569841),(7, 3, -5906432727045),(6, 1, -1969715327052),(5, 3, -14653870982478),(4, 1, -4885528078863),(3, 2, -9771056157726),(2, 1, -4886131024221),(1, 1, -4886131024221),(0, 1, -4886432496900)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,93,[]⟩]
def batchB001 : List Choice := [⟨3,66,[]⟩]
def batchB002 : List Choice := [⟨5,91,[]⟩]
def batchB003 : List Choice := [⟨7,41,[]⟩,⟨9,25,[]⟩,⟨11,14,[]⟩]
def batchB006 : List Choice := [⟨13,19,[]⟩,⟨15,11,[]⟩,⟨18,16,[]⟩,⟨19,11,[]⟩,⟨23,8,[]⟩,⟨27,3,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨79,1,[]⟩]
def batchB018 : List Choice := [⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB018)))⟩
end NOTTKernel.R02138

namespace NOTTKernel.R02138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02138

namespace NOTTKernel.R02138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02138

namespace NOTTKernel.R02138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02138

namespace NOTTKernel.R02138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02138

namespace NOTTKernel.R02138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02138

namespace NOTTKernel.R02138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02138

namespace NOTTKernel.R02138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02138

namespace NOTTKernel.R02138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02138

namespace NOTTKernel.R02138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02138

namespace NOTTKernel.R02138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB006 passB018)))
end NOTTKernel.R02138

namespace NOTTKernel.R02138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,15,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02138
