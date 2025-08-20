pipeline {
    agent any

    stages {
        stage('Checkout Code From Git') {
            steps {
                echo 'Checking out code from Git repository...'
                git url: 'https://github.com/your-username/your-project.git', branch: 'main'
            }
        }

        stage('Install Dependencies') {
            steps {
                echo 'Installing Python dependencies...'
                bat 'pip install -r requirements.txt'
            }
        }

        stage('Run Robot Tests') {
            steps {
                echo 'Executing Robot Framework tests...'
                bat 'robot --outputdir reports tests/login_tests.robot'
            }
        }
    }

    post {
        always {
            stage('Publish Test Results') {
                steps {
                    echo 'Publishing Robot Framework results...'
                    robot(
                        outputPath: 'reports/',
                        outputFileName: 'output.xml',
                        reportFileName: 'report.html',
                        logFileName: 'log.html'
                    )
                }
            }
        }
    }
}