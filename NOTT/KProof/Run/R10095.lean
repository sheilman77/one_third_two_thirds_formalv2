import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,47,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003075840162,[],[[457799476456800000,0,1,2],[220266733869200000,0,4,5],[249873565292300000,0,5,6],[26255134891700000,0,7,8],[11451272372500000,2,1,2],[2290254474500000000,32,8,100,997,9970,3],[3417600180000000,1,0],[3417600180000000,1,1],[3417600180000000,1,2],[3417600180000000,1,3],[3417600180000000,1,4],[3417600180000000,1,5],[3417600180000000,1,6],[3417600180000000,1,7],[3417600180000000,1,8]]⟩
def wire : List Int := (([9,7,-5334872717235,23,0,0,0,232101287612,0,0,1,1,0,231759527594,0,1,0,341760018,2,1,0,2734080144,0,1,0,229367207468,3,2,1,2392320126,0,2,2,683520036,1,458734414936,5,2,1,460443215026,0,1,1,4120627389704,7,3,1,231076007558] ++ [0,2,5,688101622404,3,-686051062296,15,4,1,230734247540,0,1,7,1367040072,21,3,1,460101455008,0,1,5,1025280054,23,4,1,230734247540,0,2,21,917468829872,7,1367040072,31,5,1,230392487522,0,2,23,1708800090,15,1708800090,47,5,1,230392487522,0,1]) ++ ([15,2204376138782,63,6,1,230050727504,0,2,47,2050560108,31,2050560108,79,5,1,230392487522,0,1,15,2500444453013,95,6,1,230050727504,0,2,79,2050560108,31,2500786213031,111,6,1,230050727504,0,2,79,2204717898800,47,2050560108,127,7,1,229708967486,0,3,111,2392320126] ++ ([95,2392320126,63,2392320126,175,6,1,230050727504,0,1,47,2050560108,191,7,1,229708967486,0,2,175,2392320126,63,2392320126,239,7,1,229708967486,0,2,175,2392320126,111,2392320126,255,8,1,229367207468,0,3,239,2734080144,191,2734080144,127,2734080144,351,7,1,683520036] ++ [0,1,95,1868121801193,383,8,1,341760018,0,2,351,2734080144,127,2097489008661,511,9,1,0,0,2,383,3075840162,255,2064304867212])))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511],23,511,-5334872717235,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,232101287612,0,1618557332960,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩] [⟨1,231759527594,0,1847241020392,[(0, 341760018)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,2734080144,0,1389190125492,[(0, 229367207468)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩] (HAppend.hAppend [⟨3,2392320126,0,1388506605456,[(2, 683520036),(1, 458734414936)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,460443215026,0,2762659290156,[(1, 4120627389704)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,231076007558,0,2074557667752,[(5, 688101622404),(3, -686051062296)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,230734247540,0,2073190627680,[(7, 1367040072)],[15,31,47,63,79,95,111,127,175,191,239,255,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,460101455008,0,2990659457552,[(5, 1025280054)],[21,23,31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,230734247540,0,2073190627680,[(21, 917468829872),(7, 1367040072)],[23,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,230392487522,0,2071481827590,[(23, 1708800090),(15, 1708800090)],[31,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,230392487522,0,2071481827590,[(15, 2204376138782)],[47,63,111,127,175,191,239,255,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,230050727504,0,2069431267482,[(47, 2050560108),(31, 2050560108)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,230392487522,0,1875982281607,[(15, 2500444453013)],[79,95,111,127,239,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,230050727504,0,1873931721499,[(79, 2050560108),(31, 2500786213031)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,230050727504,0,2069431267482,[(79, 2204717898800),(47, 2050560108)],[111,127,239,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,229708967486,0,2067038947356,[(111, 2392320126),(95, 2392320126),(63, 2392320126)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨16,230050727504,0,2069431267482,[(47, 2050560108)],[175,191,239,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,229708967486,0,2067038947356,[(175, 2392320126),(63, 2392320126)],[191,255,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨18,229708967486,0,2067038947356,[(175, 2392320126),(111, 2392320126)],[239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,229367207468,0,2064304867212,[(239, 2734080144),(191, 2734080144),(127, 2734080144)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) (HAppend.hAppend [⟨20,683520036,0,5809920306,[(95, 1868121801193)],[351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,341760018,0,3075840162,[(351, 2734080144),(127, 2097489008661)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(383, 3075840162),(255, 2064304867212)],[511]⟩]))))))).toArray,[3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,351,383]⟩
def initial : Sparse.Cells := [(22, 84, 32695988079821),(21, 36, 19230871725189),(20, 10, 7787494241062),(19, 48, -85732247517376),(18, 9, -8247686314578),(17, 13, -34497119507211),(16, 3, -5255141384827),(15, 26, -43118677542499),(14, 6, -3014075810885),(13, 10, -10893723770868),(12, 3, -4373088122458),(11, 10, -29273078284022),(10, 3, -5261293065151),(9, 7, -24032290819951),(8, 4, -12169830939084),(7, 1, -1212878287459),(6, 3, -11874421481497),(5, 3, -11878522601713),(4, 1, -1213903567513),(3, 2, -9980618532012),(2, 1, -5105505509767),(1, 1, -5334530957217),(0, 1, -5334872717235)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,182,[]⟩]
def batchB001 : List Choice := [⟨5,21,[]⟩,⟨7,36,[]⟩,⟨15,13,[]⟩,⟨21,19,[]⟩]
def batchB005 : List Choice := [⟨23,13,[]⟩,⟨31,8,[]⟩,⟨47,4,[]⟩,⟨63,2,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R10095

namespace NOTTKernel.R10095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10095

namespace NOTTKernel.R10095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10095

namespace NOTTKernel.R10095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10095

namespace NOTTKernel.R10095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 508640289979492047829924252175955979951437238477341928346566021113347999301822172926327640042695712033561735798319005755740417349744619738814786261724620612680304663656053852796512569295394723036995353006673826125371632567727658952902848145938160522244477164573330811432908237735572366102712000191103855555698720404464281102564795638904286274433721270893152480597679635925381997829781804894697278614303608124963570377134321637232444931822082835172144453167069228324911906218499598591512770203131006081045493905065706509204495970530995284839066892105115279090675527168510170476089055088487217127464982)] 9 59138086778454383729726994435)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 18, 288011968271663464497153213964943542786786249603914123917131303759346911268100218734384841524312618062409791237920454006395403582857921627234605421342988266615150894381473493248075531131179375378235654494679799401893927468799492512828064130620812311925237081483822707840227791709547414251366524675895171468940425947182562336167203985768640532026941006697027159079488474705391409927660775448238541160923778683831786825181595107048040504259059699152018071972052861108009509031156543771011491243451934339330962478678866903567617183297235873437601124090573461782383612324819775772284946281893091807396802400738045109387286)] 5 3361611037374495),(Sparse.frame 127 [(1125899906842624, 18, 508640289979492047829924252175955979951437238477341928346566021113347999301822172926327640042695712033561735798319005755740417349744619738814786261724620612680304663656053852796512569295394723036995353006673826125371632567727658952902848145938160522244477164573330811432908237735572366102712000191103855555698720404464281102564795638904286274433721270893152480597679635925381997829781804894697278614303608124963570377134321637232444931822082835172144453167069228324911906218499598591512770203131006081045493905065706509204495970530995284839066892105115279090675527168510170476089055088487217127464982)] 8 28876018934792179555530759)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 182 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 86 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10095

namespace NOTTKernel.R10095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10095

namespace NOTTKernel.R10095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10095

namespace NOTTKernel.R10095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10095

namespace NOTTKernel.R10095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R10095

namespace NOTTKernel.R10095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,47,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10095
