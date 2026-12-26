import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012454040016,[],[[245198788015800000,4,3,4],[37740060599210000,7,4,5],[1322018179763000000000,5,5,7],[122599394007900000000,25,7,20,173],[15567550020000000,1,0],[15567550020000000,1,1],[15567550020000000,1,2],[15567550020000000,1,3],[15567550020000000,1,4],[15567550020000000,1,5],[15567550020000000,1,6],[15567550020000000,1,7]]⟩
def wire : List Int := (([8,1,-19071787642417,23,0,0,0,2464441920171,0,0,1,1,1,2462885165169,0,1,0,1556755002,2,1,1,2462885165169,0,1,0,1556755002,3,2,1,2639833127843,0,2,2,-353895925348,1,-353895925348,5,2,1,4899880513800,0,1,1,-4873990697262,7,3,1,5076828476474] ++ [0,2,5,-530843888022,3,-7310986045893,11,3,1,7783775008,0,1,3,7896148058505,15,4,1,2444779123639,0,2,11,-9747981394524,7,10528197411340,21,3,1,2459771655167,0,1,5,7320326575899,23,4,1,2636719617841,0,2,21,-707791850696,7,9760435434532,31,5,1,4670265006,0,2]) ++ ([23,13160246764175,15,12200544293165,37,3,1,6028293459193,0,1,5,-3385238836179,39,4,1,6205241421867,0,2,37,-707791850696,7,-4513651781572,47,5,1,3573192069032,0,2,39,13160246764175,15,-5642064726965,53,4,1,3588184600560,0,2,37,9760435434532,21,-4513651781572,55,5,1,3765132563234,0,3] ++ ([53,-884739813370,39,12200544293165,23,-5642064726965,63,6,1,1133083210399,0,3,55,15792296117010,47,14640653151798,31,-6770477672358,79,5,1,2443222368637,0,1,15,7783775010,95,6,1,3113510004,0,2,79,14640653151798,31,9340530012,111,6,1,3571635314030,0,2,79,-6770477672358,47,9340530012,127,7] ++ [1,1131526455397,0,3,111,17080762010431,95,-7898890617751,63,10897285014,191,7,1,1556755002,0,1,63,7920685187779,255,8,1,0,0,2,191,12454040016,127,9052211643176])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,191,255],23,255,-19071787642417,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2464441920171,0,11159033342237,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,191,255]⟩] [⟨1,2462885165169,0,11157476587235,[(0, 1556755002)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,2462885165169,0,11157476587235,[(0, 1556755002)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨3,2639833127843,0,11511372512583,[(2, -353895925348),(1, -353895925348)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4899880513800,0,20935443044815,[(1, -4873990697262)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5076828476474,0,23891403259942,[(5, -530843888022),(3, -7310986045893)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,7783775008,0,3615224454078,[(3, 7896148058505)],[11,15,31,47,63,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2444779123639,0,13363205848602,[(11, -9747981394524),(7, 10528197411340)],[15,31,47,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2459771655167,0,13615116468916,[(5, 7320326575899)],[21,23,31,53,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2636719617841,0,14322908319612,[(21, -707791850696),(7, 9760435434532)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4670265006,0,1162661555437,[(23, 13160246764175),(15, 12200544293165)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,6028293459193,0,32601130965967,[(5, -3385238836179)],[37,39,47,53,55,63,111,127,191,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6205241421867,0,35734039143768,[(37, -707791850696),(7, -4513651781572)],[39,47,55,63,111,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,3573192069032,0,22573792379593,[(39, 13160246764175),(15, -5642064726965)],[47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,3588184600560,0,22840695531435,[(37, 9760435434532),(21, -4513651781572)],[53,55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3765132563234,0,23725435344805,[(53, -884739813370),(39, 12200544293165),(23, -5642064726965)],[55,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1133083210399,0,7933139227795,[(55, 15792296117010),(47, 14640653151798),(31, -6770477672358)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2443222368637,0,15793974177223,[(15, 7783775010)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,3113510004,0,1153321025425,[(79, 14640653151798),(31, 9340530012)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,3571635314030,0,26132973653607,[(79, -6770477672358),(47, 9340530012)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1131526455397,0,9052211643176,[(111, 17080762010431),(95, -7898890617751),(63, 10897285014)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,1556755002,0,12454040016,[(63, 7920685187779)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 12454040016),(127, 9052211643176)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(22, 84, 101851042298356),(21, 28, 25502384937212),(20, 56, -430923907777160),(19, 14, -306647478608146),(18, 14, -56850952326326),(17, 5, -88873700378505),(16, 28, -196276800320600),(15, 10, -199761303690782),(14, 2, -38706571776674),(13, 9, -184005454637959),(12, 4, -119523498806279),(11, 1, -27329460420856),(10, 9, -41264582476919),(9, 4, -65995671745889),(8, 1, -16623895008778),(7, 5, -88912619253555),(6, 2, -23055957508516),(5, 3, -77945291190011),(4, 1, -23944221584677),(3, 2, -38848253625526),(2, 1, -19070230887415),(1, 1, -19070230887415),(0, 1, -19071787642417)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,23,[]⟩,⟨2,24,[]⟩,⟨3,20,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩]
def batchB005 : List Choice := [⟨11,20,[]⟩,⟨15,6,[]⟩,⟨21,13,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R06875

namespace NOTTKernel.R06875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06875

namespace NOTTKernel.R06875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06875

namespace NOTTKernel.R06875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06875

namespace NOTTKernel.R06875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06875

namespace NOTTKernel.R06875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06875

namespace NOTTKernel.R06875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R06875

namespace NOTTKernel.R06875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06875
