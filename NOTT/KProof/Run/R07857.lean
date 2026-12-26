import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,127,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10082281557529,[],[[50000000000000000,7,7,8],[250000000000000000000,26,8,20,177],[91423952810000000,1,0],[91423952810000000,1,1],[91423952810000000,1,2],[91423952810000000,1,3],[91423952810000000,1,4],[91423952810000000,1,5],[91423952810000000,1,6],[91423952810000000,1,7],[91423952810000000,1,8]]⟩
def wire : List Int := (([9,1,-41024560715967,19,0,0,0,5082281557529,0,0,1,1,1,5073139162248,0,1,0,9142395281,2,1,1,5073139162248,0,1,0,9142395281,3,2,1,5063996766967,0,2,2,18284790562,1,18284790562,5,2,1,5063996766967,0,1,1,18284790562,7,3,1,5054854371686] ++ [0,2,5,27427185843,3,27427185843,15,4,1,6288461976405,0,1,7,-4934430418876,23,4,1,5045711976405,0,1,7,36569581124,31,5,1,6279319581124,0,2,23,-6168038023595,15,45711976405,47,5,1,6279319581124,0,1,15,45711976405,63,6,1,6270177185843,0,2,47,54854371686]) ++ ([31,54854371686,127,7,1,6261034790562,0,1,63,63996766967,255,8,1,9142395281,0,1,127,50015139162248,271,5,1,6279319581124,0,1,15,45711976405,287,6,1,6270177185843,0,2,271,54854371686,31,54854371686,303,6,1,6270177185843,0,2,271,54854371686,47,54854371686,319,7] ++ [1,6261034790562,0,3,303,63996766967,287,63996766967,63,63996766967,383,8,1,6251892395281,0,2,319,73139162248,127,73139162248,511,9,1,0,0,2,383,56267031557529,255,82281557529]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,255,271,287,303,319,383,511],19,511,-41024560715967,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5082281557529,0,44139657787645,[],[0,1,2,3,5,7,15,23,31,47,63,127,255,271,287,303,319,383,511]⟩] [⟨1,5073139162248,0,44130515392364,[(0, 9142395281)],[1,3,5,7,15,23,31,47,63,127,255,271,287,303,319,383,511]⟩]) (HAppend.hAppend [⟨2,5073139162248,0,44130515392364,[(0, 9142395281)],[2,3,7,15,23,31,47,63,127,255,271,287,303,319,383,511]⟩] [⟨3,5063996766967,0,44112230601802,[(2, 18284790562),(1, 18284790562)],[3,7,15,23,31,47,63,127,255,271,287,303,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5063996766967,0,44112230601802,[(1, 18284790562)],[5,7,15,23,31,47,63,127,255,271,287,303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5054854371686,0,44084803415959,[(5, 27427185843),(3, 27427185843)],[7,15,23,31,47,63,127,255,271,287,303,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6288461976405,0,50261983834835,[(7, -4934430418876)],[15,31,47,63,127,255,271,287,303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5045711976405,0,44048233834835,[(7, 36569581124)],[23,31,63,127,255,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6279319581124,0,50216271858430,[(23, -6168038023595),(15, 45711976405)],[31,63,127,255,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,6279319581124,0,50216271858430,[(15, 45711976405)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,6270177185843,0,50161417486744,[(47, 54854371686),(31, 54854371686)],[63,127,255,319,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,6261034790562,0,50097420719777,[(63, 63996766967)],[127,255,383,511]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,9142395281,0,82281557529,[(127, 50015139162248)],[255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,6279319581124,0,56459021858430,[(15, 45711976405)],[271,287,303,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6270177185843,0,56404167486744,[(271, 54854371686),(31, 54854371686)],[287,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,6270177185843,0,56404167486744,[(271, 54854371686),(47, 54854371686)],[303,319,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,6261034790562,0,56340170719777,[(303, 63996766967),(287, 63996766967),(63, 63996766967)],[319,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,6251892395281,0,56267031557529,[(319, 73139162248),(127, 73139162248)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(383, 56267031557529),(255, 82281557529)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,255,271,287,303,319,383]⟩
def initial : Sparse.Cells := [(18, 42, 374127327010476),(17, 33, -1518177088033083),(16, 24, -1105206267554376),(15, 6, -274821422490396),(14, 9, -415960383735594),(13, 3, -137575274360256),(12, 9, 34751839627341),(11, 9, -415384412832891),(10, 9, -415960383735594),(9, 3, -137575274360256),(8, 6, -278878798720512),(7, 3, -122799410289471),(6, 3, -137712410289471),(5, 3, -122909119032843),(4, 1, -40997133530124),(3, 2, -81994267060248),(2, 1, -41015418320686),(1, 1, -41015418320686),(0, 1, -41024560715967)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07857

namespace NOTTKernel.R07857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07857

namespace NOTTKernel.R07857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07857

namespace NOTTKernel.R07857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07857

namespace NOTTKernel.R07857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07857

namespace NOTTKernel.R07857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07857

namespace NOTTKernel.R07857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,127,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07857
