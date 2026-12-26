import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056909280366,[],[[20739015693600000,4,6,7],[47737100130440000,7,7,8],[50188998300200000000,25,8,100,943],[63232533740000000,1,0],[63232533740000000,1,1],[63232533740000000,1,2],[63232533740000000,1,3],[63232533740000000,1,4],[63232533740000000,1,5],[63232533740000000,1,6],[63232533740000000,1,7],[63232533740000000,1,8]]⟩
def wire : List Int := (([9,1,-43036061520245,26,0,0,0,5075809110384,0,0,1,1,1,5069485857010,0,1,0,6323253374,2,1,1,5069485857010,0,1,0,6323253374,3,2,1,6249668227379,0,2,2,-2360364740738,1,-2360364740738,5,2,1,5063162603636,0,1,1,12646506748,7,3,1,6243344974005] ++ ([0,2,5,-3540547111107,3,18969760122,15,4,1,6237021720631,0,1,7,25293013496,23,4,1,6237021720631,0,1,7,25293013496,31,5,1,6245796470682,0,2,23,-43873750255,15,-43873750255,47,5,1,6230698467257,0,1,15,31616266870,63,6,1,6254571220733,0,2,47,-143236520856] ++ [31,-52648500306,95,6,1,6016985056948,0,1,31,1372868482404,127,7,1,6025759806999,0,2,95,-61423250357,63,1601679896138,191,7,1,480324484084,0,1,63,40419727156543,255,8,1,251513070350,0,2,191,1830491309872,127,46193973893192,259,3,1,5998155157029,0,1,3,754539211050,263,4])) ++ ([1,5991831903655,0,2,259,25293013496,7,1006052281400,271,5,1,5985508650281,0,2,263,31616266870,15,1257565351750,279,5,1,5985508650281,0,2,263,31616266870,23,1257565351750,287,6,1,5994283400332,0,3,279,-52648500306,271,-52648500306,31,1509078422100,303,6,1,5979185396907,0,2,271,37939520244] ++ ([47,1509078422100,319,7,1,6003058150383,0,3,303,-167109274332,287,-61423250357,63,1760591492450,351,7,1,5765471986598,0,2,287,1601679896138,95,1760591492450,383,8,1,5774246736649,0,3,351,-70198000408,319,1830491309872,127,2012104562800,447,8,1,228811413734,0,2,319,46193973893192,191,2012104562800,511,9] ++ [1,0,0,3,447,2059302723606,383,51968220629841,255,2263617633150])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,259,263,271,279,287,303,319,351,383,447,511],26,511,-43036061520245,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5075809110384,0,40883229851474,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,259,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5069485857010,0,40876906598100,[(0, 6323253374)],[1,3,5,7,15,23,31,47,63,95,127,191,255,259,263,271,279,287,303,319,351,383,447,511]⟩] [⟨2,5069485857010,0,42063412221843,[(0, 6323253374)],[2,3,7,15,23,31,47,63,95,127,191,255,259,263,271,279,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,6249668227379,0,44423776962581,[(2, -2360364740738),(1, -2360364740738)],[3,7,15,23,31,47,63,95,127,191,255,259,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5063162603636,0,40864260091352,[(1, 12646506748)],[5,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6243344974005,0,44404807202459,[(5, -3540547111107),(3, 18969760122)],[7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,6237021720631,0,44379514188963,[(7, 25293013496)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6237021720631,0,44394612192388,[(7, 25293013496)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6245796470682,0,44438485942643,[(23, -43873750255),(15, -43873750255)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,6230698467257,0,44347897922093,[(15, 31616266870)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6254571220733,0,44491134442949,[(47, -143236520856),(31, -52648500306)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,6016985056948,0,48396168275985,[(31, 1372868482404)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,6025759806999,0,48457591526342,[(95, -61423250357),(63, 1601679896138)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,480324484084,0,4071407286406,[(63, 40419727156543)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,251513070350,0,2263617633150,[(191, 1830491309872),(127, 46193973893192)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,5998155157029,0,48181016143076,[(3, 754539211050)],[259,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,5991831903655,0,48155723129580,[(259, 25293013496),(7, 1006052281400)],[263,271,279,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,5985508650281,0,48124106862710,[(263, 31616266870),(15, 1257565351750)],[271,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,5985508650281,0,48139204866135,[(263, 31616266870),(23, 1257565351750)],[279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5994283400332,0,48191853366441,[(279, -52648500306),(271, -52648500306),(31, 1509078422100)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,5979185396907,0,48086167342466,[(271, 37939520244),(47, 1509078422100)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,6003058150383,0,48253276616798,[(303, -167109274332),(287, -61423250357),(63, 1760591492450)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,5765471986598,0,51898022629433,[(287, 1601679896138),(95, 1760591492450)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,5774246736649,0,51968220629841,[(351, -70198000408),(319, 1830491309872),(127, 2012104562800)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,228811413734,0,2059302723606,[(319, 46193973893192),(191, 2012104562800)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 2059302723606),(383, 51968220629841),(255, 2263617633150)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,191,255,259,263,271,279,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(25, 160, 982749465780085),(24, 51, 40332808614901),(23, 85, -3629795281886040),(22, 28, -1200763856262552),(21, 42, -1869114507130778),(20, 11, -489093965121100),(19, 22, -980090278673750),(18, 8, -356795539024246),(17, 8, -356795539024246),(16, 5, -223502290088130),(15, 2, -89271127593118),(14, 24, -4438076584767),(13, 9, -48808528833585),(12, 15, -665013577937910),(11, 6, -266474084258538),(10, 9, -412586073242472),(9, 3, -137129177525106),(8, 6, -274711295152962),(7, 3, -137224026325716),(6, 3, -137224026325716),(5, 3, -137299905366204),(4, 1, -43017091760123),(3, 2, -90780206015218),(2, 1, -43029738266871),(1, 1, -43029738266871),(0, 1, -43036061520245)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07804

namespace NOTTKernel.R07804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07804

namespace NOTTKernel.R07804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07804

namespace NOTTKernel.R07804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07804

namespace NOTTKernel.R07804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07804

namespace NOTTKernel.R07804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07804

namespace NOTTKernel.R07804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07804
