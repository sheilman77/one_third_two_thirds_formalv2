import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,127],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004354367264,[],[[883783930153200000,0,5,6],[5810803492340000,7,4,5],[5816246451420000000,1,7],[5442959080000000,1,0],[5442959080000000,1,1],[5442959080000000,1,2],[5442959080000000,1,3],[5442959080000000,1,4],[5442959080000000,1,5],[5442959080000000,1,6]]⟩
def wire : List Int := (([8,5,-8220028727576,22,0,0,0,585434716497,0,0,1,1,0,584890420589,0,1,0,544295908,2,1,0,584890420589,0,1,0,544295908,3,2,0,584346124681,0,2,2,1088591816,1,1088591816,5,2,1,584346124681,0,1,1,1088591816,7,3,1,728229349576] ++ [0,2,5,-431649674685,3,-431649674685,9,2,1,584346124681,0,1,1,1088591816,11,3,1,583801828773,0,2,9,1632887724,3,1632887724,13,3,1,583801828773,0,2,9,1632887724,5,1632887724,15,4,1,727685053668,0,3,13,-575532899580,11,-575532899580,7,2177183632,23,4]) ++ ([1,2177183632,0,1,7,2904208663776,31,5,1,1632887724,0,2,23,2721479540,15,3630260829720,39,4,1,1308765402902,0,1,7,-2322144213304,47,5,1,1308221106994,0,2,39,2721479540,15,-2902680266630,55,5,1,582713236958,0,2,39,3630260829720,23,-2902680266630,63,6,1,582168941050] ++ ([0,3,55,3265775448,47,4356312995664,31,-3483216319956,75,4,1,583257532865,0,1,11,8840016485164,79,5,1,727140757760,0,2,75,-719416124475,15,8840560781072,95,6,1,1088591816,0,2,79,4356312995664,31,8841105076980,111,6,1,1307676811086,0,2,79,-3483216319956,47,3265775448,127,7] ++ [1,581624645142,0,3,111,5082365161608,95,-4063752373282,63,3810071356,255,8,1,0,0,1,127,4652997161136])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,255],22,255,-8220028727576,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,585434716497,0,3650504268891,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] [⟨1,584890420589,0,3649959972983,[(0, 544295908)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,584890420589,0,3649959972983,[(0, 544295908)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,584346124681,0,3648871381167,[(2, 1088591816),(1, 1088591816)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,584346124681,0,3648871381167,[(1, 1088591816)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,728229349576,0,4080521055852,[(5, -431649674685),(3, -431649674685)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,584346124681,0,4229951730400,[(1, 1088591816)],[9,11,13,15,31,47,63,75,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,583801828773,0,4228318842676,[(9, 1632887724),(3, 1632887724)],[11,15,31,47,63,75,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,583801828773,0,4228318842676,[(9, 1632887724),(5, 1632887724)],[13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,727685053668,0,4803851742256,[(13, -575532899580),(11, -575532899580),(7, 2177183632)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,2177183632,0,1176312392076,[(7, 2904208663776)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1632887724,0,1173590912536,[(23, 2721479540),(15, 3630260829720)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1308765402902,0,8290333837660,[(7, -2322144213304)],[39,47,55,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,1308221106994,0,9013120228156,[(39, 2721479540),(15, -2902680266630)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,582713236958,0,4660073007940,[(39, 3630260829720),(23, -2902680266630)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,582168941050,0,4656807232492,[(55, 3265775448),(47, 4356312995664),(31, -3483216319956)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,583257532865,0,4226141659043,[(11, 8840016485164)],[75,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,727140757760,0,4945557783518,[(75, -719416124475),(15, 8840560781072)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,1088591816,0,589244787854,[(79, 4356312995664),(31, 8841105076980)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1307676811086,0,9735362322744,[(79, -3483216319956),(47, 3265775448)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,581624645142,0,4652997161136,[(111, 5082365161608),(95, -4063752373282),(63, 3810071356)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(127, 4652997161136)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127]⟩
def initial : Sparse.Cells := [(21, 72, 58883700524664),(20, 72, -276132095077128),(19, 22, -163783472895782),(18, 22, 87610169294930),(17, 11, 530914223004),(16, 3, 1869760599108),(15, 28, -222474954817416),(14, 6, -47971338046536),(13, 11, -126034931129198),(12, 3, -32916569183523),(11, 11, -58092343727158),(10, 3, -17237510552283),(9, 8, -69905084251255),(8, 2, -16433525904256),(7, 3, -24650288856384),(6, 1, -8218395839852),(5, 3, -25950136543611),(4, 1, -8218395839852),(3, 2, -16436791679704),(2, 1, -8219484431668),(1, 1, -8219484431668),(0, 1, -8220028727576)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,77,[]⟩]
def batchB001 : List Choice := [⟨7,39,[]⟩,⟨9,45,[]⟩]
def batchB003 : List Choice := [⟨11,16,[]⟩,⟨13,16,[]⟩,⟨15,10,[]⟩,⟨23,20,[13,19]⟩,⟨31,6,[]⟩,⟨39,7,[]⟩,⟨47,2,[]⟩,⟨55,10,[1,2,8]⟩]
def batchB011 : List Choice := [⟨63,3,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB011))⟩
end NOTTKernel.R01453

namespace NOTTKernel.R01453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01453

namespace NOTTKernel.R01453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01453

namespace NOTTKernel.R01453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01453

namespace NOTTKernel.R01453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01453

namespace NOTTKernel.R01453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01453

namespace NOTTKernel.R01453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01453

namespace NOTTKernel.R01453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01453

namespace NOTTKernel.R01453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB011))
end NOTTKernel.R01453

namespace NOTTKernel.R01453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,127],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01453
