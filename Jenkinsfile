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
      scp -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -P 2200 target/*.jar root@host.docker.internal:/root/app/app.jar.new

      $SSH 'if [ -f /root/app/app.pid ]; then kill $(cat /root/app/app.pid) 2>/dev/null || true; sleep 3; fi; mv /root/app/app.jar.new /root/app/app.jar; nohup java -jar /root/app/app.jar --server.port=3000 > /root/app/app.log 2>&1 < /dev/null & echo $! > /root/app/app.pid'

      
      for i in $(seq 1 30); do
        curl -fsS host.docker.internal:3000 > /dev/null && exit 0
        sleep 5
      done
      echo "Application did not start"
      exit 1
    '''
  }
}
  }
}
