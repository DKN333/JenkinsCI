pipline{
  agent any
  environment{
    REGISTRY ="localhost:5000"
    IMAGE_NAME="abh-app"
    PYTHON="C:\Users\STUDENT\AppData\Local\Programs\Python\Python313\python.exe"
    DOCKER="C:\Users\STUDENT\AppData\Local\Programs\DockerDesktop\resources\bin\docker"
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
