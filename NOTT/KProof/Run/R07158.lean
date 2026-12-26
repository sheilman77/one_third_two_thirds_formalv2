import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07158
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,63,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004191579865,[],[[318414985371400000,0,6,7],[23815981696420000,7,0,1],[20526538070030000,7,7,8],[119079908482100000000,26,8,20,177],[4657310960000000,1,0],[4657310960000000,1,1],[4657310960000000,1,2],[4657310960000000,1,3],[4657310960000000,1,4],[4657310960000000,1,5],[4657310960000000,1,6],[4657310960000000,1,7],[4657310960000000,1,8]]⟩
def wire : List Int := (([9,1,-20689082019437,25,0,0,0,2977735974569,0,0,1,1,1,3725848767,0,1,0,2974010125802,2,1,1,5358868413115,0,1,0,-2381132438546,3,2,1,2384858287313,0,2,2,5948020251604,1,-4762264877092,5,2,1,3260117671,0,1,1,931462192,7,3,1,2384392556217] ++ [0,2,5,-7143397315638,3,1397193288,11,3,1,2384392556217,0,1,3,1397193288,15,4,1,2383926825121,0,2,11,1862924384,7,1862924384,21,3,1,2794386575,0,1,5,1397193288,23,4,1,2383926825121,0,2,21,-9524529754184,7,1862924384,31,5,1,2893648197756,0,2]) ++ ([23,-2548606863175,15,-2548606863175,47,5,1,2383461094025,0,1,15,2328655480,63,6,1,2893182466660,0,2,47,-3058328235810,31,2794386576,79,5,1,2383461094025,0,1,15,2328655480,95,6,1,2893182466660,0,2,79,-3058328235810,31,2794386576,111,6,1,2382995362929,0,2,79,2794386576] ++ ([47,2794386576,127,7,1,2892716735564,0,3,111,-3568049608445,95,3260117672,63,3260117672,191,7,1,329875824831,0,1,63,21127296346517,255,8,1,329410093735,0,2,191,3725848768,127,20506453134632,287,6,1,2564238104021,0,1,31,1976460562410,319,7,1,2563772372925,0,2,287,3260117672] ++ [63,2305870656145,351,7,1,2563772372925,0,2,287,3260117672,95,2305870656145,383,8,1,2563306641829,0,3,351,3725848768,319,3725848768,127,2635280749880,447,8,1,465731096,0,2,319,23690602988346,191,2635280749880,511,9,1,0,0,3,447,4191579864,383,23069759776461,255,2964690843615])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511],25,511,-20689082019437,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2977735974569,0,14380400646418,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩] [⟨1,3725848767,0,11406390520616,[(0, 2974010125802)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,5358868413115,0,25859497781134,[(0, -2381132438546)],[2,3,7,11,15,23,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,2384858287313,0,19911477529530,[(2, 5948020251604),(1, -4762264877092)],[3,7,11,15,23,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3260117671,0,11405459058424,[(1, 931462192)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2384392556217,0,19910080336242,[(5, -7143397315638),(3, 1397193288)],[7,15,23,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2384392556217,0,19910080336242,[(3, 1397193288)],[11,15,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2383926825121,0,19908217411858,[(11, 1862924384),(7, 1862924384)],[15,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2794386575,0,11404061865136,[(5, 1397193288)],[21,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2383926825121,0,20928591619320,[(21, -9524529754184),(7, 1862924384)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,2893648197756,0,23477198482495,[(23, -2548606863175),(15, -2548606863175)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,2383461094025,0,19905888756378,[(15, 2328655480)],[47,63,111,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,2893182466660,0,23474404095919,[(47, -3058328235810),(31, 2794386576)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2383461094025,0,19905888756378,[(15, 2328655480)],[79,95,111,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,2893182466660,0,23474404095919,[(79, -3058328235810),(31, 2794386576)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,2382995362929,0,19903094369802,[(79, 2794386576),(47, 2794386576)],[111,127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,2892716735564,0,23471143978247,[(111, -3568049608445),(95, 3260117672),(63, 3260117672)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨17,329875824831,0,2639472329744,[(63, 21127296346517)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,329410093735,0,2964690843615,[(191, 3725848768),(127, 20506453134632)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,2564238104021,0,23076745742901,[(31, 1976460562410)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,2563772372925,0,23073485625229,[(287, 3260117672),(63, 2305870656145)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,2563772372925,0,23073485625229,[(287, 3260117672),(95, 2305870656145)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,2563306641829,0,23069759776461,[(351, 3725848768),(319, 3725848768),(127, 2635280749880)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,465731096,0,4191579864,[(319, 23690602988346),(191, 2635280749880)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 4191579864),(383, 23069759776461),(255, 2964690843615)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(24, 173, 110536342835923),(23, 37, 33071184036128),(22, 84, -1832286845533524),(21, 23, -506527102685107),(20, 23, -506527102685107),(19, 9, -200876971569904),(18, 52, -182426829212353),(17, 14, -42179512509043),(16, 38, -919544697702078),(15, 10, -208032162191882),(14, 14, -337961661360281),(13, 5, -104030053028821),(12, 14, -337961661360281),(11, 5, -104030053028821),(10, 9, -218665116631594),(9, 4, -91685958556798),(8, 1, -17712743238155),(7, 5, -104041696306221),(6, 2, -39596736590530),(5, 3, -64454274337611),(4, 1, -17714140431443),(3, 2, -39599530977106),(2, 1, -23070214457983),(1, 1, -17715071893635),(0, 1, -20689082019437)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,16,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07158

namespace NOTTKernel.R07158
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07158

namespace NOTTKernel.R07158
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07158

namespace NOTTKernel.R07158
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07158

namespace NOTTKernel.R07158
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07158

namespace NOTTKernel.R07158
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07158

namespace NOTTKernel.R07158
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,63,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07158
