import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,15,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090910447200,[],[[48582991278490000,7,4,5],[2947655502020000000,1,6],[27396592279590000000,1,7],[2130003705790000000000,5,5,7],[113638059000000000,1,0],[113638059000000000,1,1],[113638059000000000,1,2],[113638059000000000,1,3],[113638059000000000,1,4],[113638059000000000,1,5]]⟩
def wire : List Int := (([8,2,-26820276609077,27,0,0,0,3102607613560,0,0,1,1,0,3091243807660,0,1,0,11363805900,2,1,1,6428777761677,0,1,0,-3326170148117,3,2,1,6417413955777,0,2,2,22727611800,1,-6652340296234,5,2,1,3079880001760,0,1,1,22727611800,7,3,1,6406050149877] ++ ([0,2,5,-9978510444351,3,34091417700,9,2,1,3079880001760,0,1,1,22727611800,11,3,1,6406050149877,0,2,9,-9978510444351,3,34091417700,13,3,1,3068516195860,0,2,9,34091417700,5,34091417700,15,4,1,6394686343977,0,3,13,-13304680592468,11,45455223600,7,45455223600,23,4] ++ [1,328856967902,0,1,7,24308772727900,31,5,1,317493162002,0,2,23,56819029500,15,30385965909875,34,2,1,7015705672046,0,1,2,-1173855820738,35,3,1,7004341866146,0,2,34,34091417700,3,-1760783731107,39,4,1,6992978060246,0,2,35,45455223600,7,-2347711641476,43,4,1,6992978060246])) ++ ([0,2,35,45455223600,11,-2347711641476,47,5,1,6981614254346,0,3,43,56819029500,39,56819029500,15,-2934639551845,55,5,1,915784878271,0,2,39,30385965909875,23,-2934639551845,63,6,1,904421072371,0,3,55,68182835400,47,36463159091850,31,-3521567462214,79,5,1,6099920793775,0,1,15,1473827751010] ++ ([95,6,1,22727611800,0,2,79,36463159091850,31,1768593301212,111,6,1,6686848704144,0,2,79,-3521567462214,47,1768593301212,127,7,1,609655522169,0,3,111,42540352273825,95,-4108495372583,63,2063358851414,175,6,1,6371958732177,0,1,47,3657933133014,191,7,1,294765550202,0,2,175,42540352273825] ++ [63,4267588655183,239,7,1,6077193181975,0,2,175,2063358851414,111,4267588655183,255,8,1,0,0,3,239,48617545455800,191,2358124401616,127,4877244177352])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,175,191,239,255],27,255,-26820276609077,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3102607613560,0,16958514836730,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,3091243807660,0,16947151030830,[(0, 11363805900)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,175,191,239,255]⟩] [⟨2,6428777761677,0,26959752892881,[(0, -3326170148117)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,6417413955777,0,26937025281081,[(2, 22727611800),(1, -6652340296234)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3079880001760,0,16924423419030,[(1, 22727611800)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6406050149877,0,26902933863381,[(5, -9978510444351),(3, 34091417700)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3079880001760,0,19652718841088,[(1, 22727611800)],[9,11,13,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6406050149877,0,32968763239456,[(9, -9978510444351),(3, 34091417700)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3068516195860,0,19618627423388,[(9, 34091417700),(5, 34091417700)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6394686343977,0,32923308015856,[(13, -13304680592468),(11, 45455223600),(7, 45455223600)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,328856967902,0,2594161135481,[(7, 24308772727900)],[23,31,55,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,317493162002,0,2537342105981,[(23, 56819029500),(15, 30385965909875)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨12,7015705672046,0,37159408443374,[(2, -1173855820738)],[34,35,39,43,47,55,63,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨13,7004341866146,0,37125317025674,[(34, 34091417700),(3, -1760783731107)],[35,39,43,47,55,63,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6992978060246,0,37079861802074,[(35, 45455223600),(7, -2347711641476)],[39,47,55,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6992978060246,0,43145691178149,[(35, 45455223600),(11, -2347711641476)],[43,47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,6981614254346,0,43088872148649,[(43, 56819029500),(39, 56819029500),(15, -2934639551845)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,915784878271,0,6693895892199,[(39, 30385965909875),(23, -2934639551845)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,904421072371,0,6625713056799,[(55, 68182835400),(47, 36463159091850),(31, -3521567462214)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,6099920793775,0,37231907896619,[(15, 1473827751010)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,22727611800,0,768748804769,[(79, 36463159091850),(31, 1768593301212)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6686848704144,0,47417596451177,[(79, -3521567462214),(47, 1768593301212)],[111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,609655522169,0,4877244177352,[(111, 42540352273825),(95, -4108495372583),(63, 2063358851414)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,6371958732177,0,44898476675441,[(47, 3657933133014)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,294765550202,0,2358124401616,[(175, 42540352273825),(63, 4267588655183)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,6077193181975,0,48617545455800,[(175, 2063358851414),(111, 4267588655183)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 48617545455800),(191, 2358124401616),(127, 4877244177352)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(26, 195, 1727120981637836),(25, 48, -1456217688860144),(24, 60, 233161602669247),(23, 20, -641202423213460),(22, 87, 50727178423749),(21, 28, -975774925020088),(20, 19, -21954136399633),(19, 8, -268613165472876),(18, 40, -147146565801113),(17, 9, -59424295223730),(16, 20, -714361085873740),(15, 6, -205581005166012),(14, 6, -205581005166012),(13, 3, -98392750867251),(12, 1, -31320302577932),(11, 11, -64500769974889),(10, 3, -27355166861433),(9, 8, -280403787480956),(8, 2, -53504187547354),(7, 3, -100281485045133),(6, 1, -26786185191377),(5, 3, -100281485045133),(4, 1, -26786185191377),(3, 2, -63584972244805),(2, 1, -30146446757194),(1, 1, -26808912803177),(0, 1, -26820276609077)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,5,[]⟩,⟨5,16,[]⟩,⟨7,12,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,0,[]⟩,⟨23,16,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03799

namespace NOTTKernel.R03799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03799

namespace NOTTKernel.R03799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03799

namespace NOTTKernel.R03799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03799

namespace NOTTKernel.R03799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03799

namespace NOTTKernel.R03799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03799

namespace NOTTKernel.R03799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,15,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03799
