import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,31,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026707721589,[],[[14096479175740000,7,4,5],[40543098632280000,7,5,6],[1090777091093000000000,5,6,8],[24086617798450000,32,7,20000,171607,9245,3],[14817663860680000000,32,8,200,1849,9245,3],[29675246210000000,1,0],[29675246210000000,1,1],[29675246210000000,1,2],[29675246210000000,1,3],[29675246210000000,1,4],[29675246210000000,1,5],[29675246210000000,1,6],[29675246210000000,1,7],[29675246210000000,1,8]]⟩
def wire : List Int := (([9,7,-29880836283595,22,0,0,0,3471972849692,0,0,1,1,0,3469005325071,0,1,0,2967524621,2,1,0,3469005325071,0,1,0,2967524621,3,2,1,3466037800450,0,2,2,5935049242,1,5935049242,5,2,1,3466037800450,0,1,1,5935049242,7,3,1,3463070275829] ++ [0,2,5,8902573863,3,8902573863,15,4,1,5908946548721,0,1,7,-9783505091568,31,5,1,4145963116613,0,1,15,8814917160540,47,5,1,2253618361941,0,1,15,18276640933900,63,6,1,490634929833,0,2,47,10577900592648,31,21931969120680,79,5,1,7778734705142,0,1,15,-9348940782105]) ++ ([95,6,1,6015751273034,0,2,79,10577900592648,31,-11218728938526,111,6,1,4123406518362,0,2,79,21931969120680,47,-11218728938526,127,7,1,2360423086254,0,3,111,12340884024756,95,25587297307460,63,-13088517094947,159,6,1,3661263236023,0,1,31,2908199283540,191,7,1,5935049243,0,2,159,25587297307460] ++ ([63,3392899164130,223,7,1,5531051392444,0,2,159,-13088517094947,95,3392899164130,255,8,1,1875723205664,0,3,223,29242625494240,191,-14958305251368,127,3877599044720,351,7,1,4140028067370,0,1,95,13130062439648,383,8,1,484699880590,0,2,351,29242625494240,127,15005785645312,479,8,1,3655328186780,0,2] ++ [351,3877599044720,223,15005785645312,511,9,1,0,0,3,479,32897953681020,383,4362298925310,255,16881508850976])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511],22,511,-29880836283595,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3471972849692,0,24404944346444,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] [⟨1,3469005325071,0,24401976821823,[(0, 2967524621)],[1,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,3469005325071,0,24401976821823,[(0, 2967524621)],[2,3,7,15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend [⟨3,3466037800450,0,24396041772581,[(2, 5935049242),(1, 5935049242)],[3,7,15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3466037800450,0,24396041772581,[(1, 5935049242)],[5,7,15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3463070275829,0,24387139198718,[(5, 8902573863),(3, 8902573863)],[7,15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5908946548721,0,34170644290286,[(7, -9783505091568)],[15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4145963116613,0,27248071884418,[(15, 8814917160540)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,2253618361941,0,15894003356386,[(15, 18276640933900)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,490634929833,0,5316102763738,[(47, 10577900592648),(31, 21931969120680)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,7778734705142,0,53640937716058,[(15, -9348940782105)],[79,95,111,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6015751273034,0,44955381878082,[(79, 10577900592648),(31, -11218728938526)],[95,127,223,255,351,383,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4123406518362,0,31708968595378,[(79, 21931969120680),(47, -11218728938526)],[111,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,2360423086254,0,19368084570622,[(111, 12340884024756),(95, 25587297307460),(63, -13088517094947)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,3661263236023,0,27510500907068,[(31, 2908199283540)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,5935049243,0,1923203599608,[(159, 25587297307460),(63, 3392899164130)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,5531051392444,0,46124134345216,[(159, -13088517094947),(95, 3392899164130)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,1875723205664,0,16881508850976,[(223, 29242625494240),(191, -14958305251368),(127, 3877599044720)],[255,511]⟩]) (HAppend.hAppend (List.replicate 95 (default : Site)) (HAppend.hAppend [⟨18,4140028067370,0,33604924419550,[(95, 13130062439648)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,484699880590,0,4362298925310,[(351, 29242625494240),(127, 15005785645312)],[383,511]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,3655328186780,0,32897953681020,[(351, 3877599044720),(223, 15005785645312)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(479, 32897953681020),(383, 4362298925310),(255, 16881508850976)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(21, 75, 288200704934487),(20, 15, -348387922470018),(19, 24, -47460622195437),(18, 6, -162623398629063),(17, 36, -521849548457934),(16, 9, -344082188917083),(15, 9, -45725906384229),(14, 3, -83770259350071),(13, 18, -330397118147430),(12, 6, -178956396362775),(11, 6, -241403773266951),(10, 3, -146986431028626),(9, 6, -59074933941318),(8, 3, -64109685880611),(7, 3, -92494857200691),(6, 3, -118939608682311),(5, 3, -89589093407607),(4, 1, -29871933709732),(3, 2, -59743867419464),(2, 1, -29877868758974),(1, 1, -29877868758974),(0, 1, -29880836283595)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,13,[]⟩,⟨5,13,[]⟩,⟨7,12,[]⟩,⟨15,11,[]⟩,⟨31,6,[]⟩,⟨47,8,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10578

namespace NOTTKernel.R10578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10578

namespace NOTTKernel.R10578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10578

namespace NOTTKernel.R10578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10578

namespace NOTTKernel.R10578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10578

namespace NOTTKernel.R10578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10578

namespace NOTTKernel.R10578
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,31,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10578
