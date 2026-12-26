import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,23,151],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035764204635,[],[[30593913660920000,7,5,6],[341364071818000000,4,6,7],[182285577203000000000,5,4,7],[32353289414920000000,1,8],[113327197548000000000,5,7,8],[39738005150000000,1,0],[39738005150000000,1,1],[39738005150000000,1,2],[39738005150000000,1,3],[39738005150000000,1,4],[39738005150000000,1,5],[39738005150000000,1,6],[39738005150000000,1,7]]⟩
def wire : List Int := (([9,7,-31357498503123,33,0,0,0,3267119345610,0,0,1,1,0,3263145545095,0,1,0,3973800515,2,1,0,3263145545095,0,1,0,3973800515,3,2,1,3259171744580,0,2,2,7947601030,1,7947601030,5,2,1,4450382090109,0,1,1,-2374473090028,7,3,1,4446408289594] ++ ([0,2,5,11921401545,3,-3561709635042,11,3,1,3255197944065,0,1,3,11921401545,15,4,1,4442434489079,0,2,11,-4748946180056,7,15895202060,21,3,1,4081837135188,0,1,5,1105634864763,23,4,1,4439703576505,0,2,21,-1431465765268,7,26818852356,31,5,1,4435729775990,0,2] ++ [23,19869002575,15,33523565445,47,5,1,618657598430,0,1,15,19118884453245,63,6,1,611952885341,0,2,47,40228278534,31,22942661343894,69,3,1,3843645893223,0,1,5,1820208590658,71,4,1,3839672092708,0,2,69,15895202060,7,2426944787544,79,5,1,3835698292193,0,2,71,19869002575])) ++ (([15,3033680984430,85,4,1,3475100938302,0,2,69,1474179819684,21,2426944787544,87,5,1,3832967379619,0,3,85,-1789332206585,71,33523565445,23,3033680984430,95,6,1,3828993579104,0,3,87,23842803090,79,40228278534,31,3640417181316,111,6,1,11921401544,0,2,79,22942661343894,47,3640417181316,127,7] ++ [1,5216688455,0,3,111,46932991623,95,26766438234543,63,4247153378202,151,5,1,7556488631994,0,1,23,-15583925277445,159,6,1,7552514831479,0,2,151,23842803090,31,-18700710332934,191,7,1,3728737940830,0,2,159,26766438234543,63,-21817495388423,215,6,1,6949752435108,0,2,151,3640417181316,87,-18700710332934]) ++ ([223,7,1,6945778634593,0,3,215,27816603605,159,4247153378202,95,-21817495388423,255,8,1,3122001743944,0,3,223,30590215125192,191,4853889575088,127,-24934280443912,407,6,1,4434486888050,0,1,151,18732010463664,415,7,1,4430513087535,0,2,407,27816603605,159,21854012207608,447,8,1,606736196886,0,2] ++ [415,30590215125192,191,24976013951552,471,7,1,3827750691164,0,2,407,4247153378202,215,21854012207608,479,8,1,3823776890649,0,3,471,31790404120,415,4853889575088,223,24976013951552,511,9,1,0,0,3,479,34413992015841,447,5460625771974,255,28098015695496])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,407,415,447,471,479,511],33,511,-31357498503123,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3267119345610,0,21244866500802,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,407,415,447,471,479,511]⟩] (HAppend.hAppend [⟨1,3263145545095,0,21240892700287,[(0, 3973800515)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,407,415,447,471,479,511]⟩] [⟨2,3263145545095,0,21240892700287,[(0, 3973800515)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,407,415,447,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3259171744580,0,21232945099257,[(2, 7947601030),(1, 7947601030)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,407,415,447,471,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4450382090109,0,25997786481373,[(1, -2374473090028)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,407,415,447,471,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4446408289594,0,25985865079828,[(5, 11921401545),(3, -3561709635042)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,407,415,447,471,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,3255197944065,0,21221023697712,[(3, 11921401545)],[11,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4442434489079,0,25969969877768,[(11, -4748946180056),(7, 15895202060)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,4081837135188,0,28941953210987,[(5, 1105634864763)],[21,23,31,63,85,87,95,127,151,159,191,215,223,255,407,415,447,471,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4439703576505,0,30373418976255,[(21, -1431465765268),(7, 26818852356)],[23,31,63,87,95,127,151,159,191,215,223,255,407,415,447,471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4435729775990,0,30353549973680,[(23, 19869002575),(15, 33523565445)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,618657598430,0,6851085424523,[(15, 19118884453245)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,611952885341,0,7410888629786,[(47, 40228278534),(31, 22942661343894)],[63,127,191,255,447,511]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3843645893223,0,26189093791736,[(5, 1820208590658)],[69,71,79,85,87,95,111,127,215,223,255,471,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,3839672092708,0,26173198589676,[(69, 15895202060),(7, 2426944787544)],[71,79,87,95,111,127,215,223,255,471,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,3835698292193,0,26153329587101,[(71, 19869002575),(15, 3033680984430)],[79,95,111,127,223,255,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨16,3475100938302,0,28164684082632,[(69, 1474179819684),(21, 2426944787544)],[85,87,95,127,215,223,255,471,479,511]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,3832967379619,0,29954016289217,[(85, -1789332206585),(71, 33523565445),(23, 3033680984430)],[87,95,127,215,223,255,471,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,3828993579104,0,29930173486127,[(87, 23842803090),(79, 40228278534),(31, 3640417181316)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,11921401544,0,3210668243207,[(79, 22942661343894),(47, 3640417181316)],[111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,5216688455,0,3163735251584,[(111, 46932991623),(95, 26766438234543),(63, 4247153378202)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,7556488631994,0,54810667964435,[(23, -15583925277445)],[151,159,191,215,223,255,407,415,447,471,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,7552514831479,0,57203077958069,[(151, 23842803090),(31, -18700710332934)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,3728737940830,0,30436639723526,[(159, 26766438234543),(63, -21817495388423)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨24,6949752435108,0,56299794627569,[(151, 3640417181316),(87, -18700710332934)],[215,223,255,471,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,6945778634593,0,58688230820688,[(215, 27816603605),(159, 4247153378202),(95, -21817495388423)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,3122001743944,0,28098015695496,[(223, 30590215125192),(191, 4853889575088),(127, -24934280443912)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 151 (default : Site)) [⟨27,4434486888050,0,36078657500771,[(151, 18732010463664)],[407,415,447,471,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,4430513087535,0,36050840897166,[(407, 27816603605),(159, 21854012207608)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,606736196886,0,5460625771974,[(415, 30590215125192),(191, 24976013951552)],[447,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨30,3827750691164,0,34445782419961,[(407, 4247153378202),(215, 21854012207608)],[471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,3823776890649,0,34413992015841,[(471, 31790404120),(415, 4853889575088),(223, 24976013951552)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(479, 34413992015841),(447, 5460625771974),(255, 28098015695496)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,407,415,447,471,479]⟩
def initial : Sparse.Cells := [(32, 272, 1069004315462442),(31, 90, -2368502148994636),(30, 18, -491836659788782),(29, 44, -151978891307371),(28, 17, -521654097217642),(27, 4, -124911681255528),(26, 138, -3625567625606545),(25, 55, -2811780509374228),(24, 14, -689869762952574),(23, 27, -824710827909897),(22, 13, -680955841075438),(21, 4, -199839723110184),(20, 56, -406273433876284),(19, 14, -143909704337974),(18, 28, -885667460837468),(17, 10, -317584605238314),(16, 2, -60629027522623),(15, 9, -288541996587496),(14, 4, -128141709501617),(13, 1, -31907789201978),(12, 14, -186273748445596),(11, 5, -80053745752104),(10, 9, -312905096181208),(9, 4, -137504022000404),(8, 1, -32622362927873),(7, 5, -175648168018329),(6, 2, -62667311400066),(5, 3, -103530649864331),(4, 1, -33727997792636),(3, 2, -62691154203156),(2, 1, -31353524702608),(1, 1, -31353524702608),(0, 1, -31357498503123)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,64,[]⟩]
def batchB001 : List Choice := [⟨5,32,[]⟩,⟨7,28,[]⟩]
def batchB003 : List Choice := [⟨11,38,[]⟩,⟨15,30,[]⟩,⟨21,10,[]⟩,⟨23,8,[]⟩]
def batchB007 : List Choice := [⟨31,6,[]⟩,⟨47,20,[]⟩,⟨63,4,[]⟩,⟨69,10,[]⟩,⟨71,8,[]⟩,⟨79,6,[]⟩,⟨85,4,[]⟩,⟨87,3,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨471,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R09034

namespace NOTTKernel.R09034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09034

namespace NOTTKernel.R09034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09034

namespace NOTTKernel.R09034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09034

namespace NOTTKernel.R09034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09034

namespace NOTTKernel.R09034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09034

namespace NOTTKernel.R09034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09034

namespace NOTTKernel.R09034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09034

namespace NOTTKernel.R09034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R09034

namespace NOTTKernel.R09034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,23,151],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09034
