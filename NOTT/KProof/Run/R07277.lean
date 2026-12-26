import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001207988334,[],[[895766717354400000,0,0,1],[75812255536000000,0,7,8],[2998591534450000,26,7,20000,163707],[11211922020350000000,26,8,20,177],[1342209260000000,1,0],[1342209260000000,1,1],[1342209260000000,1,2],[1342209260000000,1,3],[1342209260000000,1,4],[1342209260000000,1,5],[1342209260000000,1,6],[1342209260000000,1,7],[1342209260000000,1,8]]⟩
def wire : List Int := (([9,1,-5725242470273,19,0,0,0,285418259430,0,0,1,1,1,285284038504,0,1,0,134220926,2,1,1,285284038504,0,1,0,8957801394470,3,2,1,285149817578,0,2,2,268441852,1,268441852,5,2,1,285149817578,0,1,1,268441852,7,3,1,285015596652] ++ [0,2,5,402662778,3,402662778,11,3,1,285015596652,0,1,3,402662778,15,4,1,284881375726,0,2,11,536883704,7,536883704,21,3,1,285015596652,0,1,5,402662778,23,4,1,284881375726,0,2,21,536883704,7,536883704,31,5,1,284747154800,0,2]) ++ ([23,671104630,15,671104630,47,5,1,284747154800,0,1,15,671104630,63,6,1,284612933874,0,2,47,805325556,31,805325556,95,6,1,284612933874,0,1,31,805325556,127,7,1,284478712948,0,2,95,939546482,63,939546482,191,7,1,224506882259,0,1,63,420742361305] ++ [255,8,1,224372661333,0,2,191,1073767408,127,480848412920,383,8,1,60106051615,0,1,127,2553103846024,511,9,1,0,0,2,383,540954464535,255,2019353951997]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,383,511],19,511,-5725242470273,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,285418259430,0,2443988720156,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,383,511]⟩] [⟨1,285284038504,0,2443854499230,[(0, 134220926)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,285284038504,0,2443854499230,[(0, 8957801394470)],[2,3,7,11,15,23,31,47,63,95,127,191,255,383,511]⟩] [⟨3,285149817578,0,2443586057378,[(2, 268441852),(1, 268441852)],[3,7,11,15,23,31,47,63,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,285149817578,0,2443586057378,[(1, 268441852)],[5,7,15,21,23,31,47,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,285015596652,0,2443183394600,[(5, 402662778),(3, 402662778)],[7,15,23,31,47,63,95,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,285015596652,0,2443183394600,[(3, 402662778)],[11,15,31,47,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,284881375726,0,2442646510896,[(11, 536883704),(7, 536883704)],[15,31,47,63,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,285015596652,0,2443183394600,[(5, 402662778)],[21,23,31,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,284881375726,0,2442646510896,[(21, 536883704),(7, 536883704)],[23,31,63,95,127,191,255,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,284747154800,0,2441975406266,[(23, 671104630),(15, 671104630)],[31,63,95,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,284747154800,0,2441975406266,[(15, 671104630)],[47,63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,284612933874,0,2441170080710,[(47, 805325556),(31, 805325556)],[63,127,191,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,284612933874,0,2501141911399,[(31, 805325556)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,284478712948,0,2500202364917,[(95, 939546482),(63, 939546482)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,224506882259,0,2020427719405,[(63, 420742361305)],[191,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,224372661333,0,2019353951997,[(191, 1073767408),(127, 480848412920)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨17,60106051615,0,540954464535,[(127, 2553103846024)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(383, 540954464535),(255, 2019353951997)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,383]⟩
def initial : Sparse.Cells := [(18, 60, 7653176598864),(17, 23, -1211412693031),(16, 37, -78293459616299),(15, 14, -29435204705588),(14, 23, -59932801151583),(13, 9, -24628812956811),(12, 14, -35325597763858),(11, 5, -10700811434827),(10, 9, -24636060886815),(9, 4, -13937933870508),(8, 1, -5724437144717),(7, 5, -10704166957977),(6, 2, -2491207115890),(5, 3, -8215644260607),(4, 1, -5724839807495),(3, 2, -2492012441446),(2, 1, 3232558924197),(1, 1, -5725108249347),(0, 1, -5725242470273)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,105,[]⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,47,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,14,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R07277

namespace NOTTKernel.R07277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07277

namespace NOTTKernel.R07277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07277

namespace NOTTKernel.R07277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07277

namespace NOTTKernel.R07277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 17, 917712723388843422145205939405644674575808006722403944719117251383444896687565481192376355549964243119407161754417483473043475458671951320520714133631179083076149919839888932019876327286937436124513686418460959800372952977467783404028052201330783997732255131572189665347667493822414129923863410101426191043957137920346926818921268687940512218428685414927276203593435626129951943134387005083868599369748712174612945125316617446777953191174632713837796956193375651075005360103881420111236271544783329925941865559569705527059405404223066255101126945678764754867454325734634450962)] 15 5825300999113180700248823731292704225171838343169)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 9, 698668318445146097549248597112840142112567142045533287681692427531595731200813988802566592770261458207667482623155147153592875562871529184081291385693108818721672997513706645445643562981801761833077326549335596730440924269759629800525041783510814975448484363798731196102404522978436789701997011302814827978770)] 2 194591),(Sparse.frame 127 [(2251799813685248, 17, 917712723388843422145205939405644674575808006722403944719117251383444896687565481192376355549964243119407161754417483473043475458671951320520714133631179083076149919839888932019876327286937436124513686418460959800372952977467783404028052201330783997732255131572189665347667493822414129923863410101426191043957137920346926818921268687940512218428685414927276203593435626129951943134387005083868599369748712174612945125316617446777953191174632713837796956193375651075005360103881420111236271544783329925941865559569705527059405404223066255101126945678764754867454325734634450962)] 7 18822562690438300530719)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 105 :=
  Sparse.segment view sB000P00000_1 96 [] [] 9 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07277

namespace NOTTKernel.R07277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07277

namespace NOTTKernel.R07277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07277

namespace NOTTKernel.R07277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R07277

namespace NOTTKernel.R07277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07277
