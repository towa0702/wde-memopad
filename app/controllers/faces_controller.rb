
class FacesController < ApplicationController
  before_action :authenticate_user!

  def register
    @face = Face.new
    @user = current_user
  end

  # PUT /faces/update
  def update
    @user = current_user
    @face = @user.face || @user.build_face
    file = params.dig(:face, :upload)

    if file && file.respond_to?(:original_filename)
      if @face.update(
        name: file.original_filename,
        content_type: file.content_type,
        content: file.read
      )
        redirect_to edit_user_path(@user),
          notice: "Profile photo was successfully uploaded."
        return
      end
    end

    flash.now[:alert] = "Failed to upload profile photo."
    render :register, status: :unprocessable_entity
  end

  def face
    face = Face.find(params[:id])
    send_data face.content, filename: face.name,
      type: face.content_type, disposition: "inline"
  end
end
