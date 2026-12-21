pipline{
  agent any
  environment{
    REGISTRY ="localhost:5000"
    IMAGE_NAME="abh-app"
    PYTHON=""
    DOCKER=""
  }
  stages{
    stage("1.checkout code"){
      steps{
        checkout scm
       }
     }
    stage{
      ("2.Aplication")
      steps{
        bat"\"$(PYTHON)\" app.py"
      }
    }
    post{
      success{
        echo "piplin success"
      }
    }
  }
