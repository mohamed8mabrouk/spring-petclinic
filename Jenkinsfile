pipeline {
  agent any
  stages {
    stage('Checkout') {
      steps { checkout scm }
    }
    stage('Build') {
      steps { sh 'echo "build here (npm install / mvn package / pip install ...)"' }
    }
    stage('Test') {
      steps { sh 'echo "tests here"' }
    }
    stage('Deploy') {
      steps {
        sshagent(['ec2-key']) {
          sh '''
            ssh -o StrictHostKeyChecking=no -p 2200 ec2-user@host.docker.internal "mkdir -p ~/app"
            scp -o StrictHostKeyChecking=no -P 2200 -r ./* ec2-user@host.docker.internal:~/app/
            ssh -o StrictHostKeyChecking=no -p 2200 ec2-user@host.docker.internal "cd ~/app && echo deployed"
          '''
        }
      }
    }
  }
}
