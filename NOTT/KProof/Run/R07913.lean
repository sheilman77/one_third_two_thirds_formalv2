import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002107842135,[],[[823529411764700000,0,4,5],[88235294117600000,0,6,7],[44117647058800000000,25,7,20,173],[2634802670000000,1,0],[2634802670000000,1,1],[2634802670000000,1,2],[2634802670000000,1,3],[2634802670000000,1,4],[2634802670000000,1,5],[2634802670000000,1,6],[2634802670000000,1,7]]⟩
def wire : List Int := (([8,1,-10687263729621,16,0,0,0,884460783312,0,0,1,1,1,884197303045,0,1,0,263480267,2,1,1,884197303045,0,1,0,263480267,3,2,1,883933822778,0,2,2,526960534,1,526960534,5,2,1,883933822778,0,1,1,526960534,7,3,1,883670342511] ++ [0,2,5,790440801,3,790440801,15,4,1,883406862244,0,1,7,1053921068,31,5,1,883143381977,0,1,15,1317401335,47,5,1,883143381977,0,1,15,8236611518982,63,6,1,882879901710,0,2,47,1580881602,31,1580881602,79,5,1,883143381977,0,1,15,1317401335]) ++ ([95,6,1,882879901710,0,2,79,1580881602,31,1580881602,111,6,1,882879901710,0,2,79,8236874999249,47,1580881602,127,7,1,882616421443,0,3,111,1844361869,95,1844361869,63,1844361869,191,7,1,263480267,0,1,63,7060667891277,255,8,1,0,0,2,191,2107842136] ++ [127,7060931371544]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255],16,255,-10687263729621,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,884460783312,0,7068308819020,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨1,884197303045,0,7068045338753,[(0, 263480267)],[1,3,5,7,15,31,47,63,79,95,111,127,191,255]⟩] [⟨2,884197303045,0,7068045338753,[(0, 263480267)],[2,3,7,15,31,47,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,883933822778,0,7067518378219,[(2, 526960534),(1, 526960534)],[3,7,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,883933822778,0,7067518378219,[(1, 526960534)],[5,7,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,883670342511,0,7066727937418,[(5, 790440801),(3, 790440801)],[7,15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,883406862244,0,7065674016350,[(7, 1053921068)],[15,31,47,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,883143381977,0,7064356615015,[(15, 1317401335)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,883143381977,0,7064356615015,[(15, 8236611518982)],[47,63,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,882879901710,0,7062775733413,[(47, 1580881602),(31, 1580881602)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,883143381977,0,7064356615015,[(15, 1317401335)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,882879901710,0,7062775733413,[(79, 1580881602),(31, 1580881602)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,882879901710,0,7062775733413,[(79, 8236874999249),(47, 1580881602)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,882616421443,0,7060931371544,[(111, 1844361869),(95, 1844361869),(63, 1844361869)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,263480267,0,2107842136,[(63, 7060667891277)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,0,0,0,[(191, 2107842136),(127, 7060931371544)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,47,63,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(15, 24, 11968611557340),(14, 6, 2979505836519),(13, 18, -118120306019787),(12, 6, -14678619158202),(11, 6, -64090383864084),(10, 3, -32049934576848),(9, 6, -39384501511143),(8, 3, -7344052223907),(7, 3, -32049934576848),(6, 3, -32053886780853),(5, 3, -32057048544057),(4, 1, -10686473288820),(3, 2, -21372946577640),(2, 1, -10687000249354),(1, 1, -10687000249354),(0, 1, -10687263729621)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,37,[]⟩,⟨2,29,[]⟩,⟨3,21,[]⟩]
def batchB003 : List Choice := [⟨5,21,[]⟩,⟨7,14,[]⟩,⟨15,8,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R07913

namespace NOTTKernel.R07913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07913

namespace NOTTKernel.R07913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07913

namespace NOTTKernel.R07913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07913

namespace NOTTKernel.R07913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07913

namespace NOTTKernel.R07913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07913

namespace NOTTKernel.R07913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R07913

namespace NOTTKernel.R07913
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07913
