import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07811
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005147114067,[],[[45827007914690000,7,3,4],[8345984170630000,7,7,8],[599262707844400000,26,6,5000,37427],[79319362612300000000,26,8,20,177],[5719015630000000,1,0],[5719015630000000,1,1],[5719015630000000,1,2],[5719015630000000,1,3],[5719015630000000,1,4],[5719015630000000,1,5],[5719015630000000,1,6],[5719015630000000,1,7],[5719015630000000,1,8]]⟩
def wire : List Int := (([9,1,-34696094973019,19,0,0,0,4587847905533,0,0,1,1,1,4587276003970,0,1,0,571901563,2,1,1,4587276003970,0,1,0,571901563,3,2,1,4586704102407,0,2,2,1143803126,1,1143803126,5,2,1,4586704102407,0,1,1,1143803126,7,3,1,5725162482564] ++ [0,2,5,-3415375140471,3,-3415375140471,15,4,1,2859507813,0,1,7,22889211899004,23,4,1,10307291372470,0,1,7,-18328515559624,31,5,1,4584988397719,0,2,23,28611514873755,15,-22910644449530,47,5,1,2287606250,0,1,15,2859507815,63,6,1,4791855932718,0,2,47,-28737409958808]) ++ ([31,-1241205209994,95,6,1,1588102956934,0,1,31,17981312644710,127,7,1,1794970491933,0,2,95,-1448072744993,63,20978198085495,191,7,1,3749246177531,0,1,63,7298268286309,255,8,1,752360736746,0,2,191,23975083526280,127,8340878041496,319,7,1,4039495195972,0,1,63,5266525157222,383,8] ++ [1,1042609755187,0,2,319,23975083526280,127,6018885893968,447,8,1,2996885440785,0,2,319,8340878041496,191,6018885893968,511,9,1,0,0,3,447,26971968967065,383,9383487796683,255,6771246630714]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,319,383,447,511],19,511,-34696094973019,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4587847905533,0,26831324769934,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,319,383,447,511]⟩] [⟨1,4587276003970,0,26830752868371,[(0, 571901563)],[1,3,5,7,15,23,31,47,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,4587276003970,0,26830752868371,[(0, 571901563)],[2,3,7,15,23,31,47,63,95,127,191,255,319,383,447,511]⟩] [⟨3,4586704102407,0,26829609065245,[(2, 1143803126),(1, 1143803126)],[3,7,15,23,31,47,63,95,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4586704102407,0,26829609065245,[(1, 1143803126)],[5,7,15,23,31,47,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5725162482564,0,30244984205716,[(5, -3415375140471),(3, -3415375140471)],[7,15,23,31,47,63,95,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,2859507813,0,7355772306712,[(7, 22889211899004)],[15,31,47,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,10307291372470,0,60256879445682,[(7, -18328515559624)],[23,31,63,95,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4584988397719,0,31645364571927,[(23, 28611514873755),(15, -22910644449530)],[31,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,2287606250,0,7352912798897,[(15, 2859507815)],[47,63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4791855932718,0,36090322757705,[(47, -28737409958808),(31, -1241205209994)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,1588102956934,0,13664051927217,[(31, 17981312644710)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1794970491933,0,15112124672210,[(95, -1448072744993),(63, 20978198085495)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,3749246177531,0,30746330156994,[(63, 7298268286309)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,752360736746,0,6771246630714,[(191, 23975083526280),(127, 8340878041496)],[255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,4039495195972,0,33358571322963,[(63, 5266525157222)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1042609755187,0,9383487796683,[(319, 23975083526280),(127, 6018885893968)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,2996885440785,0,26971968967065,[(319, 8340878041496),(191, 6018885893968)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 26971968967065),(383, 9383487796683),(255, 6771246630714)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(18, 66, 32701961758014),(17, 18, -432051656197695),(16, 24, -230785510041846),(15, 9, -289787609889327),(14, 24, -177669939667143),(13, 9, -271501921727544),(12, 15, -247056940298559),(11, 6, -89985950293731),(10, 9, -337186336304325),(9, 3, -45653049005946),(8, 6, -197873826161991),(7, 3, -169314809905275),(6, 3, -45661627529391),(5, 3, -114329263226403),(4, 1, -34694379268330),(3, 2, -69388758536660),(2, 1, -34695523071456),(1, 1, -34695523071456),(0, 1, -34696094973019)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,25,[]⟩,⟨2,19,[]⟩,⟨3,13,[]⟩,⟨5,13,[]⟩,⟨7,8,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def batchB013 : List Choice := [⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB013)⟩
end NOTTKernel.R07811

namespace NOTTKernel.R07811
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07811

namespace NOTTKernel.R07811
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07811

namespace NOTTKernel.R07811
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07811

namespace NOTTKernel.R07811
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07811

namespace NOTTKernel.R07811
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07811

namespace NOTTKernel.R07811
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB013)
end NOTTKernel.R07811

namespace NOTTKernel.R07811
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07811
