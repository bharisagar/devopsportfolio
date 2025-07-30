class Ability
  include CanCan::Ability

  def initialize(user)
    user ||= User.new
    
    if user.admin?
      can :manage, :all
    elsif user.student?
      can :read, Assignment, user_id: user.id
      can :create, Assignment
      can :update, Assignment, user_id: user.id
      can :destroy, Assignment, user_id: user.id
      can :read, User, id: user.id
      can :update, User, id: user.id
    end
  end
end