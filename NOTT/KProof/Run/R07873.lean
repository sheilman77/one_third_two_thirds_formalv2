import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,3,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004672985934,[],[[447426512481500000,0,4,5],[477810723623000000,0,5,6],[3738138194780000,7,0,1],[18690690973900000000,25,6,20,157],[6675694190000000,1,0],[6675694190000000,1,1],[6675694190000000,1,2],[6675694190000000,1,3],[6675694190000000,1,4],[6675694190000000,1,5],[6675694190000000,1,6]]⟩
def wire : List Int := (([7,1,-5922466280430,16,0,0,0,471398230242,0,0,1,1,1,4005416514,0,1,0,467392813728,2,1,1,844544480301,0,1,0,-373146250059,3,2,1,377151666573,0,2,2,934785627456,1,-746292500118,5,2,1,3337847095,0,1,1,1335138838,7,3,1,376484097154] ++ [0,2,5,-1119438750177,3,2002708257,15,4,1,375816527735,0,1,7,2670277676,31,5,1,375148958316,0,1,15,3337847095,35,3,1,376484097154,0,1,3,4476267833072,39,4,1,375816527735,0,2,35,2670277676,7,4476935402491,47,5,1,375148958316,0,2,39,3337847095]) ++ ([15,4477602971910,63,6,1,374481388897,0,2,47,4005416514,31,4005416514,79,5,1,1335138838,0,1,15,6650514180715,95,6,1,667569419,0,2,79,4005416514,31,7024995569612,111,6,1,667569419,0,2,79,4478270541329,47,2246888333382,127,7,1,0,0,3,111,4672985933] ++ [95,4672985933,63,2621369722279]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,35,39,47,63,79,95,111,127],16,127,-5922466280430,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,471398230242,0,1980672465953,[],[0,1,2,3,5,7,15,31,35,39,47,63,79,95,111,127]⟩] (HAppend.hAppend [⟨1,4005416514,0,1513279652225,[(0, 467392813728)],[1,3,5,7,15,31,35,39,47,63,79,95,111,127]⟩] [⟨2,844544480301,0,3568171599277,[(0, -373146250059)],[2,3,7,15,31,35,39,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,377151666573,0,2633385971821,[(2, 934785627456),(1, -746292500118)],[3,7,15,31,35,39,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3337847095,0,1511944513387,[(1, 1335138838)],[5,7,15,31,39,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,376484097154,0,2631383263564,[(5, -1119438750177),(3, 2002708257)],[7,15,31,39,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,375816527735,0,2628712985888,[(7, 2670277676)],[15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,375148958316,0,2625375138793,[(15, 3337847095)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,376484097154,0,2257569444086,[(3, 4476267833072)],[35,39,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,375816527735,0,2254899166410,[(35, 2670277676),(7, 4476935402491)],[39,47,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,375148958316,0,2251561319315,[(39, 3337847095),(15, 4477602971910)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,374481388897,0,2621369722279,[(47, 4005416514),(31, 4005416514)],[63,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1335138838,0,8678402447,[(15, 6650514180715)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,667569419,0,4672985933,[(79, 4005416514),(31, 7024995569612)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,667569419,0,4672985933,[(79, 4478270541329),(47, 2246888333382)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,0,0,0,[(111, 4672985933),(95, 4672985933),(63, 2621369722279)],[127]⟩])))))).toArray,[1,2,3,5,7,15,31,35,39,47,63,79,95,111]⟩
def initial : Sparse.Cells := [(15, 28, 24927724871635),(14, 11, 21259376615425),(13, 6, 4801851645104),(12, 3, 1828188843793),(11, 11, -30048011094824),(10, 8, -11978730519411),(9, 5, -7304874972264),(8, 2, -2609657203709),(7, 3, -18113340157067),(6, 3, -18123353698352),(5, 3, -18131364531380),(4, 1, -5453738327864),(3, 2, -11562192869853),(2, 1, -6295612530489),(1, 1, -5455073466702),(0, 1, -5922466280430)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [110,111]
def batchB000 : List Choice := [⟨1,114,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,50,[47]⟩,⟨3,30,[27]⟩]
def batchB003 : List Choice := [⟨5,31,[27]⟩,⟨7,16,[13]⟩,⟨15,8,[4]⟩,⟨31,8,[1,5,7]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R07873

namespace NOTTKernel.R07873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07873

namespace NOTTKernel.R07873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07873

namespace NOTTKernel.R07873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07873

namespace NOTTKernel.R07873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 14, 45584290027930512284126553620422619080323404746017942558072432662720635841289926438774993698928962539040187168637400420258769222001928673338735642110323912007795427274641490058380114671931480786440807097518305656851524794180152331511145573770024983907947285537904226510525580087847300164025581440787068338447433910562686842563733166616310028912570980410229175577654144615607842509439349097890364189560346372631087147449846924616413949951485897913197602250767)] 6 1117156650529069057)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 4, 4966624850926356640343932171644765179814870550595931794279913672221092351846608849480916535455242981273097068130788301652745949199)] 1 63),(Sparse.frame 127 [(562949953421312, 14, 45584290027930512284126553620422619080323404746017942558072432662720635841289926438774993698928962539040187168637400420258769222001928673338735642110323912007795427274641490058380114671931480786440807097518305656851524794180152331511145573770024983907947285537904226510525580087847300164025581440787068338447433910562686842563733166616310028912570980410229175577654144615607842509439349097890364189560346372631087147449846924616413949951485897913197602250767)] 3 130054151)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 114 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 18 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07873

namespace NOTTKernel.R07873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07873

namespace NOTTKernel.R07873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07873

namespace NOTTKernel.R07873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07873

namespace NOTTKernel.R07873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R07873

namespace NOTTKernel.R07873
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,3,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07873
