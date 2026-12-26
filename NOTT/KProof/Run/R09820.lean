import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,13,13],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004392439440,[],[[699591114808600000,0,1,2],[3193844709500000,0,3,4],[41296968079350000,2,1,2],[5745255004400000,4,1,2],[47775626130000000,1,4],[5380542887560000,7,5,6],[8797124588770000000,1,7],[6673122928020000,7,6,7],[5490549300000000,1,0],[5490549300000000,1,1],[5490549300000000,1,2],[5490549300000000,1,3],[5490549300000000,1,5],[5490549300000000,1,6]]⟩
def wire : List Int := (([8,7,-9653924114806,32,0,0,0,891966896710,0,0,1,1,0,895600387424,0,1,0,-3633490714,2,1,0,3843384506,0,1,0,888123512204,3,2,1,7476875220,0,2,2,-7266981428,1,1776247024408,5,2,1,1774260698482,0,1,1,5238590525970,7,3,1,886137186278] ++ ([0,2,5,2664370536612,3,-2635980933174,13,3,1,2073305507399,0,1,5,-897134426751,15,4,1,1185181995195,0,2,13,3552494048816,7,-1196179235668,19,3,1,2699312607,0,1,3,46271134934,23,4,1,881359623665,0,2,19,-3514641244232,7,51048697547,31,5,1,1180404432582,0,2] ++ [23,-1495224044585,15,23887813065,45,4,1,1400968770243,0,1,13,2689346948624,47,5,1,512845258039,0,2,45,4440617561020,15,3361683685780,63,6,1,508067695426,0,2,47,28665375678,31,4034020422936,77,4,1,1777637978048,0,1,13,1182670117404,79,5,1,889514465844,0,2,77,4440617561020])) ++ (([15,1478337646755,95,6,1,884736903231,0,2,79,28665375678,31,1774005176106,109,5,1,1105301240892,0,2,77,3361683685780,45,1478337646755,111,6,1,217177728688,0,3,109,5328741073224,79,4034020422936,47,1774005176106,127,7,1,212400166075,0,3,111,33442938291,95,4706357160092,63,2069672705457,141,4] ++ [1,1860905341324,0,1,13,849600664300,143,5,1,972781829120,0,2,141,4440617561020,15,1062000830375,159,6,1,968004266507,0,2,143,28665375678,31,1274400996450,173,5,1,1188568604168,0,2,141,3361683685780,45,1062000830375,175,6,1,300445091964,0,3,173,5328741073224,143,4034020422936,47,1274400996450]) ++ ([191,7,1,295667529351,0,3,175,33442938291,159,4706357160092,63,1486801162525,205,5,1,1565237811973,0,2,141,1478337646755,77,1062000830375,207,6,1,677114299769,0,3,205,5328741073224,143,1774005176106,79,1274400996450,223,7,1,672336737156,0,3,207,33442938291,159,2069672705457,95,1486801162525,237,6] ++ [1,892901074817,0,3,205,4034020422936,173,1774005176106,109,1274400996450,239,7,1,4777562613,0,4,237,6216864585428,207,4706357160092,175,2069672705457,111,1486801162525,255,8,1,0,0,4,239,38220500904,223,5378693897248,191,2365340234808,127,1699201328600])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,141,143,159,173,175,191,205,207,223,237,239,255],32,255,-9653924114806,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,891966896710,0,3709406887249,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,141,143,159,173,175,191,205,207,223,237,239,255]⟩] (HAppend.hAppend [⟨1,895600387424,0,4604797380881,[(0, -3633490714)],[1,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,141,143,159,173,175,191,205,207,223,237,239,255]⟩] [⟨2,3843384506,0,2821283375045,[(0, 888123512204)],[2,3,7,15,19,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,7476875220,0,2828550356473,[(2, -7266981428),(1, 1776247024408)],[3,7,15,19,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1774260698482,0,8128901826259,[(1, 5238590525970)],[5,7,13,15,23,31,45,47,63,77,79,95,109,111,127,141,143,159,173,175,191,205,207,223,237,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,886137186278,0,5464531289647,[(5, 2664370536612),(3, -2635980933174)],[7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨6,2073305507399,0,10213204574131,[(5, -897134426751)],[13,15,31,45,47,63,77,79,95,109,111,127,141,143,159,173,175,191,205,207,223,237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1185181995195,0,6660710525315,[(13, 3552494048816),(7, -1196179235668)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,2699312607,0,2793029168176,[(3, 46271134934)],[19,23,31,63,95,127,159,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,881359623665,0,6307670412408,[(19, -3514641244232),(7, 51048697547)],[23,31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1180404432582,0,7802894456993,[(23, -1495224044585),(15, 23887813065)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨11,1400968770243,0,7739644400555,[(13, 2689346948624)],[45,47,63,109,111,127,173,175,191,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,512845258039,0,3299026839535,[(45, 4440617561020),(15, 3361683685780)],[47,63,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,508067695426,0,3768874034057,[(47, 28665375678),(31, 4034020422936)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨14,1777637978048,0,9999659647385,[(13, 1182670117404)],[77,79,95,109,111,127,205,207,223,237,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,889514465844,0,5559042086365,[(77, 4440617561020),(15, 1478337646755)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,884736903231,0,6405558488692,[(79, 28665375678),(31, 1774005176106)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨17,1105301240892,0,6853762736653,[(77, 3361683685780),(45, 1478337646755)],[109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,217177728688,0,1525021663429,[(109, 5328741073224),(79, 4034020422936),(47, 1774005176106)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,212400166075,0,1699201328600,[(111, 33442938291),(95, 4706357160092),(63, 2069672705457)],[127,255]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1860905341324,0,10582531190317,[(13, 849600664300)],[141,143,159,173,175,191,205,207,223,237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,972781829120,0,6141913629297,[(141, 4440617561020),(15, 1062000830375)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,968004266507,0,7071697394900,[(143, 28665375678),(31, 1274400996450)],[159,191,223,255]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨23,1188568604168,0,7436634279585,[(141, 3361683685780),(45, 1062000830375)],[173,175,191,237,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,300445091964,0,2107893206361,[(173, 5328741073224),(143, 4034020422936),(47, 1274400996450)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,295667529351,0,2365340234808,[(175, 33442938291),(159, 4706357160092),(63, 1486801162525)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨26,1565237811973,0,10073318734220,[(141, 1478337646755),(77, 1062000830375)],[205,207,223,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,677114299769,0,4744577660996,[(205, 5328741073224),(143, 1774005176106),(79, 1274400996450)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,672336737156,0,5378693897248,[(207, 33442938291),(159, 2069672705457),(95, 1486801162525)],[223,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨29,892901074817,0,6255085086332,[(205, 4034020422936),(173, 1774005176106),(109, 1274400996450)],[237,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨30,4777562613,0,38220500904,[(237, 6216864585428),(207, 4706357160092),(175, 2069672705457),(111, 1486801162525)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(239, 38220500904),(223, 5378693897248),(191, 2365340234808),(127, 1699201328600)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,141,143,159,173,175,191,205,207,223,237,239]⟩
def initial : Sparse.Cells := [(31, 162, 194935682618532),(30, 42, 109326085590792),(29, 6, 3515523939654),(28, 40, -164557954530074),(27, 12, -27783587422712),(26, 2, -6059593753768),(25, 40, -74534013864679),(24, 12, -4053427330997),(23, 2, -2669570883523),(22, 14, -96730585427065),(21, 5, -24810961698398),(20, 1, -4466500842001),(19, 40, -54633114041715),(18, 12, 1192416555391),(17, 2, -1920164614039),(16, 14, -90235731091537),(15, 5, -22812544979774),(14, 1, -4133431388897),(13, 14, -60855532882747),(12, 5, -13772483992454),(11, 1, -2626754557677),(10, 9, -83532559575107),(9, 5, -47118908865525),(8, 2, -16561835895274),(7, 4, -29033081738917),(6, 1, -5316101506301),(5, 3, -23680936574428),(4, 1, -4418967079550),(3, 2, -16654378165142),(2, 1, -8765800602602),(1, 1, -9657557605520),(0, 1, -9653924114806)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,69,[1,44]⟩,⟨5,3,[]⟩,⟨7,6,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB005 : List Choice := [⟨19,22,[1]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨173,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨237,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09820

namespace NOTTKernel.R09820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09820

namespace NOTTKernel.R09820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09820

namespace NOTTKernel.R09820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09820

namespace NOTTKernel.R09820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09820

namespace NOTTKernel.R09820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09820

namespace NOTTKernel.R09820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09820

namespace NOTTKernel.R09820
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,13,13],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09820
