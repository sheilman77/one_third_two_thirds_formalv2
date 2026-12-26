import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,63,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007309439343,[],[[11405678843640000,7,0,1],[105576087895900000,2,4,5],[114056788436400000,4,6,7],[23552528310720000,7,7,8],[162604482114100000000,26,8,20,177],[8121599270000000,1,0],[8121599270000000,1,1],[8121599270000000,1,2],[8121599270000000,1,3],[8121599270000000,1,4],[8121599270000000,1,5],[8121599270000000,1,6],[8121599270000000,1,7],[8121599270000000,1,8]]⟩
def wire : List Int := (([9,1,-25815858920448,23,0,0,0,3542887229281,0,0,1,1,1,2118019037332,0,1,0,1424868191949,2,1,1,4682642953718,0,1,0,-1139755724437,3,2,1,3257774761769,0,2,2,2849736383898,1,-2279511448874,5,2,1,2117206877405,0,1,1,1624319854,7,3,1,3256962601842] ++ [0,2,5,-3419267173311,3,2436479781,11,3,1,3256962601842,0,1,3,2436479781,15,4,1,3256150441915,0,2,11,3248639708,7,3248639708,21,3,1,4872959560,0,1,5,6337001753535,23,4,1,1144628683997,0,2,21,-4559022897748,7,8449335671380,31,5,1,1226849866052,0,2]) ++ ([23,-411105910275,15,10146502879315,43,4,1,5367672199833,0,1,11,-8442838391964,47,5,1,5952258131069,0,2,43,-2922929656180,15,-13480538445770,63,6,1,4005990897188,0,2,47,11677603403286,31,-16674846186816,95,6,1,2436479780,0,1,31,7346480317632,127,7,1,2781577510916,0,2,95,-19453987217952] ++ ([63,8570893703904,191,7,1,2122062357409,0,1,63,13187499778453,255,8,1,897648971137,0,2,191,9795307090176,127,15071428318232,303,6,1,5054609159932,0,1,47,5385893826822,319,7,1,3108341926051,0,2,303,13623870637167,63,6283542797959,383,8,1,1883928539779,0,2,319,9795307090176,127,7181191769096] ++ [447,8,1,1224413386272,0,2,319,15071428318232,191,7181191769096,511,9,1,0,0,3,447,11019720476448,383,16955356858011,255,8078840740233])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,303,319,383,447,511],23,511,-25815858920448,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3542887229281,0,13836127615460,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,303,319,383,447,511]⟩] [⟨1,2118019037332,0,12411259423511,[(0, 1424868191949)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,4682642953718,0,21933164782929,[(0, -1139755724437)],[2,3,7,11,15,23,31,43,47,63,95,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend [⟨3,3257774761769,0,19083428399031,[(2, 2849736383898),(1, -2279511448874)],[3,7,11,15,23,31,43,47,63,95,127,191,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2117206877405,0,12409635103657,[(1, 1624319854)],[5,7,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3256962601842,0,19080991919250,[(5, -3419267173311),(3, 2436479781)],[7,15,23,31,47,63,95,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3256962601842,0,21192513677168,[(3, 2436479781)],[11,15,31,43,47,63,95,127,191,255,303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3256150441915,0,21189265037460,[(11, 3248639708),(7, 3248639708)],[15,31,47,63,95,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,4872959560,0,6072633350122,[(5, 6337001753535)],[21,23,31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1144628683997,0,10631656247870,[(21, -4559022897748),(7, 8449335671380)],[23,31,63,95,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1226849866052,0,11042762158145,[(23, -411105910275),(15, 10146502879315)],[31,63,95,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,5367672199833,0,39816321355968,[(11, -8442838391964)],[43,47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5952258131069,0,42739251012148,[(43, -2922929656180),(15, -13480538445770)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,4005990897188,0,31061647608862,[(47, 11677603403286),(31, -16674846186816)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,2436479780,0,3696281840513,[(31, 7346480317632)],[95,127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,2781577510916,0,23150269058465,[(95, -19453987217952),(63, 8570893703904)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,2122062357409,0,17874147830409,[(63, 13187499778453)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,897648971137,0,8078840740233,[(191, 9795307090176),(127, 15071428318232)],[255,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨18,5054609159932,0,39715019431847,[(47, 5385893826822)],[303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,3108341926051,0,26091148794680,[(303, 13623870637167),(63, 6283542797959)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨20,1883928539779,0,16955356858011,[(319, 9795307090176),(127, 7181191769096)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,1224413386272,0,11019720476448,[(319, 15071428318232),(191, 7181191769096)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 11019720476448),(383, 16955356858011),(255, 8078840740233)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,303,319,383,447]⟩
def initial : Sparse.Cells := [(22, 128, 99638465910979),(21, 39, -353418927426159),(20, 48, -749063085230256),(19, 23, -531298474317980),(18, 7, -232539884357194),(17, 41, -372738219548159),(16, 16, -283662372733051),(15, 25, -622586468213724),(14, 9, -89972513326321),(13, 16, -494662369188299),(12, 7, -270241141144948),(11, 2, -67657184262726),(10, 9, -156090836185009),(9, 4, -75843521599472),(8, 1, -18052364655110),(7, 5, -129335405341012),(6, 2, -50771507478798),(5, 3, -78580141060754),(4, 1, -24389366408645),(3, 2, -50776380438360),(2, 1, -26955614644885),(1, 1, -24390990728499),(0, 1, -25815858920448)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,82,[]⟩]
def batchB001 : List Choice := [⟨2,32,[]⟩,⟨3,31,[]⟩]
def batchB003 : List Choice := [⟨5,51,[]⟩,⟨7,18,[]⟩,⟨11,13,[]⟩,⟨15,8,[]⟩]
def batchB007 : List Choice := [⟨21,31,[]⟩,⟨23,12,[]⟩,⟨31,6,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R07069

namespace NOTTKernel.R07069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07069

namespace NOTTKernel.R07069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07069

namespace NOTTKernel.R07069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07069

namespace NOTTKernel.R07069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07069

namespace NOTTKernel.R07069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07069

namespace NOTTKernel.R07069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07069

namespace NOTTKernel.R07069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07069

namespace NOTTKernel.R07069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R07069

namespace NOTTKernel.R07069
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,63,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07069
