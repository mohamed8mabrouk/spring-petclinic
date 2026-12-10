pipeline {
  agent any
  stages {
    stage('Checkout') {
      steps { checkout scm }
    }
    stage('Build') {
      steps {
        sh 'chmod +x mvnw'
        sh './mvnw -B clean package -DskipTests'
      }
    }
    stage('Test') {
      steps { sh 'echo "tests here"' }
    }
    stage('Deploy') {
      steps {
        sshagent(['ec2-key']) {
          sh '''
            ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -p 2200 root@host.docker.internal "mkdir -p /root/app"
            scp -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -P 2200 target/*.jar root@host.docker.internal:/root/app/app.jar
          '''
        }
      }
    }
  }
}
