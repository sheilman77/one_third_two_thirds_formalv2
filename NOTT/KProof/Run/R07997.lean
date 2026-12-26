import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025386934842,[],[[124187057609200000,4,6,7],[41568733680480000,7,7,8],[230062802793000000000,26,8,20,177],[28207705380000000,1,0],[28207705380000000,1,1],[28207705380000000,1,2],[28207705380000000,1,3],[28207705380000000,1,4],[28207705380000000,1,5],[28207705380000000,1,6],[28207705380000000,1,7],[28207705380000000,1,8]]⟩
def wire : List Int := (([9,1,-38148874457810,19,0,0,0,4626642990699,0,0,1,1,1,4623822220161,0,1,0,2820770538,2,1,1,4623822220161,0,1,0,2820770538,3,2,1,4621001449623,0,2,2,5641541076,1,5641541076,5,2,1,4621001449623,0,1,1,5641541076,7,3,1,4618180679085] ++ [0,2,5,8462311614,3,8462311614,15,4,1,4615359908547,0,1,7,11283082152,31,5,1,5736138191578,0,1,15,-5603891415155,63,6,1,5823725598980,0,1,31,-525524444412,95,6,1,4401038667009,0,1,31,8010597147414,127,7,1,4488626074411,0,2,95,-613111851814,63,9345696671983]) ++ ([191,7,1,1782302982919,0,1,63,28289958312427,255,8,1,447203458350,0,2,191,10680796196552,127,32331380928488,287,6,1,5288934733228,0,1,31,2683220750100,319,7,1,5376522140630,0,2,287,-613111851814,63,3130424208450,351,7,1,3953835208659,0,2,287,9345696671983,95,3130424208450,383,8] ++ [1,4041422616061,0,3,351,-700699259216,319,10680796196552,127,3577627666800,447,8,1,1335099524569,0,2,319,32331380928488,191,3577627666800,511,9,1,0,0,3,447,12015895721121,383,36372803544549,255,4024831125150]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,287,319,351,383,447,511],19,511,-38148874457810,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4626642990699,0,36894377479942,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩] [⟨1,4623822220161,0,36891556709404,[(0, 2820770538)],[1,3,5,7,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,4623822220161,0,36891556709404,[(0, 2820770538)],[2,3,7,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩] [⟨3,4621001449623,0,36885915168328,[(2, 5641541076),(1, 5641541076)],[3,7,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4621001449623,0,36885915168328,[(1, 5641541076)],[5,7,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4618180679085,0,36877452856714,[(5, 8462311614),(3, 8462311614)],[7,15,31,63,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4615359908547,0,36866169774562,[(7, 11283082152)],[15,31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5736138191578,0,42470061189717,[(15, -5603891415155)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,5823725598980,0,42995585634129,[(31, -525524444412)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨9,4401038667009,0,35743100201824,[(31, 8010597147414)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4488626074411,0,36356212053638,[(95, -613111851814),(63, 9345696671983)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,1782302982919,0,14705627321702,[(63, 28289958312427)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,447203458350,0,4024831125150,[(191, 10680796196552),(127, 32331380928488)],[255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,5288934733228,0,43734164797795,[(31, 2683220750100)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5376522140630,0,44347276649609,[(287, -613111851814),(63, 3130424208450)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,3953835208659,0,35672104285333,[(287, 9345696671983),(95, 3130424208450)],[351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,4041422616061,0,36372803544549,[(351, -700699259216),(319, 10680796196552),(127, 3577627666800)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,1335099524569,0,12015895721121,[(319, 32331380928488),(191, 3577627666800)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 12015895721121),(383, 36372803544549),(255, 4024831125150)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,63,95,127,191,255,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(18, 36, 98543518396890),(17, 9, -91481527345920),(16, 18, -573507884501388),(15, 6, -192837532671669),(14, 6, -248322323018538),(13, 3, -123124012252455),(12, 9, -35544075174123),(11, 3, -47880372898710),(10, 6, -213694376435997),(9, 3, -107141883060513),(8, 3, -132750247835991),(7, 3, -131173674502755),(6, 3, -114362000257290),(5, 3, -114395849503746),(4, 1, -38140412146196),(3, 2, -76280824292392),(2, 1, -38146053687272),(1, 1, -38146053687272),(0, 1, -38148874457810)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07997

namespace NOTTKernel.R07997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07997

namespace NOTTKernel.R07997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07997

namespace NOTTKernel.R07997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07997

namespace NOTTKernel.R07997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07997

namespace NOTTKernel.R07997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07997

namespace NOTTKernel.R07997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07997
