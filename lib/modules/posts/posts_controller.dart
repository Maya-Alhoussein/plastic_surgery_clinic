import 'package:get/get.dart';

class PostsController extends GetxController {
  RxBool isLiked = false.obs;
  RxInt likeCount = 0.obs;

  RxBool isLoading = false.obs;



//   Future<PostsModel> getPosts({required String type, int? treatmentId}) async {
//
//     var posts = await RequestsHelper.sendRequest(
//         withAuthentication: true, type: RequestType.get, url: Urls.getPosts,
//       queryParameter:{
//           "type":type,
// if(treatmentId!=null)
//         "treatment_id":treatmentId
//     }
//     );
//     return PostsModel.fromJson(posts);
//   }

  void toggleLike() {
    isLiked.value = !isLiked.value;
    if (isLiked.value) {
      likeCount.value++;
    } else {
      likeCount.value--;
    }
  }
}
