import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,15,35],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10092587806504,[],[[48078571629620000,7,4,5],[3958591498880000000,1,6],[28618075068240000000,1,7],[1957623131952000000000,5,5,7],[115734758130000000,1,0],[115734758130000000,1,1],[115734758130000000,1,2],[115734758130000000,1,3],[115734758130000000,1,4],[115734758130000000,1,5]]⟩
def wire : List Int := (([8,2,-28831645707896,31,0,0,0,3327107511589,0,0,1,1,0,3315534035776,0,1,0,11573475813,2,1,1,6468150065583,0,1,0,-3141042553994,3,2,1,6456576589770,0,2,2,23146951626,1,-6282085107988,5,2,1,3303960559963,0,1,1,23146951626,7,3,1,6445003113957] ++ ([0,2,5,-9423127661982,3,34720427439,9,2,1,3303960559963,0,1,1,23146951626,11,3,1,6445003113957,0,2,9,-9423127661982,3,34720427439,13,3,1,3292387084150,0,2,9,34720427439,5,34720427439,15,4,1,6433429638144,0,3,13,-12564170215976,11,46293903252,7,46293903252,23,4] ++ [1,430579577328,0,1,7,24057694146516,31,5,1,419006101515,0,2,23,57867379065,15,30072117683145,34,2,1,7349187488828,0,1,2,-1762074846490,35,3,1,7337614013015,0,2,34,34720427439,3,-2643112269735,39,4,1,7326040537202,0,2,35,46293903252,7,-3524149692980,43,4,1,7326040537202])) ++ (([0,2,35,46293903252,11,-3524149692980,47,5,1,7314467061389,0,3,43,57867379065,39,57867379065,15,-4405187116225,55,5,1,1311617000573,0,2,39,30072117683145,23,-4405187116225,63,6,1,1300043524760,0,3,55,69440854878,47,36086541219774,31,-5286224539470,79,5,1,6037570488256,0,1,15,1979295749440] ++ [95,6,1,23146951627,0,2,79,36086541219774,31,2375154899328,111,6,1,6918607911501,0,2,79,-5286224539470,47,2375154899328,127,7,1,904184374872,0,3,111,42100964756403,95,-6167261962715,63,2771014049216,163,4,1,6433429638143,0,1,35,3616737499488,167,5,1,6421856162330,0,2,163,57867379065]) ++ ([39,4520921874360,171,5,1,6421856162330,0,2,163,57867379065,43,4520921874360,175,6,1,6410282686517,0,3,171,69440854878,167,69440854878,47,5425106249232,183,6,1,407432625701,0,2,167,36086541219774,55,5425106249232,191,7,1,395859149888,0,3,183,81014330691,175,42100964756403,63,6329290624104,239,7] ++ [1,6014423536629,0,2,175,2771014049216,111,6329290624104,255,8,1,0,0,3,239,48115388293032,191,3166873199104,127,7233474998976])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,163,167,171,175,183,191,239,255],31,255,-28831645707896,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3327107511589,0,18168522226627,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,163,167,171,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,3315534035776,0,18156948750814,[(0, 11573475813)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,163,167,171,175,183,191,239,255]⟩] [⟨2,6468150065583,0,27614796840235,[(0, -3141042553994)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,163,167,171,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6456576589770,0,27591649888609,[(2, 23146951626),(1, -6282085107988)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,163,167,171,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3303960559963,0,18133801799188,[(1, 23146951626)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6445003113957,0,27556929461170,[(5, -9423127661982),(3, 34720427439)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3303960559963,0,20984035830197,[(1, 23146951626)],[9,11,13,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6445003113957,0,33559779521986,[(9, -9423127661982),(3, 34720427439)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3292387084150,0,20949315402758,[(9, 34720427439),(5, 34720427439)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6433429638144,0,33513485618734,[(13, -12564170215976),(11, 46293903252),(7, 46293903252)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,430579577328,0,3499235314654,[(7, 24057694146516)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,419006101515,0,3441367935589,[(23, 57867379065),(15, 30072117683145)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,7349187488828,0,38826125792863,[(2, -1762074846490)],[34,35,39,43,47,55,63,111,127,163,167,171,175,183,191,239,255]⟩] (HAppend.hAppend [⟨13,7337614013015,0,38791405365424,[(34, 34720427439),(3, -2643112269735)],[35,39,43,47,55,63,111,127,163,167,171,175,183,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,7326040537202,0,38745111462172,[(35, 46293903252),(7, -3524149692980)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,7326040537202,0,45640572422047,[(35, 46293903252),(11, -3524149692980)],[43,47,63,111,127,171,175,191,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,7314467061389,0,45582705042982,[(43, 57867379065),(39, 57867379065),(15, -4405187116225)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1311617000573,0,8672993779027,[(39, 30072117683145),(23, -4405187116225)],[55,63,127,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,1300043524760,0,9496163823208,[(55, 69440854878),(47, 36086541219774),(31, -5286224539470)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,6037570488256,0,37152754256035,[(15, 1979295749440)],[79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,23146951627,0,1066213036261,[(79, 36086541219774),(31, 2375154899328)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,6918607911501,0,49334439755379,[(79, -5286224539470),(47, 2375154899328)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,904184374872,0,7233474998976,[(111, 42100964756403),(95, -6167261962715),(63, 2771014049216)],[127,255]⟩] (List.replicate 35 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,6433429638143,0,39392296128634,[(35, 3616737499488)],[163,167,171,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,6421856162330,0,39334428749569,[(163, 57867379065),(39, 4520921874360)],[167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,6421856162330,0,45337278810385,[(163, 57867379065),(43, 4520921874360)],[171,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,6410282686517,0,45267837955507,[(171, 69440854878),(167, 69440854878),(47, 5425106249232)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,407432625701,0,3247887529795,[(167, 36086541219774),(55, 5425106249232)],[183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,395859149888,0,3166873199104,[(183, 81014330691),(175, 42100964756403),(63, 6329290624104)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨29,6014423536629,0,48115388293032,[(175, 2771014049216),(111, 6329290624104)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 48115388293032),(191, 3166873199104),(127, 7233474998976)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,163,167,171,175,183,191,239]⟩
def initial : Sparse.Cells := [(30, 249, 2244864806630776),(29, 66, -1999934905805770),(28, 96, 331964444504264),(27, 18, -3443564271678),(26, 38, -1240047252092002),(25, 9, -289562463966753),(24, 9, -289562463966753),(23, 3, -95187753372282),(22, 87, -196112511432726),(21, 28, -1042406325058888),(20, 19, -47184501438209),(19, 8, -276945242198748),(18, 40, -279011282791968),(17, 9, -87485927525979),(16, 20, -770674384530940),(15, 6, -221673843977826),(14, 6, -221673843977826),(13, 3, -106037965870746),(12, 1, -33734763108380),(11, 11, -85058292890261),(10, 3, -33029228298348),(9, 8, -292779608194268),(8, 2, -57524409706036),(7, 3, -105202310737896),(6, 1, -28796925280457),(5, 3, -105202310737896),(4, 1, -28796925280457),(3, 2, -67051698650335),(2, 1, -31972688261890),(1, 1, -28820072232083),(0, 1, -28831645707896)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,6,[]⟩,⟨3,7,[]⟩,⟨5,16,[]⟩,⟨7,14,[]⟩,⟨9,7,[]⟩,⟨11,3,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨23,16,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩]
def batchB014 : List Choice := [⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB014)⟩
end NOTTKernel.R03796

namespace NOTTKernel.R03796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03796

namespace NOTTKernel.R03796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03796

namespace NOTTKernel.R03796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03796

namespace NOTTKernel.R03796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03796

namespace NOTTKernel.R03796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03796

namespace NOTTKernel.R03796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB014)
end NOTTKernel.R03796

namespace NOTTKernel.R03796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,15,35],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03796
