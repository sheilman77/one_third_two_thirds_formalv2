import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11088
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,7,15,15,31,31],0)
def packet : Insertion.Rows.Replay.Packet := ⟨20407157722056000000000,204124301949109447884061944,[1,1,1,1,1,1,1,2,1,3,1,3,2,8],[[6408116387371510880769052800000,0,5,6],[120711757387266461066384160000,7,6,7],[4029335668584088287146952000000000,10,0],[12429153376903200000,24,7,1214711769170000,9492800247880647],[65905910712318802230000000000,1,0],[65905910712318802230000000000,1,1],[65905910712318802230000000000,1,2],[65905910712318802230000000000,1,3],[65905910712318802230000000000,1,4],[65905910712318802230000000000,1,5],[65905910712318802230000000000,1,6],[65905910712318802230000000000,1,7],[1,33,0,1,4029335668584088287146952000000000],[1,34,0,1,108792063051770383752967704000000000],[1,33,1,1,4029335668584088287146952000000000],[1,34,1,0,4029335668584088287146952000000000],[1,33,3,1,4029335668584088287146952000000000],[1,34,3,0,4029335668584088287146952000000000],[1,33,7,1,4029335668584088287146952000000000],[1,34,7,0,4029335668584088287146952000000000],[1,33,15,1,4029335668584088287146952000000000],[1,34,15,0,4029335668584088287146952000000000],[1,33,31,1,4029335668584088287146952000000000],[1,34,31,0,4029335668584088287146952000000000],[1,33,47,1,4029335668584088287146952000000000],[1,34,47,0,4029335668584088287146952000000000],[1,33,63,1,8058671337168176574293904000000000],[1,34,63,0,4029335668584088287146952000000000],[1,33,95,1,4029335668584088287146952000000000],[1,34,95,0,4029335668584088287146952000000000],[1,33,127,1,12088007005752264861440856000000000],[1,34,127,0,4029335668584088287146952000000000],[1,33,159,1,4029335668584088287146952000000000],[1,34,159,0,4029335668584088287146952000000000],[1,33,191,1,12088007005752264861440856000000000],[1,34,191,0,4029335668584088287146952000000000],[1,33,223,1,8058671337168176574293904000000000],[1,34,223,0,4029335668584088287146952000000000],[1,33,255,1,32234685348672706297175616000000000],[1,34,255,0,4029335668584088287146952000000000]]⟩
def wire : List Int := ([8,0,-6647609206815,14,0,0,1,742414197148,-5331073760174,0,1,1,1,742091242273,197447176302,1,0,322954875,3,2,1,741768287398,197447176302,1,1,645909750,7,3,1,741445332523,197447176302,1,3,968864625,15,4,1,741122377648,197447176302,1,7,1291819500,31,5,1,887820912524,197447176302,1] ++ ([15,-733492674380,47,5,1,740799422773,197447176302,1,15,1614774375,63,6,1,887497957649,197447176302,2,47,-880191209256,31,1937729250,95,6,1,148959711713,197447176302,1,31,7573298954054,127,7,1,148636756838,197447176302,2,95,2260684125,63,5172028405677,159,6,1,739184155686,197447176302,1,31,891820541028,191,7] ++ [1,738861200811,197447176302,2,159,2260684125,63,1040457297866,223,7,1,322954875,197447176302,2,159,8312160154865,95,1040457297866,255,8,1,0,197447176302,3,223,2583639000,191,5910889606488,127,1189094054704]))
def view : Image := ⟨[0,1,3,7,15,31,47,63,95,127,159,191,223,255],14,255,-6647609206815,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,742414197148,-5331073760174,5485775574250,[],[0,1,3,7,15,31,47,63,95,127,159,191,223,255]⟩] (HAppend.hAppend [⟨1,742091242273,197447176302,5485452619375,[(0, 322954875)],[1,3,7,15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨2,741768287398,197447176302,5484806709625,[(1, 645909750)],[3,7,15,31,47,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨3,741445332523,197447176302,5483837845000,[(3, 968864625)],[7,15,31,47,63,95,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨4,741122377648,197447176302,5482546025500,[(7, 1291819500)],[15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨5,887820912524,197447176302,6363060189631,[(15, -733492674380)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨6,740799422773,197447176302,5480931251125,[(15, 1614774375)],[47,63,127,191,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,887497957649,197447176302,6361122460381,[(47, -880191209256),(31, 1937729250)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,148959711713,197447176302,1043040936866,[(31, 7573298954054)],[95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨9,148636756838,197447176302,1189094054704,[(95, 2260684125),(63, 5172028405677)],[127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,739184155686,197447176302,5913150290613,[(31, 891820541028)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,738861200811,197447176302,5910889606488,[(159, 2260684125),(63, 1040457297866)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,322954875,197447176302,2583639000,[(159, 8312160154865),(95, 1040457297866)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,0,197447176302,0,[(223, 2583639000),(191, 5910889606488),(127, 1189094054704)],[255]⟩])))))).toArray,[0,1,3,7,15,31,47,63,95,127,159,191,223]⟩
def initial : Sparse.Cells := [(13, 8, 2287774168161),(12, 2, 3456886635527),(11, 3, -18709425678795),(10, 1, -6288604615115),(9, 3, -3764805050147),(8, 1, 392873797911),(7, 2, -14503996343537),(6, 1, -6445317707388),(5, 1, -7180425156143),(4, 1, -6446932481763),(3, 1, -6448224301263),(2, 1, -6449193165888),(1, 1, -6449839075638),(0, 1, -11978682966989)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,62,[]⟩,⟨1,7,[]⟩,⟨3,6,[]⟩,⟨7,5,[]⟩,⟨15,4,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩]
def batchB009 : List Choice := [⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R11088

namespace NOTTKernel.R11088
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11088

namespace NOTTKernel.R11088
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11088

namespace NOTTKernel.R11088
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11088

namespace NOTTKernel.R11088
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11088

namespace NOTTKernel.R11088
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11088

namespace NOTTKernel.R11088
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R11088

namespace NOTTKernel.R11088
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,7,15,15,31,31],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11088
