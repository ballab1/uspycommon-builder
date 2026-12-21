@Library('jenkins-sharedlibs')_

pipeline {
    agent {
        kubernetes {
            cloud projectCloud()
            defaultContainer 'jnlp'
            yamlFile 'containerBuildPod.yaml'
            showRawYaml(false)
        }
    }

    options {
        buildDiscarder(logRotator(numToKeepStr: '5', daysToKeepStr: '10'))
        timestamps()
        timeout(activity: true, time: 60, unit: 'MINUTES')
    }

    stages {
        stage('Configure Environment') {
            steps {
                container('jnlp') {
                    sh './invoke.sh create_env'
                }
            }
        }

        stage('Build Container') {
            steps {
                container('kaniko') {
                    sh './invoke.sh kaniko'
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
