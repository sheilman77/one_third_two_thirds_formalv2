import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003484847574,[],[[909090909090900000,0,5,6],[4545454545455000000,32,8,200,1849,9245,3],[3872052860000000,1,0],[3872052860000000,1,1],[3872052860000000,1,2],[3872052860000000,1,3],[3872052860000000,1,4],[3872052860000000,1,5],[3872052860000000,1,6],[3872052860000000,1,7],[3872052860000000,1,8]]⟩
def wire : List Int := ([9,7,-11460345458757,16,0,0,0,912575756665,0,0,1,1,0,912188551379,0,1,0,387205286,2,1,0,912188551379,0,1,0,387205286,3,2,1,911801346093,0,2,2,774410572,1,774410572,5,2,1,911801346093,0,1,1,774410572,7,3,1,911414140807] ++ ([0,2,5,1161615858,3,1161615858,15,4,1,911026935521,0,1,7,1548821144,31,5,1,910639730235,0,1,15,1936026430,63,6,1,910252524949,0,1,31,2323231716,95,6,1,910252524949,0,1,31,9093232322625,127,7,1,909865319663,0,2,95,2710437002,63,2710437002] ++ [191,7,1,909865319663,0,1,63,2710437002,255,8,1,909478114377,0,2,191,3097642288,127,3097642288,351,7,1,774410572,0,1,95,6366346800639,383,8,1,387205286,0,2,351,3097642288,127,7275824915016,511,9,1,0,0,2,383,3484847574,255,8185303029393]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,351,383,511],16,511,-11460345458757,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,912575756665,0,7290151510598,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend [⟨1,912188551379,0,7289764305312,[(0, 387205286)],[1,3,5,7,15,31,63,95,127,191,255,351,383,511]⟩] [⟨2,912188551379,0,7289764305312,[(0, 387205286)],[2,3,7,15,31,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,911801346093,0,7288989894740,[(2, 774410572),(1, 774410572)],[3,7,15,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,911801346093,0,7288989894740,[(1, 774410572)],[5,7,15,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,911414140807,0,7287828278882,[(5, 1161615858),(3, 1161615858)],[7,15,31,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,911026935521,0,7286279457738,[(7, 1548821144)],[15,31,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,910639730235,0,7284343431308,[(15, 1936026430)],[31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,910252524949,0,7282020199592,[(31, 2323231716)],[63,127,191,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨9,910252524949,0,6372929290501,[(31, 9093232322625)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,909865319663,0,7279309762590,[(95, 2710437002),(63, 2710437002)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,909865319663,0,8188400671681,[(63, 2710437002)],[191,255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,909478114377,0,8185303029393,[(191, 3097642288),(127, 3097642288)],[255,511]⟩] (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨13,774410572,0,6582489862,[(95, 6366346800639)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,387205286,0,3484847574,[(351, 3097642288),(127, 7275824915016)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(383, 3484847574),(255, 8185303029393)],[511]⟩])))))).toArray,[3,5,7,15,31,63,95,127,191,255,351,383]⟩
def initial : Sparse.Cells := [(15, 18, 12209236205865),(14, 9, 14255072656584),(13, 3, 12015125231391),(12, 9, -75744927343422),(11, 3, -34348511132247),(10, 6, -41424294991767),(9, 3, -7083915170526),(8, 3, -34356642443253),(7, 3, -34363612138401),(6, 3, -34369420217691),(5, 3, -34374066681123),(4, 1, -11459183842899),(3, 2, -22918367685798),(2, 1, -11459958253471),(1, 1, -11459958253471),(0, 1, -11460345458757)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,27,[]⟩,⟨5,27,[]⟩,⟨7,20,[]⟩,⟨15,13,[]⟩]
def batchB004 : List Choice := [⟨31,8,[]⟩,⟨63,7,[1]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10745

namespace NOTTKernel.R10745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10745

namespace NOTTKernel.R10745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10745

namespace NOTTKernel.R10745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10745

namespace NOTTKernel.R10745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10745

namespace NOTTKernel.R10745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10745

namespace NOTTKernel.R10745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10745

namespace NOTTKernel.R10745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10745
