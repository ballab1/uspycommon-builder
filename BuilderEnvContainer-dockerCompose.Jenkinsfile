@Library('jenkins-sharedlibs')_

pipeline {
    agent { label 's3.ubuntu.home' }

    options {
        buildDiscarder(logRotator(numToKeepStr: '5', daysToKeepStr: '10'))
        timestamps()
        timeout(activity: true, time: 60, unit: 'MINUTES')
        ansiColor('xterm')
    }

    stages {
        stage('Setup environment') {
            steps {
                sh './invoke.sh create_env'
                script {
                    paramsFrom('.env', [ 'DOCKER_REGISTRY', 'TARGET' ])
                }
            }
        }

        stage('Build Image') {
            steps {
                echo "DOCKER_REGISTRY: ${env.DOCKER_REGISTRY},  DOCKER_IMAGE: ${env.TARGET}"
                sh './invoke.sh docker_compose'
            }
        }

        stage('Push Image') {
            steps {
                script {
                    def image = docker.image(env.TARGET)
                    docker.withRegistry("https://${env.DOCKER_REGISTRY}", "${env.DOCKER_CREDENTIALS_ID}") {
                        image.push()
                    }
                }
            }
        }
    }


    post {
        always {
            kafkaBuildReporter()
        }
    }
}
