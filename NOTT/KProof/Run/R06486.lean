import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06486
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002290565055,[],[[562386567738900000,0,1,2],[257695390567000000,0,3,4],[105367318598400000,0,5,6],[18637680773900000,2,5,6],[372753615478000000,27,8688],[2863206320000000,1,0],[2863206320000000,1,1],[2863206320000000,1,2],[2863206320000000,1,3],[2863206320000000,1,4],[2863206320000000,1,5],[2863206320000000,1,6],[2863206320000000,1,7]]⟩
def wire : List Int := (([8,6,-6092379679006,17,0,0,0,375044180534,-2236521692868,0,1,1,0,374757859902,-2236521692868,1,0,286320632,2,1,1,374757859902,0,1,0,286320632,3,2,1,374471539270,0,2,2,572641264,1,572641264,5,2,1,374471539270,-2236521692868,1,1,5624438318653,7,3,1,374185218638] ++ [0,2,5,858961896,3,858961896,9,2,1,374471539270,-2236521692868,1,1,572641264,11,3,1,374185218638,0,2,9,858961896,3,858961896,13,3,1,374185218638,-2236521692868,2,9,5624724639285,5,858961896,15,4,1,373898898006,0,3,13,1145282528,11,1145282528,7,1145282528,23,4]) ++ ([1,373898898006,0,1,7,2578099188198,31,5,1,373612577374,0,2,23,1431603160,15,1431603160,55,5,1,858961896,0,1,23,1865199680550,63,6,1,572641264,0,2,55,1717923792,31,2238239616660,95,6,1,746079872220,0,1,31,-1181130583092,127,7,1,373039936110,0,2] ++ [95,2611279552770,63,-2607271063922,255,8,1,0,0,1,127,2984319488880]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,255],17,255,-6092379679006,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,375044180534,-2236521692868,2619582851098,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,255]⟩] (HAppend.hAppend [⟨1,374757859902,-2236521692868,2619296530466,[(0, 286320632)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,255]⟩] [⟨2,374757859902,0,2619296530466,[(0, 286320632)],[2,3,7,11,15,23,31,55,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,374471539270,0,2618723889202,[(2, 572641264),(1, 572641264)],[3,7,11,15,23,31,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,374471539270,-2236521692868,2618723889202,[(1, 5624438318653)],[5,7,13,15,23,31,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,374185218638,0,2617864927306,[(5, 858961896),(3, 858961896)],[7,15,23,31,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,374471539270,-2236521692868,2618723889202,[(1, 572641264)],[9,11,13,15,31,63,95,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,374185218638,0,2617864927306,[(9, 858961896),(3, 858961896)],[11,15,31,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,374185218638,-2236521692868,2617864927306,[(9, 5624724639285),(5, 858961896)],[13,15,31,63,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,373898898006,0,2616719644778,[(13, 1145282528),(11, 1145282528),(7, 1145282528)],[15,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,373898898006,0,2243966029300,[(7, 2578099188198)],[23,31,55,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,373612577374,0,2615288041618,[(23, 1431603160),(15, 1431603160)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,858961896,0,378766348750,[(23, 1865199680550)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,572641264,0,377048424958,[(55, 1717923792),(31, 2238239616660)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,746079872220,0,5595599041650,[(31, -1181130583092)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,373039936110,0,2984319488880,[(95, 2611279552770),(63, -2607271063922)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,0,0,[(127, 2984319488880)],[255]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127]⟩
def initial : Sparse.Cells := [(16, 25, 5660179289737),(15, 25, -68947807932263),(14, 11, -49735045552232),(13, 14, -11435042565593),(12, 3, 681777017991),(11, 11, -36742609138220),(10, 3, -4913822023659),(9, 8, -31844534749321),(8, 2, -5406635541386),(7, 3, -18271985265642),(6, 1, -8328042409978),(5, 3, -12648119588253),(4, 1, -2704176732589),(3, 2, -12183041434220),(2, 1, -6092093358374),(1, 1, -8328615051242),(0, 1, -8328901371874)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,147,[]⟩]
def batchB001 : List Choice := [⟨3,65,[]⟩,⟨5,6,[]⟩,⟨7,9,[]⟩]
def batchB004 : List Choice := [⟨9,55,[]⟩,⟨11,24,[]⟩,⟨13,13,[]⟩]
def batchB007 : List Choice := [⟨15,8,[]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 batchB007))⟩
end NOTTKernel.R06486

namespace NOTTKernel.R06486
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06486

namespace NOTTKernel.R06486
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06486

namespace NOTTKernel.R06486
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06486

namespace NOTTKernel.R06486
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 12, 952090243235826481563424814115140177316680341432955335857382719145269656820999812362963509437114782051592025259747434123988570928807696756616185224962128295640097102304473346063302480898898614207151361175315249102152903068895363874150439314840543976779158289587663408847509140135280306997958900837554633836821668428863336566982897297115310577363103405004732835569794022702188481722419157809991675920)] 9 19505869271979781353967196162)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 6, 7496593590000378587240638002446741407270176106943182612448382853519317111566996849857644002022650920322921849703054714330034428928722587637310528425967170448242935127355957150091267571688278623970414608)] 3 264304655),(Sparse.frame 126 [(2251799813685248, 11, 151121027482538551519735424962855571712584633921954065064598173617579538124096568921607770614550981236970501540956748414340992782193730514688863674714864304342607007078558924521354653340687172644557047659152222211777168039521025635089879024477816988319832401560841101280875310047972327768742985092049184368930035051378230725658463010146636072719437683866412235279088619536)] 4 541396629527),(Sparse.frame 127 [(1125899906842624, 12, 952090243235826481563424814115140177316680341432955335857382719145269656820999812362963509437114782051592025259747434123988570928807696756616185224962128295640097102304473346063302480898898614207151361175315249102152903068895363874150439314840543976779158289587663408847509140135280306997958900837554633836821668428863336566982897297115310577363103405004732835569794022702188481722419157809991675920)] 7 4650561635966248835079)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 147 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 51 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06486

namespace NOTTKernel.R06486
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06486

namespace NOTTKernel.R06486
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06486

namespace NOTTKernel.R06486
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06486

namespace NOTTKernel.R06486
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06486

namespace NOTTKernel.R06486
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 passB007))
end NOTTKernel.R06486

namespace NOTTKernel.R06486
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06486
