import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,63,11],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005483420470,[],[[558544220544600000,0,4,5],[35463969123200000,2,4,5],[126738854251500000,4,6,7],[11297585659570000,7,7,8],[2616262607238000000,32,8,500,5119,10238,5],[6092689410000000,1,0],[6092689410000000,1,1],[6092689410000000,1,2],[6092689410000000,1,3],[6092689410000000,1,4],[6092689410000000,1,5],[6092689410000000,1,6],[6092689410000000,1,7],[6092689410000000,1,8]]⟩
def wire : List Int := (([9,7,-13715367193321,26,0,0,0,1313614724085,0,0,1,1,0,1313005455144,0,1,0,609268941,2,1,0,1313005455144,0,1,0,609268941,3,2,1,1312396186203,0,2,2,1218537882,1,1218537882,5,2,1,1312396186203,0,1,1,1218537882,7,3,1,1311786917262] ++ ([0,2,5,1827806823,3,1827806823,11,3,1,1592588408831,0,1,3,-840576667884,15,4,1,1591979139890,0,2,11,2437075764,7,-1120768890512,21,3,1,602507534798,0,1,5,2129665954215,23,4,1,601898265857,0,2,21,2437075764,7,2839554605620,31,5,1,882090488485,0,2] ++ [23,-1400961113140,15,3549443257025,47,5,1,2392915139309,0,1,15,1580762208351,63,6,1,1775292373800,0,2,47,3705736593054,31,-5359211311890,111,6,1,1032651441958,0,1,47,8161582184106,127,7,1,415028676449,0,2,111,4323359358563,63,9521845881457,191,7,1,1539245703954,0,1,63,1652326688922])) ++ ([255,8,1,178982006603,0,2,191,10882109578808,127,1888373358768,267,4,1,1413606402228,0,1,11,715928026412,271,5,1,1412997133287,0,2,267,3046344705,15,894910033015,287,6,1,703108481882,0,2,271,4259331908430,31,1073892039618,303,6,1,2213933132706,0,2,271,779826208932,47,1073892039618] ++ ([319,7,1,1596310367197,0,3,303,4323359358563,287,-6252413197205,63,1252874046221,367,7,1,853669435355,0,2,303,9521845881457,111,1252874046221,383,8,1,236046669846,0,3,367,4940982124072,319,10882109578808,127,1431856052824,447,8,1,1360263697351,0,2,319,1888373358768,191,1431856052824,511,9,1,0] ++ [0,3,447,12242373276159,383,2124420028614,255,1610838059427])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255,267,271,287,303,319,367,383,447,511],26,511,-13715367193321,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1313614724085,0,8394815711424,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255,267,271,287,303,319,367,383,447,511]⟩] (HAppend.hAppend [⟨1,1313005455144,0,8394206442483,[(0, 609268941)],[1,3,5,7,11,15,21,23,31,47,63,111,127,191,255,267,271,287,303,319,367,383,447,511]⟩] [⟨2,1313005455144,0,9103485824947,[(0, 609268941)],[2,3,7,11,15,23,31,47,63,111,127,191,255,267,271,287,303,319,367,383,447,511]⟩])) (HAppend.hAppend [⟨3,1312396186203,0,9102267287065,[(2, 1218537882),(1, 1218537882)],[3,7,11,15,23,31,47,63,111,127,191,255,267,271,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1312396186203,0,8392987904601,[(1, 1218537882)],[5,7,15,21,23,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1311786917262,0,9100439480242,[(5, 1827806823),(3, 1827806823)],[7,15,23,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,1592588408831,0,11213726320551,[(3, -840576667884)],[11,15,31,47,63,111,127,191,255,267,271,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1591979139890,0,11211289244787,[(11, 2437075764),(7, -1120768890512)],[15,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,602507534798,0,6263321950386,[(5, 2129665954215)],[21,23,31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,601898265857,0,6260884874622,[(21, 2437075764),(7, 2839554605620)],[23,31,63,127,191,255,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,882090488485,0,7661845987762,[(23, -1400961113140),(15, 3549443257025)],[31,63,127,191,255,287,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,2392915139309,0,15984152960864,[(15, 1580762208351)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,1775292373800,0,13021057299652,[(47, 3705736593054),(31, -5359211311890)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,1032651441958,0,7822570776758,[(47, 8161582184106)],[111,127,255,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,415028676449,0,3499211418195,[(111, 4323359358563),(63, 9521845881457)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨15,1539245703954,0,12492947638235,[(63, 1652326688922)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,178982006603,0,1610838059427,[(191, 10882109578808),(127, 1888373358768)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨17,1413606402228,0,11016494663352,[(11, 715928026412)],[267,271,287,303,319,367,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,1412997133287,0,11013448318647,[(267, 3046344705),(15, 894910033015)],[271,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,703108481882,0,6754116410217,[(271, 4259331908430),(31, 1073892039618)],[287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,2213933132706,0,16587248034143,[(271, 779826208932),(47, 1073892039618)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,1596310367197,0,13006529607422,[(303, 4323359358563),(287, -6252413197205),(63, 1252874046221)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨22,853669435355,0,7065402152686,[(303, 9521845881457),(111, 1252874046221)],[367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,236046669846,0,2124420028614,[(367, 4940982124072),(319, 10882109578808),(127, 1431856052824)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,1360263697351,0,12242373276159,[(319, 1888373358768),(191, 1431856052824)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 12242373276159),(383, 2124420028614),(255, 1610838059427)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,111,127,191,255,267,271,287,303,319,367,383,447]⟩
def initial : Sparse.Cells := [(25, 167, 113727653616414),(24, 56, -624877699618402),(23, 78, -105111647752188),(22, 17, -56027833831603),(21, 42, -546311397089404),(20, 12, -151665277234680),(19, 16, -162971515667596),(18, 7, -96796532569252),(17, 2, -27676376055940),(16, 33, -60718320670883),(15, 14, -177923968336790),(14, 19, -71022980253997),(13, 5, -24889077405512),(12, 14, -201056541981698),(11, 5, -65696988326042),(10, 9, -105655334813916),(9, 4, -44197907278684),(8, 1, -11583873432283),(7, 5, -73600799367797),(6, 2, -29108232108764),(5, 3, -41135134739025),(4, 1, -13713539386498),(3, 2, -27427078772996),(2, 1, -13714757924380),(1, 1, -13714757924380),(0, 1, -13715367193321)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,39,[]⟩,⟨5,38,[]⟩]
def batchB002 : List Choice := [⟨7,21,[]⟩,⟨11,6,[]⟩,⟨15,4,[]⟩,⟨21,29,[26]⟩,⟨23,18,[15]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def batchB013 : List Choice := [⟨255,1,[]⟩,⟨267,3,[]⟩,⟨271,2,[]⟩,⟨287,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB013))⟩
end NOTTKernel.R09615

namespace NOTTKernel.R09615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09615

namespace NOTTKernel.R09615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09615

namespace NOTTKernel.R09615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09615

namespace NOTTKernel.R09615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09615

namespace NOTTKernel.R09615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09615

namespace NOTTKernel.R09615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09615

namespace NOTTKernel.R09615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB013))
end NOTTKernel.R09615

namespace NOTTKernel.R09615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,63,11],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09615
