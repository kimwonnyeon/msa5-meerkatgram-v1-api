package com.meerkatgram.v1.domain.post.response;

import com.meerkatgram.v1.domain.post.entity.Post;

import java.util.List;

public record PostPaginationResponseDTO(
    List<PostListItemResponseDTO> posts,
    int page,
    boolean hasnext
) {
    //정적 팩토리 매서드
    public static  PostPaginationResponseDTO from(List<Post> posts, int page, boolean hasnext){

        return new PostPaginationResponseDTO(
            posts.stream().map(PostListItemResponseDTO::from).toList()
            ,page
            ,hasnext
        );
    }
}
// 위의 레코드로 작성된 코드는 아래와 같은 Class 입니다.
// public class PostListItemResponseDTO {
//     private Long id;
//     private String image;
//
//     public PostListItemResponseDTO(Long id, String image) {
//         this.id = id;
//         this.image = image;
//     }
//
//     public Long id() {
//         return id;
//     }
//
//     public String image() {
//         return image;
//     }
// }