class User::FollowingsController < User::BaseController
  def create
    following = User::Following.new(follower: Current.user, followee_id: params.require(:followee_id))
    if following.save
      render json: { following_user_id: following.followee_id }
    else
      render json: { errors: following.errors }, status: :unprocessable_entity
    end
  end

  def destroy
    following = User::Following.find(params.require(:id))
    if following.destroy
      render json: { following_user_id: following.followee_id }
    else
      render json: { errors: following.errors }, status: :unprocessable_entity
    end
  end
end
