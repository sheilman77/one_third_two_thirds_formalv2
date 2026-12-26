import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,79],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043226987217,[],[[254679740226700000,4,5,6],[2359607793200000000000,5,6,7],[2546797402267000,12,4,6],[127339870113350000000,25,7,20,173],[54033734020000000,1,0],[54033734020000000,1,1],[54033734020000000,1,2],[54033734020000000,1,3],[54033734020000000,1,4],[54033734020000000,1,5],[54033734020000000,1,6],[54033734020000000,1,7]]⟩
def wire : List Int := (([8,1,-17817298439864,22,0,0,0,2590024389481,0,0,1,1,1,2584621016079,0,1,0,5403373402,2,1,1,2584621016079,0,1,0,5403373402,3,2,1,2579217642677,0,2,2,10806746804,1,10806746804,5,2,1,2579217642677,0,1,1,10806746804,7,3,1,2573814269275] ++ [0,2,5,16210120206,3,16210120206,11,3,1,2759221120161,0,1,3,-540010432452,15,4,1,5298832390845,0,2,11,-10158445082736,7,-10900072486280,21,3,1,27016867008,0,1,5,7656602327007,23,4,1,21613493606,0,2,21,21613493608,7,10208803102676,31,5,1,2746631615176,0,2]) ++ ([23,-13625090607850,15,12761003878345,43,4,1,21613493607,0,1,11,10950430506216,47,5,1,2561224764291,0,2,43,-12698056353420,15,13688038132770,63,6,1,9023988622,0,2,47,15313204654014,31,16425645759324,79,5,1,5482401384692,0,1,15,-917844969235,95,6,1,2930200609023,0,2,79,15313204654014] ++ ([31,-1101413963082,111,6,1,2744793758138,0,2,79,16425645759324,47,-1101413963082,127,7,1,192592982469,0,3,111,17865405429683,95,19163253385878,63,-1284982956929,207,6,1,5289808402223,0,1,79,1155557894814,223,7,1,2737607626554,0,2,207,17865405429683,95,1348150877283,239,7,1,2552200775669,0,2] ++ [207,19163253385878,111,1348150877283,255,8,1,0,0,3,239,20417606205352,223,21900861012432,127,1540743859752])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,207,223,239,255],22,255,-17817298439864,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2590024389481,0,10750741995118,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,207,223,239,255]⟩] [⟨1,2584621016079,0,10745338621716,[(0, 5403373402)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2584621016079,0,13292136023983,[(0, 5403373402)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,2579217642677,0,13281329277179,[(2, 10806746804),(1, 10806746804)],[3,7,11,15,23,31,43,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2579217642677,0,10734531874912,[(1, 10806746804)],[5,7,15,21,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2573814269275,0,13265119156973,[(5, 16210120206),(3, 16210120206)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2759221120161,0,13821339709633,[(3, -540010432452)],[11,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5298832390845,0,29257003689607,[(11, -10158445082736),(7, -10900072486280)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,27016867008,0,3077929547905,[(5, 7656602327007)],[21,23,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,21613493606,0,3056316054297,[(21, 21613493608),(7, 10208803102676)],[23,31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,2746631615176,0,16681406662147,[(23, -13625090607850),(15, 12761003878345)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,21613493607,0,2870909203417,[(11, 10950430506216)],[43,47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2561224764291,0,15568965556837,[(43, -12698056353420),(15, 13688038132770)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,9023988622,0,255760902823,[(47, 15313204654014),(31, 16425645759324)],[63,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,5482401384692,0,35831795048759,[(15, -917844969235)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,2930200609023,0,20703997245630,[(79, 15313204654014),(31, -1101413963082)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,2744793758138,0,19406149289435,[(79, 16425645759324),(47, -1101413963082)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,192592982469,0,1540743859752,[(111, 17865405429683),(95, 19163253385878),(63, -1284982956929)],[127,255]⟩]) (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨18,5289808402223,0,39580859591230,[(79, 1155557894814)],[207,223,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2737607626554,0,21900861012432,[(207, 17865405429683),(95, 1348150877283)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,2552200775669,0,20417606205352,[(207, 19163253385878),(111, 1348150877283)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 20417606205352),(223, 21900861012432),(127, 1540743859752)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(21, 78, 328921165755295),(20, 17, -217887329421890),(19, 19, -281254483195281),(18, 5, -141865375098993),(17, 42, 136071535690),(16, 12, -188016031779683),(15, 14, -247590247526665),(14, 5, -147643164573063),(13, 16, -26368334405586),(12, 7, -114791198261666),(11, 2, -14781336491788),(10, 9, -166600380555934),(9, 4, -32851097789371),(8, 1, -10144485992651),(7, 5, -143053939726888),(6, 2, -36682197504220),(5, 3, -53354634598356),(4, 1, -17801088319658),(3, 2, -35602176639316),(2, 1, -17811895066462),(1, 1, -17811895066462),(0, 1, -17817298439864)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,24,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,12,[]⟩,⟨7,2,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,16,[11,12,13]⟩,⟨23,7,[3,4]⟩,⟨31,2,[]⟩,⟨43,5,[]⟩,⟨47,2,[]⟩]
def batchB012 : List Choice := [⟨63,6,[1,2,3]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R07009

namespace NOTTKernel.R07009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07009

namespace NOTTKernel.R07009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07009

namespace NOTTKernel.R07009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07009

namespace NOTTKernel.R07009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07009

namespace NOTTKernel.R07009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07009

namespace NOTTKernel.R07009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R07009

namespace NOTTKernel.R07009
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,79],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07009
