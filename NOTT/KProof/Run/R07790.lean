import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040663846629,[],[[185087929492000000,4,6,7],[40745603525400000,7,7,8],[40745603525400000000,25,8,100,943],[45182051810000000,1,0],[45182051810000000,1,1],[45182051810000000,1,2],[45182051810000000,1,3],[45182051810000000,1,4],[45182051810000000,1,5],[45182051810000000,1,6],[45182051810000000,1,7],[45182051810000000,1,8]]⟩
def wire : List Int := (([9,1,-34907017616943,28,0,0,0,4115224199166,0,0,1,1,1,4110705993985,0,1,0,4518205181,2,1,1,4110705993985,0,1,0,4518205181,3,2,1,4106187788804,0,2,2,9036410362,1,9036410362,5,2,1,5118919764428,0,1,1,-2016427540886,7,3,1,5114401559247] ++ ([0,2,5,13554615543,3,-3024641311329,15,4,1,5109883354066,0,1,7,18072820724,23,4,1,5109883354066,0,1,7,18072820724,31,5,1,5240109161556,0,2,23,-651129037450,15,-651129037450,47,5,1,5240109161556,0,1,15,-651129037450,63,6,1,5370334969046,0,2,47,-781354844940] ++ [31,-781354844940,95,6,1,3249967648785,0,1,31,11940849076626,127,7,1,3380193456275,0,2,95,-911580652430,63,13930990589397,175,6,1,1864433910462,0,1,47,20254051506564,191,7,1,1994659717952,0,2,175,-911580652430,63,23629726757658,255,8,1,4518205181,0,2,191,15921132102168,127,27005402008752])) ++ ([261,3,1,5114401559247,0,1,5,13554615543,263,4,1,5109883354066,0,2,261,18072820724,7,18072820724,271,5,1,5105365148885,0,2,263,22591025905,15,22591025905,279,5,1,5105365148885,0,2,263,22591025905,23,22591025905,287,6,1,5235590956375,0,3,279,-781354844940,271,-781354844940] ++ ([31,27109231086,303,6,1,5235590956375,0,2,271,-781354844940,47,27109231086,319,7,1,5365816763865,0,3,303,-911580652430,287,-911580652430,63,31627436267,351,7,1,3245449443604,0,2,287,13930990589397,95,31627436267,383,8,1,3375675251094,0,3,351,-1041806459920,319,15921132102168,127,36145641448,431,7] ++ [1,1859915705281,0,2,303,23629726757658,175,31627436267,447,8,1,1990141512771,0,3,431,-1041806459920,319,27005402008752,191,36145641448,511,9,1,0,0,3,447,17911273614939,383,30381077259846,255,40663846629])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,261,263,271,279,287,303,319,351,383,431,447,511],28,511,-34907017616943,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4115224199166,0,31660123890419,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,261,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,4110705993985,0,31655605685238,[(0, 4518205181)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,261,263,271,279,287,303,319,351,383,431,447,511]⟩] [⟨2,4110705993985,0,31655605685238,[(0, 4518205181)],[2,3,7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,4106187788804,0,31646569274876,[(2, 9036410362),(1, 9036410362)],[3,7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5118919764428,0,34684765201748,[(1, -2016427540886)],[5,7,15,23,31,47,63,95,127,175,191,255,261,263,271,279,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5114401559247,0,34671210586205,[(5, 13554615543),(3, -3024641311329)],[7,15,23,31,47,63,95,127,175,191,255,263,271,279,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5109883354066,0,34653137765481,[(7, 18072820724)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,5109883354066,0,37424205242127,[(7, 18072820724)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5240109161556,0,38075334279577,[(23, -651129037450),(15, -651129037450)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,5240109161556,0,35304266802931,[(15, -651129037450)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,5370334969046,0,39591522706455,[(47, -781354844940),(31, -781354844940)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,3249967648785,0,26134485202951,[(31, 11940849076626)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,3380193456275,0,27046065855381,[(95, -911580652430),(63, 13930990589397)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,1864433910462,0,15050215296367,[(47, 20254051506564)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1994659717952,0,15961795948797,[(175, -911580652430),(63, 23629726757658)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨15,4518205181,0,40663846629,[(191, 15921132102168),(127, 27005402008752)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨16,5114401559247,0,39758502914366,[(5, 13554615543)],[261,263,271,279,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,5109883354066,0,39740430093642,[(261, 18072820724),(7, 18072820724)],[263,271,279,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,5105365148885,0,39717839067737,[(263, 22591025905),(15, 22591025905)],[271,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,5105365148885,0,42488906544383,[(263, 22591025905),(23, 22591025905)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,5235590956375,0,43270261389323,[(279, -781354844940),(271, -781354844940),(31, 27109231086)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,5235590956375,0,40499193912677,[(271, -781354844940),(47, 27109231086)],[303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,5365816763865,0,44916675623691,[(303, -911580652430),(287, -911580652430),(63, 31627436267)],[319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,3245449443604,0,29339270799926,[(287, 13930990589397),(95, 31627436267)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,3375675251094,0,30381077259846,[(351, -1041806459920),(319, 15921132102168),(127, 36145641448)],[383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,1859915705281,0,16869467155019,[(303, 23629726757658),(175, 31627436267)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,1990141512771,0,17911273614939,[(431, -1041806459920),(319, 27005402008752),(191, 36145641448)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 17911273614939),(383, 30381077259846),(255, 40663846629)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,261,263,271,279,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(27, 171, 749814390807888),(26, 64, -878834129590768),(25, 13, -199619238377559),(24, 80, -1961810056468883),(23, 26, -643092414699966),(22, 39, -1524415594598853),(21, 10, -382132793169891),(20, 20, -764265586339782),(19, 7, -262103887335828),(18, 7, -262103887335828),(17, 4, -149574662016772),(16, 1, -36905372337105),(15, 27, 12552960864780),(14, 12, -194900238674100),(13, 3, -53878595093049),(12, 15, -388681415818416),(11, 6, -157636404765726),(10, 9, -350954442442683),(9, 3, -114640749612741),(8, 6, -229281499225482),(7, 3, -112687362500391),(6, 3, -112687362500391),(5, 3, -112741580962563),(4, 1, -36918926952648),(3, 2, -69786926002800),(2, 1, -34902499411762),(1, 1, -34902499411762),(0, 1, -34907017616943)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07790

namespace NOTTKernel.R07790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07790

namespace NOTTKernel.R07790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07790

namespace NOTTKernel.R07790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07790

namespace NOTTKernel.R07790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07790

namespace NOTTKernel.R07790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07790

namespace NOTTKernel.R07790
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07790
