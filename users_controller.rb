#Chris Kenny and Delvis Rodriguez, s1139346 and s1364310
#Not finished, more to come on the topic

class Userscontroller << ApplicationController
    def new
        @user = User.new
    end

    def create
        @user = User.new(user_params)
        if user.save
            redirect_to root_path, notice: "Account created!"
        end
    end
