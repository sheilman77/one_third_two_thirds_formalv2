import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07945
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,63,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053007944490,[],[[47659939200680000,7,7,8],[45301253158400000,26,6,5000,37427],[250374990707000000000,26,8,20,177],[58897716100000000,1,0],[58897716100000000,1,1],[58897716100000000,1,2],[58897716100000000,1,3],[58897716100000000,1,4],[58897716100000000,1,5],[58897716100000000,1,6],[58897716100000000,1,7],[58897716100000000,1,8]]⟩
def wire : List Int := (([9,1,-42775689952537,22,0,0,0,5287014024421,0,0,1,1,1,5281124252811,0,1,0,5889771610,2,1,1,5281124252811,0,1,0,5889771610,3,2,1,5275234481201,0,2,2,11779543220,1,11779543220,5,2,1,5275234481201,0,1,1,11779543220,7,3,1,5269344709591] ++ [0,2,5,17669314830,3,17669314830,15,4,1,6448042726814,0,1,7,-4714792068892,31,5,1,6442152955204,0,1,15,29448858050,47,5,1,6442152955204,0,1,15,29448858050,63,6,1,6436263183594,0,2,47,35338629660,31,35338629660,95,6,1,6209756917802,0,1,31,1394376224412]) ++ ([127,7,1,6203867146192,0,2,95,41228401270,63,1626772261814,191,7,1,479791703084,0,1,63,41695300363570,255,8,1,247395665682,0,2,191,1859168299216,127,47651771844080,271,5,1,6200647061132,0,1,15,1236978328410,287,6,1,6194757289522,0,2,271,35338629660,31,1484373994092,303,6] ++ ([1,6194757289522,0,2,271,35338629660,47,1484373994092,319,7,1,6188867517912,0,3,303,41228401270,287,41228401270,63,1731769659774,351,7,1,5962361252120,0,2,287,1626772261814,95,1731769659774,383,8,1,5956471480510,0,3,351,47118172880,319,1859168299216,127,1979165325456,447,8,1,232396037402,0,2] ++ [319,47651771844080,191,1979165325456,511,9,1,0,0,3,447,2091564336618,383,53608243324590,255,2226560991138])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511],22,511,-42775689952537,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5287014024421,0,41151364074122,[],[0,1,2,3,5,7,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] [⟨1,5281124252811,0,41145474302512,[(0, 5889771610)],[1,3,5,7,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,5281124252811,0,41145474302512,[(0, 5889771610)],[2,3,7,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,5275234481201,0,41133694759292,[(2, 11779543220),(1, 11779543220)],[3,7,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5275234481201,0,41133694759292,[(1, 11779543220)],[5,7,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5269344709591,0,41116025444462,[(5, 17669314830),(3, 17669314830)],[7,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6448042726814,0,45830817513354,[(7, -4714792068892)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6442152955204,0,45801368655304,[(15, 29448858050)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,6442152955204,0,45801368655304,[(15, 29448858050)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6436263183594,0,45766030025644,[(47, 35338629660),(31, 35338629660)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,6209756917802,0,49919561236488,[(31, 1394376224412)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,6203867146192,0,49878332835218,[(95, 41228401270),(63, 1626772261814)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,479791703084,0,4070729662074,[(63, 41695300363570)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨13,247395665682,0,2226560991138,[(191, 1859168299216),(127, 47651771844080)],[255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,6200647061132,0,49819903211628,[(15, 1236978328410)],[271,287,303,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,6194757289522,0,49784564581968,[(271, 35338629660),(31, 1484373994092)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,6194757289522,0,49784564581968,[(271, 35338629660),(47, 1484373994092)],[303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,6188867517912,0,49743336180698,[(303, 41228401270),(287, 41228401270),(63, 1731769659774)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,5962361252120,0,53655361497470,[(287, 1626772261814),(95, 1731769659774)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5956471480510,0,53608243324590,[(351, 47118172880),(319, 1859168299216),(127, 1979165325456)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,232396037402,0,2091564336618,[(319, 47651771844080),(191, 1979165325456)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 2091564336618),(383, 53608243324590),(255, 2226560991138)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(21, 75, 429464161120671),(20, 24, 9234893412816),(19, 36, -1586562302494788),(18, 9, -399510453297693),(17, 18, -826201658490426),(16, 6, -276372440919978),(15, 6, -276372440919978),(14, 3, -138654495190077),(13, 15, -6701148428499),(12, 6, -34170333242934),(11, 9, -412551771577581),(10, 3, -138093954927921),(9, 6, -284342135424354),(8, 3, -142277083601157),(7, 3, -142277083601157),(6, 3, -142365430175307),(5, 3, -128221053968631),(4, 1, -42758020637707),(3, 2, -85516041275414),(2, 1, -42769800180927),(1, 1, -42769800180927),(0, 1, -42775689952537)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07945

namespace NOTTKernel.R07945
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07945

namespace NOTTKernel.R07945
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07945

namespace NOTTKernel.R07945
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07945

namespace NOTTKernel.R07945
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07945

namespace NOTTKernel.R07945
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07945

namespace NOTTKernel.R07945
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,63,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07945
