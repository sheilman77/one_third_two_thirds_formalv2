import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07081
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005346424678,[],[[882017579025500000,0,0,1],[4007856075310000,7,0,1],[1370767399000000,4,4,5],[3508376467020000,7,5,6],[20724664076100000000,25,6,20,157],[7637749540000000,1,0],[7637749540000000,1,1],[7637749540000000,1,2],[7637749540000000,1,3],[7637749540000000,1,4],[7637749540000000,1,5],[7637749540000000,1,6]]⟩
def wire : List Int := (([7,1,-5896908084065,22,0,0,0,519454968949,0,0,1,1,1,18290323713,0,1,0,501164645236,2,1,1,1006677498614,0,1,0,8332953260590,3,2,1,505512853378,0,2,2,1002329290472,1,-974445059330,5,2,1,18524467426,0,1,1,-468287426,7,3,1,505746997091] ++ [0,2,5,-1461667588995,3,-702431139,11,3,1,504749078424,0,1,3,2291324862,15,4,1,505981140804,0,2,11,-4928249520,7,-936574852,21,3,1,3055099816,0,1,5,46408102830,23,4,1,490277629481,0,2,21,-1948890118660,7,61877470440,31,5,1,490511773194,0,2]) ++ ([23,-1170718565,15,77346838050,47,5,1,79888777384,0,1,15,2130461817100,63,6,1,64419409774,0,2,47,92816205660,31,2556554180520,66,2,1,942258088840,0,1,2,128838819548,67,3,1,441093443604,0,2,66,1503493935708,3,193258229322,71,4,1,441327587317,0,2,67,-936574852] ++ ([7,257677639096,75,4,1,440329668650,0,2,67,3055099816,11,257677639096,79,5,1,441561731030,0,3,75,-6160311900,71,-1170718565,15,322097048870,87,5,1,425858219707,0,2,71,77346838050,23,322097048870,95,6,1,426092363420,0,3,87,-1404862278,79,92816205660,31,386516458644,111,6] ++ [1,15469367610,0,2,79,2556554180520,47,386516458644,127,7,1,0,0,3,111,108285573270,95,2982646543940,63,450935868418])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,66,67,71,75,79,87,95,111,127],22,127,-5896908084065,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,519454968949,0,1604533672353,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,66,67,71,75,79,87,95,111,127]⟩] [⟨1,18290323713,0,1103369027117,[(0, 501164645236)],[1,3,5,7,11,15,21,23,31,47,63,67,71,75,79,87,95,111,127]⟩]) (HAppend.hAppend [⟨2,1006677498614,0,3624956214828,[(0, 8332953260590)],[2,3,7,11,15,23,31,47,63,66,67,71,75,79,87,95,111,127]⟩] [⟨3,505512853378,0,2622626924356,[(2, 1002329290472),(1, -974445059330)],[3,7,11,15,23,31,47,63,67,71,75,79,87,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,18524467426,0,1103837314543,[(1, -468287426)],[5,7,15,21,23,31,47,63,71,79,87,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,505746997091,0,2624327274162,[(5, -1461667588995),(3, -702431139)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,504749078424,0,2620335599494,[(3, 2291324862)],[11,15,31,47,63,75,79,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,505981140804,0,2625263849014,[(11, -4928249520),(7, -936574852)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,3055099816,0,1057429211713,[(5, 46408102830)],[21,23,31,63,87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,490277629481,0,3006319330373,[(21, -1948890118660),(7, 61877470440)],[23,31,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,490511773194,0,3007490048938,[(23, -1170718565),(15, 77346838050)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,79888777384,0,494802031914,[(15, 2130461817100)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,64419409774,0,450935868418,[(47, 92816205660),(31, 2556554180520)],[63,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨13,942258088840,0,4165228477414,[(2, 128838819548)],[66,67,71,75,79,87,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨14,441093443604,0,2661734541706,[(66, 1503493935708),(3, 193258229322)],[67,71,75,79,87,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,441327587317,0,2663669035225,[(67, -936574852),(7, 257677639096)],[71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,440329668650,0,2658679441890,[(67, 3055099816),(11, 257677639096)],[75,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,441561731030,0,2664839753790,[(75, -6160311900),(71, -1170718565),(15, 322097048870)],[79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,425858219707,0,2981241681662,[(71, 77346838050),(23, 322097048870)],[87,95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,426092363420,0,2982646543940,[(87, -1404862278),(79, 92816205660),(31, 386516458644)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,15469367610,0,108285573270,[(79, 2556554180520),(47, 386516458644)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(111, 108285573270),(95, 2982646543940),(63, 450935868418)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,66,67,71,75,79,87,95,111]⟩
def initial : Sparse.Cells := [(21, 70, 59855315278334),(20, 21, 21223000911822),(19, 35, -66488691755477),(18, 10, -22649484972370),(17, 16, -19535761541494),(16, 5, -879630444535),(15, 6, -7497794656695),(14, 3, 1523080359263),(13, 1, 2564883996073),(12, 14, -7858722112433),(11, 5, -2078686728224),(10, 9, -29253104037189),(9, 4, -16904159539455),(8, 1, -5349803623425),(7, 5, -12730995813724),(6, 2, -2927231381438),(5, 3, -9791098208690),(4, 1, -5396211726255),(3, 2, -2931814031162),(2, 1, 2436045176525),(1, 1, -5395743438829),(0, 1, -5896908084065)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,43,45,47,48,49,52,72,73,78,86,87,88,92,94,95]
def hB000P00000_2 : List Nat := [97,98,99,102,103,121,122,126,134,135,136,143,144,145,150,151,159,160,161,168,169,170,178,179,180]
def batchB000 : List Choice := [⟨1,181,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,75,[1,2,20,21,25,33,34,39,40,41,45,46,54,55,56,63,64,65,73,74]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]
def batchB007 : List Choice := [⟨21,31,[1,2,10,11,12,19,20,21,28,29,30]⟩,⟨23,3,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB007))⟩
end NOTTKernel.R07081

namespace NOTTKernel.R07081
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07081

namespace NOTTKernel.R07081
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07081

namespace NOTTKernel.R07081
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07081

namespace NOTTKernel.R07081
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 19, 711815925634571888821261831160922376718365713728683788314545825052535007177363682196125640889046078867029100985615151074084473191502330263378362132742990864153419723894008537903191983409039532604205043403003883919793263173592417653919823008634825039590535373476223439258158101323085445697679408740718550819466528352424001559975091920953348369143784453201653311801785837722736248198940596985889977181530713827615509930541211865067974549966634398354893932439489410023667991178805089558674244509568773514071182483148998154284364974410675513424979887041348331145051392024264014001750348558569957960359068535104464021183897296330882314261)] 11 81808474908541414800507400139839489)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 19, 13400089419009366878723903837748133641548250657571350145623315678691977440469758754049729462039629666952945165944772520757010865535393456063770905922435633146580573160347809722892080470318261886439424146142195338783239746474331796379944509547310752065309184534444544611593167120091305094854792428925118540180999026910827095954197985011158886678788731817158103317835872915108475080966211782232727657505518796396412814280211328575952661202597260841368181068568422597078141960420158993484784771481370719047100190222833526869944275122505288194792089487865000854143244164639863726467491699302136872141852541616770075445122215363968968705205210377458045929881621)] 1 63),(Sparse.frame 127 [(1125899906842624, 19, 711815925634571888821261831160922376718365713728683788314545825052535007177363682196125640889046078867029100985615151074084473191502330263378362132742990864153419723894008537903191983409039532604205043403003883919793263173592417653919823008634825039590535373476223439258158101323085445697679408740718550819466528352424001559975091920953348369143784453201653311801785837722736248198940596985889977181530713827615509930541211865067974549966634398354893932439489410023667991178805089558674244509568773514071182483148998154284364974410675513424979887041348331145051392024264014001750348558569957960359068535104464021183897296330882314261)] 10 39945544388936237695560253974531)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 181 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 85 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07081

namespace NOTTKernel.R07081
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07081

namespace NOTTKernel.R07081
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07081

namespace NOTTKernel.R07081
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07081

namespace NOTTKernel.R07081
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB007))
end NOTTKernel.R07081

namespace NOTTKernel.R07081
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07081
