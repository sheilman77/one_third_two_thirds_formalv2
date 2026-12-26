import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09899
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,15,63,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007929944929,[],[[853882401972300000,0,1,2],[47068784213100000,4,1,2],[12696982674000000,3,6,7,6],[4274260256730000,7,7,8],[43609228573400000,6,8],[8811049920000000,1,0],[8811049920000000,1,1],[8811049920000000,1,2],[8811049920000000,1,3],[8811049920000000,1,4],[8811049920000000,1,5],[8811049920000000,1,6],[8811049920000000,1,7],[8811049920000000,1,8]]⟩
def wire : List Int := (([9,7,-7101687007649,33,0,0,0,478288305566,0,0,1,1,0,511673275482,0,1,0,-33384969916,2,1,0,-27546716464,0,1,0,505835022030,3,2,1,5838253452,0,2,2,-66769939832,1,1011670044060,5,2,1,1094007258969,0,1,1,7374156052749,7,3,1,588172236939] ++ ([0,2,5,1517505066090,3,-1747001950461,13,3,1,1093126153977,0,1,5,2643314976,15,4,1,599099325834,0,2,13,1976107312572,7,-43708355580,19,3,1,4957148460,0,1,3,2643314976,23,4,1,587291131947,0,2,19,-2329335933948,7,3524419968,31,5,1,598218220842,0,2] ++ [23,-54635444475,15,4405524960,47,5,1,598218220842,0,1,15,4405524960,63,6,1,597337115850,0,2,47,5286629952,31,5286629952,79,5,1,459440200216,0,1,15,698295628090,95,6,1,458559095224,0,2,79,5286629952,31,837954753708,111,6,1,458559095224,0,2,79,5286629952])) ++ (([47,837954753708,127,7,1,457677990232,0,3,111,6167734944,95,6167734944,63,977613879326,191,7,1,189763073244,0,1,63,2853018298242,255,8,1,50103947626,0,2,191,1117273004944,127,3260592340848,261,3,1,1043903311343,0,1,5,150311842878,263,4,1,538068289313,0,2,261,2023340088120] ++ [7,200415790504,269,4,1,1043022206351,0,2,261,3524419968,13,200415790504,271,5,1,548995378208,0,3,269,2470134140715,263,-54635444475,15,250519738130,279,5,1,537187184321,0,2,263,4405524960,23,250519738130,287,6,1,548114273216,0,3,279,-65562533370,271,5286629952,31,300623685756,303,6]) ++ ([1,548114273216,0,2,271,5286629952,47,300623685756,319,7,1,547233168224,0,3,303,6167734944,287,6167734944,63,350727633382,335,6,1,409336252590,0,2,271,837954753708,79,300623685756,351,7,1,408455147598,0,3,335,6167734944,287,977613879326,95,350727633382,367,7,1,408455147598,0,3] ++ [335,6167734944,303,977613879326,111,350727633382,383,8,1,407574042606,0,4,367,7048839936,351,7048839936,319,1117273004944,127,400831581008,447,8,1,139659125618,0,2,319,3260592340848,191,400831581008,511,9,1,0,0,3,447,1256932130562,383,3668166383454,255,450935528634])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,261,263,269,271,279,287,303,319,335,351,367,383,447,511],33,511,-7101687007649,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,478288305566,0,2484250480523,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,261,263,269,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,511673275482,0,3056855442385,[(0, -33384969916)],[1,3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,261,263,269,271,279,287,303,319,335,351,367,383,447,511]⟩] [⟨2,-27546716464,0,1978415458493,[(0, 505835022030)],[2,3,7,15,19,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5838253452,0,2045185398325,[(2, -66769939832),(1, 1011670044060)],[3,7,15,19,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1094007258969,0,5892907503355,[(1, 7374156052749)],[5,7,13,15,23,31,47,63,79,95,111,127,191,255,261,263,269,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,588172236939,0,4375402437265,[(5, 1517505066090),(3, -1747001950461)],[7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨6,1093126153977,0,6397385175040,[(5, 2643314976)],[13,15,31,47,63,79,95,111,127,191,255,269,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,599099325834,0,4421277862468,[(13, 1976107312572),(7, -43708355580)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,4957148460,0,2042542083349,[(3, 2643314976)],[19,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,587291131947,0,4371878017297,[(19, -2329335933948),(7, 3524419968)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,598218220842,0,4426513461772,[(23, -54635444475),(15, 4405524960)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,598218220842,0,4426513461772,[(15, 4405524960)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,597337115850,0,4421226831820,[(47, 5286629952),(31, 5286629952)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,459440200216,0,3722982234378,[(15, 698295628090)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,458559095224,0,3717695604426,[(79, 5286629952),(31, 837954753708)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,458559095224,0,3717695604426,[(79, 5286629952),(47, 837954753708)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,457677990232,0,3711527869482,[(111, 6167734944),(95, 6167734944),(63, 977613879326)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,189763073244,0,1568208533578,[(63, 2853018298242)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,50103947626,0,450935528634,[(191, 1117273004944),(127, 3260592340848)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨19,1043903311343,0,6485875286064,[(5, 150311842878)],[261,263,269,271,279,287,303,319,335,351,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,538068289313,0,4462535197944,[(261, 2023340088120),(7, 200415790504)],[263,271,279,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨21,1043022206351,0,6989471852757,[(261, 3524419968),(13, 200415790504)],[269,271,287,303,319,335,351,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,548995378208,0,4519337712042,[(269, 2470134140715),(263, -54635444475),(15, 250519738130)],[271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,537187184321,0,4458129672984,[(263, 4405524960),(23, 250519738130)],[279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,548114273216,0,4523692206354,[(279, -65562533370),(271, 5286629952),(31, 300623685756)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,548114273216,0,4523692206354,[(271, 5286629952),(47, 300623685756)],[303,319,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,547233168224,0,4517524471410,[(303, 6167734944),(287, 6167734944),(63, 350727633382)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,409336252590,0,3681382958334,[(271, 837954753708),(79, 300623685756)],[335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,408455147598,0,3675215223390,[(335, 6167734944),(287, 977613879326),(95, 350727633382)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,408455147598,0,3675215223390,[(335, 6167734944),(303, 977613879326),(111, 350727633382)],[367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,407574042606,0,3668166383454,[(367, 7048839936),(351, 7048839936),(319, 1117273004944),(127, 400831581008)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,139659125618,0,1256932130562,[(319, 3260592340848),(191, 400831581008)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨32,0,0,0,[(447, 1256932130562),(383, 3668166383454),(255, 450935528634)],[511]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,47,63,79,95,111,127,191,255,261,263,269,271,279,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(32, 295, 345742848215750),(31, 68, -18144774363339),(30, 180, -398955178507468),(29, 36, -48110804679480),(28, 55, -134210155066986),(27, 14, -17448819438926),(26, 55, -182782462286086),(25, 14, -28551061089006),(24, 28, -102054966044551),(23, 9, -42191508906020),(22, 10, -17387315248778),(21, 2, 835063518694),(20, 4, -11509455240910),(19, 1, 389395918062),(18, 47, -4092502659177),(17, 13, -19905701376997),(16, 34, -109571489935284),(15, 8, -18689687818384),(14, 13, -46725365727819),(13, 4, -9643546470252),(12, 13, -56994939254143),(11, 4, -12419106882772),(10, 9, -44644558560747),(9, 5, -31952274455600),(8, 2, -12780737229004),(7, 4, -12436728982612),(6, 1, 241727390160),(5, 3, -14523438618604),(4, 1, 239084075184),(3, 2, -12786023858956),(2, 1, -6595851985619),(1, 1, -7135071977565),(0, 1, -7101687007649)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,64,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,20,[]⟩,⟨23,3,[]⟩]
def batchB007 : List Choice := [⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R09899

namespace NOTTKernel.R09899
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09899

namespace NOTTKernel.R09899
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09899

namespace NOTTKernel.R09899
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09899

namespace NOTTKernel.R09899
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09899

namespace NOTTKernel.R09899
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09899

namespace NOTTKernel.R09899
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R09899

namespace NOTTKernel.R09899
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,15,63,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09899
