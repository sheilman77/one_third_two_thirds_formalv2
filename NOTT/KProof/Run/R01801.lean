import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,127],5)
def packet : Insertion.Rows.Replay.Packet := ⟨24024000000000,240291539485181184,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,11,39,39],[[1728766589064715200000,0,4,5],[55695246645598560000000,1,7],[8962168977252691200000,22],[12776756210791372800000,23],[64424356476480000000,1,0],[64424356476480000000,1,1],[64424356476480000000,1,2],[64424356476480000000,1,3],[64424356476480000000,1,4],[64424356476480000000,1,5],[64424356476480000000,1,6],[1,33,7,0,89621689772526912000000000],[1,34,7,1,29873896590842304000000000],[1,33,11,0,383302686323741184000000000],[1,34,11,1,127767562107913728000000000],[1,33,13,1,779935317749235648000000000],[1,34,13,0,389967658874617824000000000],[1,33,15,1,307010941652967552000000000],[1,34,15,0,38376367706620944000000000],[1,33,23,0,89621689772526912000000000],[1,34,23,1,29873896590842304000000000],[1,33,31,1,217389251880440640000000000],[1,34,31,0,19762659261858240000000000],[1,33,39,0,89621689772526912000000000],[1,34,39,1,29873896590842304000000000],[1,33,47,1,217389251880440640000000000],[1,34,47,0,19762659261858240000000000],[1,33,55,0,179243379545053824000000000],[1,34,55,1,29873896590842304000000000],[1,33,63,1,255535124215827456000000000],[1,34,63,0,9126254436279552000000000],[1,33,95,1,217389251880440640000000000],[1,34,95,0,19762659261858240000000000],[1,33,127,1,472924376096268096000000000],[1,34,127,0,12126266053750464000000000],[1,33,255,1,472924376096268096000000000],[1,34,255,0,12126266053750464000000000]]⟩
def wire : List Int := (([8,5,-2430090474978,19,0,0,0,233708862558,0,0,1,1,0,233440695906,0,1,0,268166652,2,1,0,233440695906,0,1,0,268166652,3,2,0,233172529254,0,2,2,536333304,1,536333304,5,2,1,233172529254,0,1,1,536333304,7,3,1,232904362602] ++ [-1243502189096,2,5,804499956,3,804499956,9,2,1,233172529254,0,1,1,536333304,11,3,1,232904362602,-5318330091072,2,9,804499956,3,804499956,13,3,1,232904362602,16232420033076,2,9,804499956,5,804499956,15,4,1,232636195950,1597417903206,3,13,1072666608,11,1072666608,7,1072666608,23,4]) ++ ([1,232636195950,-1243502189096,1,7,1072666608,31,5,1,232368029298,822621514396,2,23,1340833260,15,1340833260,39,4,1,232636195950,-1243502189096,1,7,720672478906,47,5,1,232368029298,822621514396,2,39,1340833260,15,720940645558,55,5,1,232368029298,-1243502189096,2,39,1340833260,23,1340833260,63,6,1,232099862646] ++ [379880720790,3,55,1608999912,47,1608999912,31,1608999912,95,6,1,232099862646,822621514396,1,31,1608999912,127,7,1,231831695994,504756329243,2,95,1877166564,63,1877166564,255,8,1,0,504756329243,1,127,1854653567952]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255],19,255,-2430090474978,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,233708862558,0,1862162234208,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255]⟩] [⟨1,233440695906,0,1861894067556,[(0, 268166652)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255]⟩]) (HAppend.hAppend [⟨2,233440695906,0,1861894067556,[(0, 268166652)],[2,3,7,11,15,23,31,39,47,55,63,95,127,255]⟩] [⟨3,233172529254,0,1861357734252,[(2, 536333304),(1, 536333304)],[3,7,11,15,23,31,39,47,55,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,233172529254,0,1861357734252,[(1, 536333304)],[5,7,13,15,23,31,39,47,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,232904362602,-1243502189096,1860553234296,[(5, 804499956),(3, 804499956)],[7,15,23,31,39,47,55,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,233172529254,0,1861357734252,[(1, 536333304)],[9,11,13,15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,232904362602,-5318330091072,1860553234296,[(9, 804499956),(3, 804499956)],[11,15,31,47,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,232904362602,16232420033076,1860553234296,[(9, 804499956),(5, 804499956)],[13,15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,232636195950,1597417903206,1859480567688,[(13, 1072666608),(11, 1072666608),(7, 1072666608)],[15,31,47,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,232636195950,-1243502189096,1859480567688,[(7, 1072666608)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,232368029298,822621514396,1858139734428,[(23, 1340833260),(15, 1340833260)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,232636195950,-1243502189096,1859480567688,[(7, 720672478906)],[39,47,55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,232368029298,822621514396,1858139734428,[(39, 1340833260),(15, 720940645558)],[47,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,232368029298,-1243502189096,1858139734428,[(39, 1340833260),(23, 1340833260)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,232099862646,379880720790,1856530734516,[(55, 1608999912),(47, 1608999912),(31, 1608999912)],[63,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,232099862646,822621514396,1856530734516,[(31, 1608999912)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,231831695994,504756329243,1854653567952,[(95, 1877166564),(63, 1877166564)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,504756329243,0,[(127, 1854653567952)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,95,127]⟩
def initial : Sparse.Cells := [(18, 39, 7610692822619),(17, 39, -64720796327509),(16, 11, -17620212069790),(15, 28, -47173793753716),(14, 6, -19858621548870),(13, 11, -9722313133544),(12, 3, -8853933555768),(11, 11, -17637911068822),(10, 3, -11012732992662),(9, 8, -6639927242016),(8, 2, 27607877116020),(7, 3, -23240434698414),(6, 1, -2429285975022),(5, 3, -11015950992486),(4, 1, -2429285975022),(3, 2, -4858571950044),(2, 1, -2429822308326),(1, 1, -2429822308326),(0, 1, -2430090474978)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,18,[]⟩,⟨7,14,[]⟩,⟨9,18,[]⟩]
def batchB003 : List Choice := [⟨11,45,[1]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,8,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R01801

namespace NOTTKernel.R01801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01801

namespace NOTTKernel.R01801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01801

namespace NOTTKernel.R01801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01801

namespace NOTTKernel.R01801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01801

namespace NOTTKernel.R01801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01801

namespace NOTTKernel.R01801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R01801

namespace NOTTKernel.R01801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,127],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01801
