import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07795
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004646269917,[],[[678931269818200000,0,6,7],[14228034749490000,7,7,8],[89394191343450000000,26,8,20,177],[5162522130000000,1,0],[5162522130000000,1,1],[5162522130000000,1,2],[5162522130000000,1,3],[5162522130000000,1,4],[5162522130000000,1,5],[5162522130000000,1,6],[5162522130000000,1,7],[5162522130000000,1,8]]⟩
def wire : List Int := (([9,1,-17643908824172,22,0,0,0,1792530096785,0,0,1,1,1,1792013844572,0,1,0,516252213,2,1,1,1792013844572,0,1,0,516252213,3,2,1,1791497592359,0,2,2,1032504426,1,1032504426,5,2,1,1791497592359,0,1,1,1032504426,7,3,1,1790981340146] ++ [0,2,5,1548756639,3,1548756639,15,4,1,1790465087933,0,1,7,2065008852,23,4,1,1790465087933,0,1,7,2065008852,31,5,1,1789948835720,0,2,23,2581261065,15,2581261065,47,5,1,2143586639419,0,1,15,-1765607757430,63,6,1,2143070387206,0,2,47,3097513278]) ++ ([31,-2118729308916,95,6,1,1789432583507,0,1,31,3097513278,127,7,1,2142554134993,0,2,95,-2471850860402,63,3613765491,175,6,1,366629108559,0,1,47,17451057883342,191,7,1,366112856346,0,2,175,3613765491,63,19228015414202,255,8,1,365596604133,0,2,191,4130017704,127,14215660246880] ++ ([303,6,1,1777990035286,0,1,47,2193579624798,319,7,1,1777473783073,0,2,303,3613765491,63,2559176228931,383,8,1,1776957530860,0,2,319,4130017704,127,2924772833064,431,7,1,1032504426,0,2,303,19228015414202,175,2559176228931,447,8,1,516252213,0,3,431,4130017704,319,21004972945062] ++ [191,2924772833064,511,9,1,0,0,3,447,4646269917,383,15992617777740,255,3290369437197])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,303,319,383,431,447,511],22,511,-17643908824172,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1792530096785,0,15045020120148,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩] [⟨1,1792013844572,0,15044503867935,[(0, 516252213)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩]) (HAppend.hAppend [⟨2,1792013844572,0,15044503867935,[(0, 516252213)],[2,3,7,15,23,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend [⟨3,1791497592359,0,15043471363509,[(2, 1032504426),(1, 1032504426)],[3,7,15,23,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1791497592359,0,15043471363509,[(1, 1032504426)],[5,7,15,23,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,1790981340146,0,15041922606870,[(5, 1548756639),(3, 1548756639)],[7,15,23,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,1790465087933,0,15039857598018,[(7, 2065008852)],[15,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1790465087933,0,15039857598018,[(7, 2065008852)],[23,31,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,1789948835720,0,15037276336953,[(23, 2581261065),(15, 2581261065)],[31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2143586639419,0,17512740962846,[(15, -1765607757430)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,2143070387206,0,17509643449568,[(47, 3097513278),(31, -2118729308916)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,1789432583507,0,15034178823675,[(31, 3097513278)],[95,127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,2142554134993,0,17506029684077,[(95, -2471850860402),(63, 3613765491)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨13,366629108559,0,2567952516552,[(47, 17451057883342)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,366112856346,0,2929419102981,[(175, 3613765491),(63, 19228015414202)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,365596604133,0,3290369437197,[(191, 4130017704),(127, 14215660246880)],[255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨16,1777990035286,0,16000361560935,[(47, 2193579624798)],[303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,1777473783073,0,15996747795444,[(303, 3613765491),(63, 2559176228931)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,1776957530860,0,15992617777740,[(319, 4130017704),(127, 2924772833064)],[383,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1032504426,0,8776287621,[(303, 19228015414202),(175, 2559176228931)],[431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,516252213,0,4646269917,[(431, 4130017704),(319, 21004972945062),(191, 2924772833064)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 4646269917),(383, 15992617777740),(255, 3290369437197)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,303,319,383,431,447]⟩
def initial : Sparse.Cells := [(21, 84, 48672355857036),(20, 30, 80199016613574),(19, 6, 7869363096987),(18, 27, -458731001153829),(17, 12, -205322031685110),(16, 3, -51632323304022),(15, 27, -93575702503518),(14, 12, -9530044242039),(13, 3, -5859888528390),(12, 15, -297330122177127),(11, 6, -105798405166194),(10, 9, -176733135737940),(9, 3, -58213062178416),(8, 6, -105816990245862),(7, 3, -52916238906126),(6, 3, -52916238906126),(5, 3, -52922433932682),(4, 1, -17642360067533),(3, 2, -35284720135066),(2, 1, -17643392571959),(1, 1, -17643392571959),(0, 1, -17643908824172)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,11,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,8,[]⟩,⟨15,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨95,3,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07795

namespace NOTTKernel.R07795
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07795

namespace NOTTKernel.R07795
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07795

namespace NOTTKernel.R07795
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07795

namespace NOTTKernel.R07795
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07795

namespace NOTTKernel.R07795
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07795

namespace NOTTKernel.R07795
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07795
