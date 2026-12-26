import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,31,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013394712635,[],[[41982669550390000,7,5,6],[339768878476000000000,5,6,8],[80173304496050000,32,7,20000,177307,9530,5],[38584980765630000000,32,8,100,953,9530,5],[14883014040000000,1,0],[14883014040000000,1,1],[14883014040000000,1,2],[14883014040000000,1,3],[14883014040000000,1,4],[14883014040000000,1,5],[14883014040000000,1,6],[14883014040000000,1,7],[14883014040000000,1,8]]⟩
def wire : List Int := (([9,7,-49673312516234,25,0,0,0,5475358879119,0,0,1,1,0,5473870577715,0,1,0,1488301404,2,1,0,5473870577715,0,1,0,1488301404,3,2,1,5472382276311,0,2,2,2976602808,1,2976602808,5,2,1,5472382276311,0,1,1,2976602808,7,3,1,5470893974907] ++ [0,2,5,4464904212,3,4464904212,11,3,1,5470893974907,0,1,3,4464904212,15,4,1,6852653803654,0,2,11,-5527039314988,7,-5527039314988,21,3,1,5470893974907,0,1,5,4464904212,23,4,1,5469405673503,0,2,21,5953205616,7,5953205616,31,5,1,6851165502250,0,2]) ++ ([23,-6908799143735,15,7441507020,47,5,1,1609419295537,0,1,15,26216172540585,63,6,1,1607930994133,0,2,47,8929808424,31,31459407048702,79,5,1,10369894700337,0,1,15,-17586204483415,95,6,1,10368406398933,0,2,79,8929808424,31,-21103445380098,111,6,1,5126660192220,0,2,79,31459407048702] ++ ([47,-21103445380098,127,7,1,5125171890816,0,3,111,10418109828,95,36702641556819,63,-24620686276781,159,6,1,5246211110925,0,1,31,9629726347950,191,7,1,2976602808,0,2,159,36702641556819,63,11234680739275,223,7,1,8763452007608,0,2,159,-24620686276781,95,11234680739275,255,8,1,3520217499491,0,3] ++ [223,41945876064936,191,-28137927173464,127,12839635130600,351,7,1,6848188899442,0,1,95,24641522496437,383,8,1,1604954391325,0,2,351,41945876064936,127,28161739995928,479,8,1,5243234508117,0,2,351,12839635130600,223,28161739995928,511,9,1,0,0,3,479,47189110573053,383,14444589521925,255,31681957495419])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511],25,511,-49673312516234,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5475358879119,0,35485703903675,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] [⟨1,5473870577715,0,35484215602271,[(0, 1488301404)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,5473870577715,0,35484215602271,[(0, 1488301404)],[2,3,7,11,15,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend [⟨3,5472382276311,0,35481238999463,[(2, 2976602808),(1, 2976602808)],[3,7,11,15,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5472382276311,0,35481238999463,[(1, 2976602808)],[5,7,15,21,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5470893974907,0,35476774095251,[(5, 4464904212),(3, 4464904212)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,5470893974907,0,35476774095251,[(3, 4464904212)],[11,15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6852653803654,0,41003813410239,[(11, -5527039314988),(7, -5527039314988)],[15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5470893974907,0,39335272171813,[(5, 4464904212)],[21,23,31,63,95,127,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5469405673503,0,39329318966197,[(21, 5953205616),(7, 5953205616)],[23,31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,6851165502250,0,46238118109932,[(23, -6908799143735),(15, 7441507020)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1609419295537,0,14787640869654,[(15, 26216172540585)],[47,63,111,127,191,255,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,1607930994133,0,14778711061230,[(47, 8929808424),(31, 31459407048702)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,10369894700337,0,74076154676383,[(15, -17586204483415)],[79,95,111,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,10368406398933,0,79308971074672,[(79, 8929808424),(31, -21103445380098)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5126660192220,0,42616747627681,[(79, 31459407048702),(47, -21103445380098)],[111,127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,5125171890816,0,42606329517853,[(111, 10418109828),(95, 36702641556819),(63, -24620686276781)],[127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨17,5246211110925,0,40246671878774,[(31, 9629726347950)],[159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,2976602808,0,3544030321955,[(159, 36702641556819),(63, 11234680739275)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,8763452007608,0,73627833560355,[(159, -24620686276781),(95, 11234680739275)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,3520217499491,0,31681957495419,[(223, 41945876064936),(191, -28137927173464),(127, 12839635130600)],[255,511]⟩] (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨21,6848188899442,0,56390465586861,[(95, 24641522496437)],[351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,1604954391325,0,14444589521925,[(351, 41945876064936),(127, 28161739995928)],[383,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨23,5243234508117,0,47189110573053,[(351, 12839635130600),(223, 28161739995928)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(479, 47189110573053),(383, 14444589521925),(255, 31681957495419)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(24, 173, 248256089925063),(23, 37, -1419292317632239),(22, 52, -761175687113911),(21, 14, -710981994122315),(20, 84, -2729676081287044),(19, 23, -1535785235244668),(18, 23, -291797727763068),(17, 9, -415521280031056),(16, 38, -1707582077745964),(15, 10, -456984571599110),(14, 14, -1055963309072433),(13, 5, -363888132531065),(12, 14, -363885752093233),(11, 5, -144876247411065),(10, 9, -502188817162606),(9, 4, -198633718008776),(8, 1, -49664382707810),(7, 5, -275957110113990),(6, 2, -99328765415620),(5, 3, -148993148123430),(4, 1, -49668847612022),(3, 2, -99337695224044),(2, 1, -49671824214830),(1, 1, -49671824214830),(0, 1, -49673312516234)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,28,[]⟩,⟨5,22,[]⟩,⟨7,15,[]⟩,⟨11,14,[]⟩]
def batchB004 : List Choice := [⟨15,13,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,16,[]⟩,⟨63,6,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R09294

namespace NOTTKernel.R09294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09294

namespace NOTTKernel.R09294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09294

namespace NOTTKernel.R09294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09294

namespace NOTTKernel.R09294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09294

namespace NOTTKernel.R09294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09294

namespace NOTTKernel.R09294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R09294

namespace NOTTKernel.R09294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,31,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09294
