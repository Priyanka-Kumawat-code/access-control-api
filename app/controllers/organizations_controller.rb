class OrganizationsController < ApplicationController
  def index
    render json: Organization.all
  end

  def show
    byebug
    org = Organization.find(params[:id])
    if authorized_org?(org)
      render json: { organization: org, members: org.users }
    else
      render json: { error: 'Access Denied' }, status: :forbidden
    end
  end

  private

  def authorized_org?(org)
    byebug
    @current_user.organization_id == org.id && %w[admin manager].include?(@current_user.role)
  end
end

