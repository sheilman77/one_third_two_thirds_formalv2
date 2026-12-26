import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,95,255],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002079066267,[],[[741497356345700000,0,1,2],[212893067432200000,0,5,6],[456095762221000000,27,9418],[2310073630000000,1,0],[2310073630000000,1,1],[2310073630000000,1,2],[2310073630000000,1,3],[2310073630000000,1,4],[2310073630000000,1,5],[2310073630000000,1,6],[2310073630000000,1,7],[2310073630000000,1,8]]⟩
def wire : List Int := (([9,6,-7493533604205,21,0,0,0,458174828488,-2736574573326,0,1,1,0,457943821125,-2736574573326,1,0,231007363,2,1,1,457943821125,0,1,0,231007363,3,2,1,457712813762,0,2,2,462014726,1,462014726,5,2,1,457712813762,-2736574573326,1,1,7415435578183,7,3,1,457481806399] ++ [0,2,5,693022089,3,693022089,9,2,1,457712813762,-2736574573326,1,1,462014726,11,3,1,457481806399,0,2,9,693022089,3,693022089,13,3,1,457481806399,-2736574573326,2,9,7415666585546,5,693022089,15,4,1,457250799036,0,3,13,924029452,11,924029452,7,924029452,23,4]) ++ ([1,457250799036,0,1,7,924029452,31,5,1,457019791673,0,2,23,1155036815,15,1155036815,39,4,1,457250799036,0,1,7,924029452,47,5,1,457019791673,0,2,39,1155036815,15,1155036815,55,5,1,457019791673,0,2,39,1155036815,23,1155036815,63,6,1,456788784310] ++ ([0,3,55,1386044178,47,1386044178,31,1386044178,95,6,1,456788784310,0,1,31,2130316718500,127,7,1,456557776947,0,2,95,1617051541,63,1617051541,223,7,1,456557776947,0,1,95,1617051541,255,8,1,456326769584,0,2,223,1848058904,127,1848058904,511,9,1,0] ++ [0,1,255,4106940926256])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,511],21,511,-7493533604205,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,458174828488,-2736574573326,4115257191324,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,511]⟩] [⟨1,457943821125,-2736574573326,4115026183961,[(0, 231007363)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,511]⟩]) (HAppend.hAppend [⟨2,457943821125,0,4115026183961,[(0, 231007363)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255,511]⟩] [⟨3,457712813762,0,4114564169235,[(2, 462014726),(1, 462014726)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,457712813762,-2736574573326,4114564169235,[(1, 7415435578183)],[5,7,13,15,23,31,39,47,55,63,95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,457481806399,0,4113871147146,[(5, 693022089),(3, 693022089)],[7,15,23,31,39,47,55,63,95,127,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,457712813762,-2736574573326,4114564169235,[(1, 462014726)],[9,11,13,15,31,47,63,95,127,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,457481806399,0,4113871147146,[(9, 693022089),(3, 693022089)],[11,15,31,47,63,95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,457481806399,-2736574573326,4113871147146,[(9, 7415666585546),(5, 693022089)],[13,15,31,47,63,95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,457250799036,0,4112947117694,[(13, 924029452),(11, 924029452),(7, 924029452)],[15,31,47,63,95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,457250799036,0,4112947117694,[(7, 924029452)],[23,31,55,63,95,127,223,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,457019791673,0,4111792080879,[(23, 1155036815),(15, 1155036815)],[31,63,95,127,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,457250799036,0,4112947117694,[(7, 924029452)],[39,47,55,63,127,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,457019791673,0,4111792080879,[(39, 1155036815),(15, 1155036815)],[47,63,127,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,457019791673,0,4111792080879,[(39, 1155036815),(23, 1155036815)],[55,63,127,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,456788784310,0,4110406036701,[(55, 1386044178),(47, 1386044178),(31, 1386044178)],[63,127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,456788784310,0,4110406036701,[(31, 2130316718500)],[95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,456557776947,0,4108788985160,[(95, 1617051541),(63, 1617051541)],[127,255,511]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,456557776947,0,4108788985160,[(95, 1617051541)],[223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,456326769584,0,4106940926256,[(223, 1848058904),(127, 1848058904)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨20,0,0,0,[(255, 4106940926256)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255]⟩
def initial : Sparse.Cells := [(20, 50, 11392178333260),(19, 50, -193954867979540),(18, 11, -29279587707081),(17, 39, -164767683217659),(16, 11, -29297375274032),(15, 28, -135533372953726),(14, 6, -30110463835646),(13, 11, -52730859177532),(12, 3, -15058697028268),(11, 11, -52730859177532),(10, 3, -15058697028268),(9, 8, -37684867554229),(8, 2, -5627497139792),(7, 3, -22476442680081),(6, 1, -10229415155442),(5, 3, -15061469116624),(4, 1, -2814441591985),(3, 2, -14985681164232),(2, 1, -7493302596842),(1, 1, -10229877170168),(0, 1, -10230108177531)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,121,[]⟩]
def batchB001 : List Choice := [⟨3,39,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩,⟨9,17,[]⟩,⟨11,9,[]⟩,⟨13,5,[]⟩]
def batchB007 : List Choice := [⟨15,4,[]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩,⟨39,5,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB007))⟩
end NOTTKernel.R06263

namespace NOTTKernel.R06263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06263

namespace NOTTKernel.R06263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06263

namespace NOTTKernel.R06263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06263

namespace NOTTKernel.R06263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 16, 245441780356323424780841806918953706588398817944568266493684535853099883055582847605675824459080405563422889282304112959950265469730013955796190863056874552032295688507798087613020214064470762782833523828815759641155927456858986760727845743840978917881689116100920358491464422172099448508678094797653568623675719098010770874069853742014005568179518763376494148719464116551732387505651765807858643796819307700373802742848250477094750143570545821600538242117355169354742119980706301322623358952414479359414907361480504753262667378570849336490589261660180)] 13 691706404716096556894503582570278815799298)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(9007199254740992, 13, 44832061364639342777994913838237553372092585625563335553299142465104154182229635897501693053886394369233662494914144095036813283861441850116127984442110204513169165568884117819065515634230020972591173688563180474631382175737511171891486682769162501461207389447129811174706474592306233105378779794592738745949834554777544763818616369327813466060234856368845639537058410680745059384303171443348756644110231801299370453085600281011992258691241028181851693076)] 1 63),(Sparse.frame 127 [(4503599627370496, 16, 245441780356323424780841806918953706588398817944568266493684535853099883055582847605675824459080405563422889282304112959950265469730013955796190863056874552032295688507798087613020214064470762782833523828815759641155927456858986760727845743840978917881689116100920358491464422172099448508678094797653568623675719098010770874069853742014005568179518763376494148719464116551732387505651765807858643796819307700373802742848250477094750143570545821600538242117355169354742119980706301322623358952414479359414907361480504753262667378570849336490589261660180)] 10 80525223714776401977811891419147)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 121 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 25 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06263

namespace NOTTKernel.R06263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06263

namespace NOTTKernel.R06263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06263

namespace NOTTKernel.R06263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06263

namespace NOTTKernel.R06263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB007))
end NOTTKernel.R06263

namespace NOTTKernel.R06263
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,95,255],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06263
