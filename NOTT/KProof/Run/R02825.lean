import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,15,27,11],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003178592020,[],[[664858916979300000,0,2,3],[50007206095000000,0,5,6],[195960696194700000,0,6,7],[5315876004080000000,1,8],[3604973837940000,7,7,8],[3531768910000000,1,0],[3531768910000000,1,1],[3531768910000000,1,2],[3531768910000000,1,3],[3531768910000000,1,4],[3531768910000000,1,5],[3531768910000000,1,6],[3531768910000000,1,7]]⟩
def wire : List Int := ((([9,2,-8443133875370,42,0,0,0,534413015535,0,0,1,1,0,534059838644,0,1,0,353176891,2,1,1,534059838644,0,1,0,353176891,3,2,1,533706661753,0,2,2,706353782,1,706353782,5,2,1,533706661753,0,1,1,706353782,7,3,1,533353484862] ++ [0,2,5,1059530673,3,1059530673,9,2,1,533706661753,0,1,1,6649295523575,11,3,1,622955109604,0,2,9,-267745343553,3,6380843826240,13,3,1,533353484862,0,2,9,1059530673,5,1059530673,15,4,1,622601932713,0,3,13,-356993791404,11,1412707564,7,-356993791404,19,3]) ++ ([1,533353484862,0,1,3,1059530673,23,4,1,533000307971,0,2,19,1412707564,7,1412707564,27,4,1,622601932713,0,2,19,6291595378389,11,1412707564,31,5,1,622248755822,0,3,27,1765884455,23,-446242239255,15,1765884455,39,4,1,533000307971,0,1,7,1412707564,47,5] ++ ([1,622248755822,0,2,39,-446242239255,15,1765884455,55,5,1,532647131080,0,2,39,1765884455,23,1765884455,63,6,1,621895578931,0,3,55,-535490687106,47,2119061346,31,2119061346,79,5,1,622248755822,0,1,15,501837945405,95,6,1,621895578931,0,2,79,2119061346,31,502191122296] ++ [111,6,1,621895578931,0,2,79,2119061346,47,2119061346,127,7,1,621542402040,0,3,111,2472238237,95,2472238237,63,2472238237,155,5,1,172149747287,0,1,27,4211867889077,159,6,1,171796570396,0,2,155,2119061346,31,4662320074503,191,7,1,171443393505,0,2,159,2472238237]))) ++ (([63,5112772259929,223,7,1,171443393505,0,2,159,502544299187,95,3153165297982,255,8,1,171090216614,0,3,223,2825415128,191,2825415128,127,3603617483408,267,4,1,451864892990,0,1,11,684360866456,271,5,1,451511716099,0,2,267,1765884455,15,855451083070,283,5,1,451511716099,0,2] ++ [267,1765884455,27,855451083070,287,6,1,451158539208,0,3,283,2119061346,271,2119061346,31,1026541299684,303,6,1,451158539208,0,2,271,2119061346,47,1026541299684,319,7,1,450805362317,0,3,303,2472238237,287,2472238237,63,1197631516298,335,6,1,451158539208,0,2,271,502191122296,79,1026541299684]) ++ ([351,7,1,450805362317,0,3,335,2472238237,287,502544299187,95,1197631516298,367,7,1,450805362317,0,3,335,2472238237,303,2472238237,111,1197631516298,383,8,1,450452185426,0,4,367,2825415128,351,2825415128,319,2825415128,127,1368721732912,411,6,1,1059530673,0,2,283,4662320074503,155,1026541299684] ++ ([415,7,1,706353782,0,3,411,2472238237,287,5112772259929,159,1197631516298,447,8,1,353176891,0,3,415,2825415128,319,5563224445355,191,1368721732912,479,8,1,353176891,0,3,415,502897476078,351,3603617483408,223,1368721732912,511,9,1,0,0,4,479,3178592019,447,3178592019,383,4054069668834] ++ [255,1539811949526]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,79,95,111,127,155,159,191,223,255,267,271,283,287,303,319,335,351,367,383,411,415,447,479,511],42,511,-8443133875370,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,534413015535,0,4562062736557,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,79,95,111,127,155,159,191,223,255,267,271,283,287,303,319,335,351,367,383,411,415,447,479,511]⟩] [⟨1,534059838644,0,4561709559666,[(0, 353176891)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,79,95,111,127,155,159,191,223,255,267,271,283,287,303,319,335,351,367,383,411,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,534059838644,0,4561709559666,[(0, 353176891)],[2,3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,155,159,191,223,255,267,271,283,287,303,319,335,351,367,383,411,415,447,479,511]⟩] (HAppend.hAppend [⟨3,533706661753,0,4561003205884,[(2, 706353782),(1, 706353782)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,155,159,191,223,255,267,271,283,287,303,319,335,351,367,383,411,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,533706661753,0,4561003205884,[(1, 706353782)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,533353484862,0,4559943675211,[(5, 1059530673),(3, 1059530673)],[7,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,533706661753,0,4479867790903,[(1, 6649295523575)],[9,11,13,15,27,31,47,63,79,95,111,127,155,159,191,223,255,267,271,283,287,303,319,335,351,367,383,411,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,622955109604,0,4747613134456,[(9, -267745343553),(3, 6380843826240)],[11,15,27,31,47,63,79,95,111,127,155,159,191,223,255,267,271,283,287,303,319,335,351,367,383,411,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,533353484862,0,4559943675211,[(9, 1059530673),(5, 1059530673)],[13,15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,622601932713,0,4916937466615,[(13, -356993791404),(11, 1412707564),(7, -356993791404)],[15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,533353484862,0,4582427213518,[(3, 1059530673)],[19,23,27,31,55,63,95,127,155,159,191,223,255,283,287,319,351,383,411,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,533000307971,0,4581014505954,[(19, 1412707564),(7, 1412707564)],[23,31,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,622601932713,0,4916937466615,[(19, 6291595378389),(11, 1412707564)],[27,31,63,95,127,155,159,191,223,255,283,287,319,351,383,411,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,622248755822,0,5027256745209,[(27, 1765884455),(23, -446242239255),(15, 1765884455)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,533000307971,0,4612176868520,[(7, 1412707564)],[39,47,55,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,622248755822,0,5085908621883,[(39, -446242239255),(15, 1765884455)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,532647131080,0,4610410984065,[(39, 1765884455),(23, 1765884455)],[55,63,127,191,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,621895578931,0,5145901671171,[(55, -535490687106),(47, 2119061346),(31, 2119061346)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,622248755822,0,4527184684259,[(15, 501837945405)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,621895578931,0,4525065622913,[(79, 2119061346),(31, 502191122296)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,621895578931,0,5145901671171,[(79, 2119061346),(47, 2119061346)],[111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,621542402040,0,5143429432934,[(111, 2472238237),(95, 2472238237),(63, 2472238237)],[127,255,383,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 27 (default : Site)) [⟨22,172149747287,0,1035017545068,[(27, 4211867889077)],[155,159,191,223,255,411,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,171796570396,0,1203635523445,[(155, 2119061346),(31, 4662320074503)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,171443393505,0,1371900324931,[(159, 2472238237),(63, 5112772259929)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,171443393505,0,1371900324931,[(159, 502544299187),(95, 3153165297982)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,171090216614,0,1539811949526,[(223, 2825415128),(191, 2825415128),(127, 3603617483408)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨27,451864892990,0,4063252268000,[(11, 684360866456)],[267,271,283,287,303,319,335,351,367,383,411,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨28,451511716099,0,4061486383545,[(267, 1765884455),(15, 855451083070)],[271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨29,451511716099,0,4061486383545,[(267, 1765884455),(27, 855451083070)],[283,287,319,351,383,411,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨30,451158539208,0,4059367322199,[(283, 2119061346),(271, 2119061346),(31, 1026541299684)],[287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,451158539208,0,4059367322199,[(271, 2119061346),(47, 1026541299684)],[303,319,367,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,450805362317,0,4056895083962,[(303, 2472238237),(287, 2472238237),(63, 1197631516298)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨33,451158539208,0,3609268313664,[(271, 502191122296),(79, 1026541299684)],[335,351,367,383,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨34,450805362317,0,3606796075427,[(335, 2472238237),(287, 502544299187),(95, 1197631516298)],[351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨35,450805362317,0,4056895083962,[(335, 2472238237),(303, 2472238237),(111, 1197631516298)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨36,450452185426,0,4054069668834,[(367, 2825415128),(351, 2825415128),(319, 2825415128),(127, 1368721732912)],[383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 27 (default : Site)) [⟨37,1059530673,0,8476245384,[(283, 4662320074503),(155, 1026541299684)],[411,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨38,706353782,0,6004007147,[(411, 2472238237),(287, 5112772259929),(159, 1197631516298)],[415,447,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨39,353176891,0,3178592019,[(415, 2825415128),(319, 5563224445355),(191, 1368721732912)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨40,353176891,0,3178592019,[(415, 502897476078),(351, 3603617483408),(223, 1368721732912)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨41,0,0,0,[(479, 3178592019),(447, 3178592019),(383, 4054069668834),(255, 1539811949526)],[511]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,79,95,111,127,155,159,191,223,255,267,271,283,287,303,319,335,351,367,383,411,415,447,479]⟩
def initial : Sparse.Cells := [(41, 944, 461404744690302),(40, 204, 207932176118970),(39, 229, 259464475735573),(38, 73, 124527725214446),(37, 13, 42685966044643),(36, 320, -1321837383302050),(35, 60, -252997934355831),(34, 82, -276664543135407),(33, 19, -66572380912162),(32, 96, -426504789003406),(31, 22, -99651659208305),(30, 37, -131016417384090),(29, 8, -10326348191237),(28, 11, -40802609928104),(27, 3, -4130608956003),(26, 191, -276937230592764),(25, 49, -39206520265907),(24, 60, -54957566508611),(23, 23, -3892061035415),(22, 5, 10581047141436),(21, 82, -478577747706654),(20, 19, -109630254812743),(19, 26, -128855275859325),(18, 8, -39506203726786),(17, 37, -240294940570020),(16, 8, -67502689776040),(15, 11, -70164313251531),(14, 3, -25318806319380),(13, 18, -98405464824635),(12, 5, -10478292303949),(11, 5, -42198010532300),(10, 2, -16882029628048),(9, 8, -43520907290026),(8, 2, -10233440458255),(7, 3, -6183691555371),(6, 1, -1793485174904),(5, 3, -25323044442072),(4, 1, -8442074344697),(3, 2, -16884148689394),(2, 1, -8442780698479),(1, 1, -8442780698479),(0, 1, -8443133875370)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,86,[]⟩]
def batchB001 : List Choice := [⟨3,52,[]⟩]
def batchB002 : List Choice := [⟨5,75,[]⟩]
def batchB003 : List Choice := [⟨7,44,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨19,13,[]⟩,⟨23,12,[]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩]
def batchB012 : List Choice := [⟨39,16,[]⟩,⟨47,6,[]⟩,⟨55,4,[]⟩,⟨63,3,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨155,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨283,0,[]⟩,⟨287,0,[]⟩,⟨303,1,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨411,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB012)))⟩
end NOTTKernel.R02825

namespace NOTTKernel.R02825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02825

namespace NOTTKernel.R02825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02825

namespace NOTTKernel.R02825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02825

namespace NOTTKernel.R02825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02825

namespace NOTTKernel.R02825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02825

namespace NOTTKernel.R02825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02825

namespace NOTTKernel.R02825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02825

namespace NOTTKernel.R02825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02825

namespace NOTTKernel.R02825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB012)))
end NOTTKernel.R02825

namespace NOTTKernel.R02825
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,15,27,11],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02825
