import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,63,511],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020327267010,[],[[41447207331940000,7,7,8],[1999889721802000000000,5,8,9],[855279266806000,12,6,8],[3000110278198000000,27,10450],[20327267010000000,1,0],[20327267010000000,1,1],[20327267010000000,1,2],[20327267010000000,1,3],[20327267010000000,1,4],[20327267010000000,1,5],[20327267010000000,1,6],[20327267010000000,1,7],[20327267010000000,1,8],[20327267010000000,1,9]]⟩
def wire : List Int := (([10,6,-28942669669131,23,0,0,0,3020437545207,-18000661669188,0,1,1,0,3018404818506,-18000661669188,1,0,2032726701,2,1,1,3018404818506,0,1,0,2032726701,3,2,1,3016372091805,0,2,2,4065453402,1,4065453402,5,2,1,3016372091805,-18000661669188,1,1,4065453402,7,3,1,3014339365104] ++ [0,2,5,6098180103,3,6098180103,9,2,1,3016372091805,-18000661669188,1,1,4065453402,11,3,1,3014339365104,0,2,9,6098180103,3,6098180103,13,3,1,3014339365104,-18000661669188,2,9,6098180103,5,6098180103,15,4,1,3012306638403,0,3,13,8130906804,11,8130906804,7,8130906804,23,4]) ++ ([1,3012306638403,0,1,7,8130906804,31,5,1,3010273911702,0,2,23,10163633505,15,10163633505,63,6,1,6038301245039,0,1,31,-18168164000022,87,5,1,2154994644896,0,1,23,4286559967535,95,6,1,2152961918195,0,2,87,12196360206,31,5143871961042,127,7,1,5180989251532,0,2] ++ ([95,-21196191333359,63,6001183954549,191,7,1,861377446909,0,1,63,36238466586910,255,8,1,4065453402,0,2,191,6858495948056,127,41415390385040,319,7,1,7036489074734,0,1,63,-6987314807865,383,8,1,6179177081227,0,2,319,6858495948056,127,-7985502637560,447,8,1,1859565276604,0,2,319,41415390385040] ++ [191,-7985502637560,511,9,1,1002253283097,0,3,447,7715807941563,383,46592314183170,255,-8983690467255,1023,10,1,0,0,1,511,10022532830970])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511,1023],23,1023,-28942669669131,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3020437545207,-18000661669188,25577125010147,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511,1023]⟩] [⟨1,3018404818506,-18000661669188,25575092283446,[(0, 2032726701)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend [⟨2,3018404818506,0,25575092283446,[(0, 2032726701)],[2,3,7,11,15,23,31,63,87,95,127,191,255,319,383,447,511,1023]⟩] (HAppend.hAppend [⟨3,3016372091805,0,25571026830044,[(2, 4065453402),(1, 4065453402)],[3,7,11,15,23,31,63,87,95,127,191,255,319,383,447,511,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3016372091805,-18000661669188,25571026830044,[(1, 4065453402)],[5,7,13,15,23,31,63,87,95,127,191,255,319,383,447,511,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3014339365104,0,25564928649941,[(5, 6098180103),(3, 6098180103)],[7,15,23,31,63,87,95,127,191,255,319,383,447,511,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3016372091805,-18000661669188,25992033619071,[(1, 4065453402)],[9,11,13,15,31,63,95,127,191,255,319,383,447,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3014339365104,0,25985935438968,[(9, 6098180103),(3, 6098180103)],[11,15,31,63,95,127,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3014339365104,-18000661669188,25985935438968,[(9, 6098180103),(5, 6098180103)],[13,15,31,63,95,127,191,255,319,383,447,511,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3012306638403,0,25977804532164,[(13, 8130906804),(11, 8130906804),(7, 8130906804)],[15,31,63,95,127,191,255,319,383,447,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3012306638403,0,25556797743137,[(7, 8130906804)],[23,31,63,87,95,127,191,255,319,383,447,511,1023]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,3010273911702,0,25967640898659,[(23, 10163633505),(15, 10163633505)],[31,63,95,127,191,255,319,383,447,511,1023]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6038301245039,0,44135804898681,[(31, -18168164000022)],[63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨13,2154994644896,0,21270237775602,[(23, 4286559967535)],[87,95,127,255,383,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2152961918195,0,21258041415396,[(87, 12196360206),(31, 5143871961042)],[95,127,255,383,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,5180989251532,0,42454232748755,[(95, -21196191333359),(63, 6001183954549)],[127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,861377446909,0,7897338311771,[(63, 36238466586910)],[191,255,447,511,1023]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4065453402,0,1038842363715,[(191, 6858495948056),(127, 41415390385040)],[255,511,1023]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,7036489074734,0,59153731157573,[(63, -6987314807865)],[319,383,447,511,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,6179177081227,0,56614847014140,[(319, 6858495948056),(127, -7985502637560)],[383,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨20,1859565276604,0,17738340772533,[(319, 41415390385040),(191, -7985502637560)],[447,511,1023]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,1002253283097,0,10022532830970,[(447, 7715807941563),(383, 46592314183170),(255, -8983690467255)],[511,1023]⟩] (HAppend.hAppend (List.replicate 511 (default : Site)) [⟨22,0,0,0,[(511, 10022532830970)],[1023]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511]⟩
def initial : Sparse.Cells := [(22, 94, 224250324227018),(21, 94, -717867761884162),(20, 22, -346276106118261),(19, 36, -1802877902580376),(18, 11, -594744233341533),(17, 36, -92371981672851),(16, 11, -119260637999008),(15, 25, -1083939558728459),(14, 14, -335322133106454),(13, 3, -73907347303758),(12, 11, -517883770455018),(11, 11, -318033966454776),(10, 3, -86767027206363),(9, 8, -231378739216968),(8, 2, -93862269956226),(7, 3, -86791419926775),(6, 1, -46937233158216),(5, 3, -86791419926775),(4, 1, -46937233158216),(3, 2, -57873142978056),(2, 1, -28940636942430),(1, 1, -46941298611618),(0, 1, -46943331338319)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,19,[]⟩,⟨7,3,[]⟩,⟨9,15,[]⟩,⟨11,0,[]⟩,⟨13,6,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨191,4,[]⟩,⟨255,1,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩,⟨511,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06557

namespace NOTTKernel.R06557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06557

namespace NOTTKernel.R06557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06557

namespace NOTTKernel.R06557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06557

namespace NOTTKernel.R06557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06557

namespace NOTTKernel.R06557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06557

namespace NOTTKernel.R06557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,63,511],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06557
