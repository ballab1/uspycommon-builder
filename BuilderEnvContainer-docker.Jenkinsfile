@Library('jenkins-sharedlibs')_


pipeline {
    agent { label 's3.ubuntu.home' }

    environment {
        DOCKER_IMAGE = 'registry.ubuntu.home/docker.io/python/3.15.3-alpine3.24'
        DOCKER_REGISTRY = 'registry.ubuntu.home'
        DOCKER_CREDENTIALS_ID = '1a69cdbb-be20-4bde-b30a-87ef9b2db969'
    }

    stages {
        stage('Build Image') {
            steps {
                script {
                    env.CONTAINER_TAG = getLatest()
                    docker.build("${DOCKER_IMAGE}:${CONTAINER_TAG}")
                }
            }
        }

        stage('Push Image') {
            steps {
                script {
                    def image = docker.image("${DOCKER_IMAGE}:${CONTAINER_TAG}")
                    docker.withRegistry("https://${DOCKER_REGISTRY}", "${DOCKER_CREDENTIALS_ID}") {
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
        cleanup {
            deleteDir()
        }
    }
}
