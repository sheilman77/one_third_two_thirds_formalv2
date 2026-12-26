import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,9,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038054522728,[],[[50000000000000000,7,4,5],[41057838639700000000,1,7],[898972951371000000000,5,5,7],[47568153410000000,1,0],[47568153410000000,1,1],[47568153410000000,1,2],[47568153410000000,1,3],[47568153410000000,1,4],[47568153410000000,1,5],[47568153410000000,1,6]]⟩
def wire : List Int := (([8,2,-36942862688392,27,0,0,0,4139081571357,0,0,1,1,0,4134324756016,0,1,0,4756815341,2,1,1,4134324756016,0,1,0,4756815341,3,2,1,6271290892046,0,2,2,-4273932272060,1,-4273932272060,5,2,1,4129567940675,0,1,1,9513630682,7,3,1,6266534076705] ++ ([0,2,5,-6410898408090,3,14270446023,9,2,1,4129567940675,0,1,1,9513630682,11,3,1,6266534076705,0,2,9,-6410898408090,3,14270446023,13,3,1,4124811125334,0,2,9,14270446023,5,14270446023,15,4,1,6261777261364,0,3,13,-8547864544120,11,19027261364,7,19027261364,23,4] ++ [1,19027261364,0,1,7,24990027261364,31,5,1,14270446023,0,2,23,23784076705,15,31237534076705,35,3,1,9468588173963,0,1,3,-9591891845751,39,4,1,9463831358622,0,2,35,19027261364,7,-12789189127668,43,4,1,9463831358622,0,2,35,19027261364,11,-12789189127668,47,5,1,9459074543281])) ++ ([0,3,43,23784076705,39,23784076705,15,-15986486409585,55,5,1,3216324543281,0,2,39,31237534076705,23,-15986486409585,63,6,1,3211567727940,0,3,55,28540892046,47,37485040892046,31,-19183783691502,73,3,1,4124811125334,0,1,9,14270446023,75,4,1,6261777261364,0,2,73,-8547864544120,11,19027261364] ++ ([77,4,1,4120054309993,0,2,73,19027261364,13,19027261364,79,5,1,6257020446023,0,3,77,-10684830680150,75,23784076705,15,23784076705,95,6,1,9513630682,0,2,79,37485040892046,31,28540892046,107,5,1,9459074543281,0,2,75,-15986486409585,43,23784076705,111,6,1,9454317727940,0,3] ++ [107,28540892046,79,-19183783691502,47,28540892046,127,7,1,3206810912599,0,3,111,43732547707387,95,-22381080973419,63,33297707387,255,8,1,0,0,1,127,25654487300792])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,255],27,255,-36942862688392,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4139081571357,0,21919130595421,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,255]⟩] (HAppend.hAppend [⟨1,4134324756016,0,21914373780080,[(0, 4756815341)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,255]⟩] [⟨2,4134324756016,0,24056096731451,[(0, 4756815341)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,255]⟩])) (HAppend.hAppend [⟨3,6271290892046,0,28330029003511,[(2, -4273932272060),(1, -4273932272060)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4129567940675,0,21904860149398,[(1, 9513630682)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6266534076705,0,28315758557488,[(5, -6410898408090),(3, 14270446023)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4129567940675,0,26005887198027,[(1, 9513630682)],[9,11,13,15,31,43,47,63,73,75,77,79,95,107,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6266534076705,0,34558508557488,[(9, -6410898408090),(3, 14270446023)],[11,15,31,43,47,63,75,79,95,107,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4124811125334,0,25991616752004,[(9, 14270446023),(5, 14270446023)],[13,15,31,47,63,77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6261777261364,0,34539481296124,[(13, -8547864544120),(11, 19027261364),(7, 19027261364)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,19027261364,0,3325731296124,[(7, 24990027261364)],[23,31,55,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,14270446023,0,3301947219419,[(23, 23784076705),(15, 31237534076705)],[31,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,9468588173963,0,56972887238294,[(3, -9591891845751)],[35,39,43,47,55,63,107,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,9463831358622,0,56953859976930,[(35, 19027261364),(7, -12789189127668)],[39,47,55,63,111,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,9463831358622,0,63196609976930,[(35, 19027261364),(11, -12789189127668)],[43,47,63,107,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,9459074543281,0,63172825900225,[(43, 23784076705),(39, 23784076705),(15, -15986486409585)],[47,63,111,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,3216324543281,0,25716325900225,[(39, 31237534076705),(23, -15986486409585)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3211567727940,0,25687785008179,[(55, 28540892046),(47, 37485040892046),(31, -19183783691502)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨18,4124811125334,0,30092643800633,[(9, 14270446023)],[73,75,77,79,95,107,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,6261777261364,0,40782231296124,[(73, -8547864544120),(11, 19027261364)],[75,79,95,107,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4120054309993,0,30073616539269,[(73, 19027261364),(13, 19027261364)],[77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,6257020446023,0,40758447219419,[(77, -10684830680150),(75, 23784076705),(15, 23784076705)],[79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,9513630682,0,3273406327373,[(79, 37485040892046),(31, 28540892046)],[95,127,255]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,9459074543281,0,69415575900225,[(75, -15986486409585),(43, 23784076705)],[107,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,9454317727940,0,69387035008179,[(107, 28540892046),(79, -19183783691502),(47, 28540892046)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,3206810912599,0,25654487300792,[(111, 43732547707387),(95, -22381080973419),(63, 33297707387)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨26,0,0,0,[(127, 25654487300792)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127]⟩
def initial : Sparse.Cells := [(26, 105, 380048150556180),(25, 105, -2313673016026980),(24, 42, -2444780174078628),(23, 9, -500639554750459),(22, 26, -236359375977573),(21, 15, -655875358539963),(20, 3, -110685883604946),(19, 4, -171140130605009),(18, 1, -36914321796346),(17, 37, -888624379545458),(16, 8, -208209132000408),(15, 18, -1001279109500918),(14, 5, -265672398890635),(13, 5, -265672398890635),(12, 2, -101607859981724),(11, 11, -143073580630806),(10, 3, -50764944264543),(9, 8, -342280261210018),(8, 2, -73828643592692),(7, 3, -125735026048635),(6, 1, -36928592242369),(5, 3, -125735026048635),(4, 1, -36928592242369),(3, 2, -82424076290222),(2, 1, -36938105873051),(1, 1, -36938105873051),(0, 1, -36942862688392)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,50,[]⟩,⟨3,38,[]⟩]
def batchB002 : List Choice := [⟨5,49,[]⟩,⟨7,28,[]⟩,⟨9,12,[]⟩]
def batchB005 : List Choice := [⟨11,8,[]⟩,⟨13,8,[]⟩,⟨15,6,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨73,5,[]⟩,⟨75,3,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R04280

namespace NOTTKernel.R04280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04280

namespace NOTTKernel.R04280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04280

namespace NOTTKernel.R04280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04280

namespace NOTTKernel.R04280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04280

namespace NOTTKernel.R04280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04280

namespace NOTTKernel.R04280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04280

namespace NOTTKernel.R04280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB005))
end NOTTKernel.R04280

namespace NOTTKernel.R04280
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,9,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04280
