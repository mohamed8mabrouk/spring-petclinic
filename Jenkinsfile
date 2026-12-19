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
    sh '''
      SSH="ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -p 2200 root@host.docker.internal"
      $SSH "mkdir -p /root/app"
      scp -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -P 2200 target/*.jar root@host.docker.internal:/root/app/app.jar
      $SSH "pkill -f app.jar || true"
      $SSH "nohup java -jar /root/app/app.jar --server.port=3000 > /root/app/app.log 2>&1 < /dev/null &"
      sleep 40
      curl -fsS http://host.docker.internal:3000 > /dev/null
    '''
  }
}
  }
}
